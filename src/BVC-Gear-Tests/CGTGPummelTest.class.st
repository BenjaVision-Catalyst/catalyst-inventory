"
Checks Pummel defeat streaks, magazine refill effects and confirmed damage timing.
"
Class {
	#name : 'CGTGPummelTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGPummelTest >> damageFor: aWeapon in: aBuild [
	| attribute context |
	attribute := catalog named: 'Weapon Damage' among: catalog attributes.
	context := CGStatContext sourceItem: aWeapon recipient: #player.
	^ (aBuild
		calculateStat: (catalog statRuleFor: attribute)
		base: 100
		context: context) value
]

{ #category : 'support' }
CGTGPummelTest >> hitFrom: aWeapon at: aTime defeatsTarget: defeated [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: {#defeatedTarget -> defeated}
]

{ #category : 'running' }
CGTGPummelTest >> setUp [
	| talent |
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	talent := catalog named: 'Perfect Pummel' among: catalog talents.
	catalog
		define: CGWeapon
		named: 'Test Perfect Pummel Weapon'
		configure: [ :item | 
			item
				type: (catalog named: 'Shotgun' among: catalog itemTypes);
				talentSlots: {CGTalentSlot fixed: talent} ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'tests' }
CGTGPummelTest >> testAnotherEquippedWeaponsDefeatBreaksTheStreak [
	| weapon other outside build |
	weapon := self
			weaponNamed: 'Tactical Super 90 SBS'
			talent: 'Pummel'
			damageRoll: 0.
	other := self
			weaponNamed: 'ACR'
			talent: 'Optimist'
			damageRoll: 0.
	outside := self
			weaponNamed: 'ACR'
			talent: 'Optimist'
			damageRoll: 0.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				at: 1
				defeatsTarget: true).
	build
		receiveConfirmedEvent: (self
				hitFrom: other
				at: 2
				defeatsTarget: false).
	build
		receiveConfirmedEvent: (self
				hitFrom: outside
				at: 3
				defeatsTarget: true).
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				at: 4
				defeatsTarget: true).
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						at: 5
						defeatsTarget: true)) size
		equals: 1.
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				at: 6
				defeatsTarget: true).
	build
		receiveConfirmedEvent: (self
				hitFrom: other
				at: 7
				defeatsTarget: true).
	8
		to: 9
		do: [ :time | 
			self
				assert: (build
						receiveConfirmedEvent: (self
								hitFrom: weapon
								at: time
								defeatsTarget: true)) isEmpty ].
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						at: 10
						defeatsTarget: true)) size
		equals: 1
]

{ #category : 'tests' }
CGTGPummelTest >> testPerfectRefillsAfterTwoDefeatsAndCanReactivateAtExpiry [
	| weapon build otherBuild |
	weapon := self
			weaponNamed: 'Test Perfect Pummel Weapon'
			talent: 'Perfect Pummel'
			damageRoll: 0.
	build := CGGearSet equippedItems: {weapon}.
	otherBuild := CGGearSet equippedItems: {weapon}.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						at: 1
						defeatsTarget: true)) isEmpty.
	self
		assert: (otherBuild
				receiveConfirmedEvent: (self
						hitFrom: weapon
						at: 2
						defeatsTarget: true)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						at: 2
						defeatsTarget: true)) size
		equals: 1.
	self assert: (self damageFor: weapon in: build) closeTo: 140.
	self assert: (self damageFor: weapon in: otherBuild) equals: 100.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						at: 11
						defeatsTarget: true)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						at: 12
						defeatsTarget: true)) size
		equals: 1.
	self assert: (self damageFor: weapon in: build) closeTo: 140.
	build advanceConfirmedTimeTo: 22.
	self assert: (self damageFor: weapon in: build) equals: 100
]

{ #category : 'tests' }
CGTGPummelTest >> testStandardRefillsAgainWithoutRefreshingTheDamageWindow [
	| weapon build hit effects refill confirmation |
	weapon := self
			weaponNamed: 'Tactical Super 90 SBS'
			talent: 'Pummel'
			damageRoll: 0.10.
	build := CGGearSet equippedItems: {weapon}.
	1
		to: 2
		do: [ :time | 
			self
				assert: (build
						receiveConfirmedEvent: (self
								hitFrom: weapon
								at: time
								defeatsTarget: true)) isEmpty ].
	self assert: (self damageFor: weapon in: build) closeTo: 110.
	hit := self
			hitFrom: weapon
			at: 3
			defeatsTarget: true.
	effects := build receiveConfirmedEvent: hit.
	self assert: effects size equals: 1.
	refill := effects first.
	self assert: refill kind equals: #refillMagazine.
	self assert: refill target identicalTo: weapon.
	self assert: refill event identicalTo: hit.
	self assert: (self damageFor: weapon in: build) closeTo: 150.
	self assert: (build receiveConfirmedEvent: hit) isEmpty.
	confirmation := refill confirmedAt: 3.5.
	self assert: confirmation cause identicalTo: refill.
	self assert: confirmation kind equals: #magazineRefilled.
	self assert: (build receiveConfirmedEvent: confirmation) isEmpty.
	4
		to: 5
		do: [ :time | 
			self
				assert: (build
						receiveConfirmedEvent: (self
								hitFrom: weapon
								at: time
								defeatsTarget: true)) isEmpty ].
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						at: 6
						defeatsTarget: true)) size
		equals: 1.
	build advanceConfirmedTimeTo: 12.99.
	self assert: (self damageFor: weapon in: build) closeTo: 150.
	build advanceConfirmedTimeTo: 13.
	self assert: (self damageFor: weapon in: build) closeTo: 110
]

{ #category : 'support' }
CGTGPummelTest >> weaponNamed: aLabel talent: talentLabel damageRoll: aRoll [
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
