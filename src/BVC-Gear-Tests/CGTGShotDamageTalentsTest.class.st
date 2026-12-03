"
Checks Boomerang and Brazen shot modifiers through confirmed outcomes.
"
Class {
	#name : 'CGTGShotDamageTalentsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGShotDamageTalentsTest >> criticalHitFrom: aWeapon sample: aSample at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: {#critical -> true.
				#refillSample -> aSample}
]

{ #category : 'support' }
CGTGShotDamageTalentsTest >> damageForShot: aShot in: aBuild [
	^ (aBuild
		calculateStat: self damageRule
		base: 100
		context: (CGStatContext sourceItem: aShot source recipient: #player)
		forShot: aShot) value
]

{ #category : 'support' }
CGTGShotDamageTalentsTest >> damageRule [
	^ catalog
		statRuleFor: (catalog named: 'Weapon Damage' among: catalog attributes)
]

{ #category : 'running' }
CGTGShotDamageTalentsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	#('Perfect Boomerang' 'Perfect Brazen')
		do: [ :label | 
			| talent |
			talent := catalog named: label among: catalog talents.
			catalog
				define: CGWeapon
				named: 'Test ' , label
				configure: [ :item | 
					item
						type: (catalog named: 'Rifle' among: catalog itemTypes);
						talentSlots: {CGTalentSlot fixed: talent} ] ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGShotDamageTalentsTest >> shotFrom: aWeapon pellets: aCount mode: aMode at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: (aCount > 0 ifTrue: [ #enemy ])
		hit: aCount > 0
		inCover: false
		at: aTime
		facts: {#targetIsEnemy -> (aCount > 0).
				#pelletsOnTarget -> aCount.
				#combatMode -> aMode}
]

{ #category : 'tests' }
CGTGShotDamageTalentsTest >> testBoomerangArmsOnlyAfterTheRoundReturnsAndSpendsItOnAConfirmedShot [
	| weapon build hit restoration shot effects |
	weapon := self
			weaponNamed: 'ACR SS'
			withTalent: 'Boomerang'
			damageRoll: 0.10.
	build := CGGearSet equippedItems: {weapon}.
	self
		assert: (build
				receiveConfirmedEvent: (self
						criticalHitFrom: weapon
						sample: 0.50
						at: 1)) isEmpty.
	hit := self
			criticalHitFrom: weapon
			sample: 0.49
			at: 2.
	restoration := (build receiveConfirmedEvent: hit) first.
	self assert: restoration kind equals: #restoreMagazineRounds.
	self assert: restoration value equals: 1.
	self assert: restoration event identicalTo: hit.
	shot := self
			shotFrom: weapon
			pellets: 1
			mode: #pve
			at: 3.
	build receiveConfirmedEvent: shot.
	self assert: (self damageForShot: shot in: build) closeTo: 110.
	self
		assert: (build receiveConfirmedEvent: (restoration confirmedAt: 4)) isEmpty.
	shot := self
			shotFrom: weapon
			pellets: 0
			mode: #pve
			at: 5.
	effects := build receiveConfirmedEvent: shot.
	self assert: effects size equals: 1.
	self assert: effects first event identicalTo: shot.
	self assert: (self damageForShot: shot in: build) closeTo: 150.
	self assert: (build receiveConfirmedEvent: shot) isEmpty.
	self assert: (self damageForShot: shot in: build) closeTo: 150.
	shot := self
			shotFrom: weapon
			pellets: 1
			mode: #pve
			at: 6.
	build receiveConfirmedEvent: shot.
	self assert: (self damageForShot: shot in: build) closeTo: 110
]

{ #category : 'tests' }
CGTGShotDamageTalentsTest >> testBrazenCapsPelletsAndUsesTheModeOfTheNextShot [
	| weapon build shot |
	weapon := self
			weaponNamed: 'Tactical Super 90 SBS'
			withTalent: 'Brazen'
			damageRoll: 0.10.
	build := CGGearSet equippedItems: {weapon}.
	build
		receiveConfirmedEvent: (self
				shotFrom: weapon
				pellets: 5
				mode: #pve
				at: 1).
	shot := self
			shotFrom: weapon
			pellets: 12
			mode: #pve
			at: 2.
	build receiveConfirmedEvent: shot.
	self assert: (self damageForShot: shot in: build) closeTo: 110.
	shot := self
			shotFrom: weapon
			pellets: 6
			mode: #pvp
			at: 3.
	build receiveConfirmedEvent: shot.
	self assert: (self damageForShot: shot in: build) closeTo: 127.6.
	shot := self
			shotFrom: weapon
			pellets: 0
			mode: #pve
			at: 4.
	build receiveConfirmedEvent: shot.
	self assert: (self damageForShot: shot in: build) closeTo: 133.1.
	shot := self
			shotFrom: weapon
			pellets: 1
			mode: #pve
			at: 5.
	build receiveConfirmedEvent: shot.
	self assert: (self damageForShot: shot in: build) closeTo: 110
]

{ #category : 'tests' }
CGTGShotDamageTalentsTest >> testPerfectBoomerangHasItsOwnSampleBoundaryAndBonus [
	| weapon build restoration shot |
	weapon := self
			weaponNamed: 'Test Perfect Boomerang'
			withTalent: 'Perfect Boomerang'
			damageRoll: 0.
	build := CGGearSet equippedItems: {weapon}.
	self
		assert: (build
				receiveConfirmedEvent: (self
						criticalHitFrom: weapon
						sample: 0.75
						at: 1)) isEmpty.
	restoration := (build
			receiveConfirmedEvent: (self
					criticalHitFrom: weapon
					sample: 0.74
					at: 2)) first.
	build receiveConfirmedEvent: (restoration confirmedAt: 2).
	shot := self
			shotFrom: weapon
			pellets: 1
			mode: #pve
			at: 3.
	self should: [ self damageForShot: shot in: build ] raise: Error.
	build receiveConfirmedEvent: shot.
	self assert: (self damageForShot: shot in: build) closeTo: 150.
	self
		should: [ self damageForShot: shot in: (CGGearSet equippedItems: {weapon}) ]
		raise: Error
]

{ #category : 'tests' }
CGTGShotDamageTalentsTest >> testPerfectBrazenUsesFourPelletsAndItsOwnTwoRates [
	| weapon build shot |
	weapon := self
			weaponNamed: 'Test Perfect Brazen'
			withTalent: 'Perfect Brazen'
			damageRoll: 0.
	build := CGGearSet equippedItems: {weapon}.
	build
		receiveConfirmedEvent: (self
				shotFrom: weapon
				pellets: 3
				mode: #pve
				at: 1).
	shot := self
			shotFrom: weapon
			pellets: 4
			mode: #pve
			at: 2.
	build receiveConfirmedEvent: shot.
	self assert: (self damageForShot: shot in: build) equals: 100.
	shot := self
			shotFrom: weapon
			pellets: 4
			mode: #pve
			at: 3.
	build receiveConfirmedEvent: shot.
	self assert: (self damageForShot: shot in: build) closeTo: 104.
	shot := self
			shotFrom: weapon
			pellets: 0
			mode: #pvp
			at: 4.
	build receiveConfirmedEvent: shot.
	self assert: (self damageForShot: shot in: build) closeTo: 112
]

{ #category : 'support' }
CGTGShotDamageTalentsTest >> weaponNamed: aLabel withTalent: talentLabel damageRoll: aRoll [
	| definition talent |
	definition := catalog named: aLabel among: catalog items.
	talent := catalog named: talentLabel among: catalog talents.
	^ release
		generateItem: definition
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 19)
		requests: {CGAttributeRollRequest
					slot: definition attributeLayout majorSlots first
					minimum: aRoll
					maximum: aRoll.
				CGTalentSelectionRequest slot: definition talentSlots first talent: talent}
]
