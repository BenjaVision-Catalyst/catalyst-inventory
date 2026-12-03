"
Checks the sequence between shot preparation, hit resolution and confirmed defeat.
"
Class {
	#name : 'CGTGHeadshotResolutionTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGHeadshotResolutionTest >> confirmOutOfCombatStartFor: aWeapon at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #weaponStartedOutOfCombat
				source: aWeapon
				target: nil
				at: aTime)
]

{ #category : 'support' }
CGTGHeadshotResolutionTest >> defeatFrom: aWeapon headshot: isHeadshot at: aTime cause: anEffect in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: aWeapon
				target: #enemy
				at: aTime
				facts: {#headshot -> isHeadshot.
						#defeatedTarget -> true}
				cause: anEffect)
]

{ #category : 'running' }
CGTGHeadshotResolutionTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	#('Perfectly Determined' 'Perfect First Blood')
		do: [ :label | 
			| talent |
			talent := catalog named: label among: catalog talents.
			catalog
				define: CGWeapon
				named: 'Test ' , label
				configure: [ :item | 
					item
						type: (catalog named: 'Marksman Rifle' among: catalog itemTypes);
						talentSlots: {CGTalentSlot fixed: talent} ] ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGHeadshotResolutionTest >> shotFrom: aWeapon hit: didHit facts: someFacts at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: (didHit ifTrue: [ #enemy ])
		hit: didHit
		inCover: false
		at: aTime
		facts: someFacts
]

{ #category : 'tests' }
CGTGHeadshotResolutionTest >> testDeterminedSpendsOnTheNextLandedEnemyShotAndStandardCanRearm [
	| weapon other build shot effect |
	weapon := self weaponNamed: 'ACR SS' talent: 'Determined'.
	other := self weaponNamed: 'ACR SS' talent: 'Determined'.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	self
		defeatFrom: weapon
		headshot: false
		at: 1
		cause: nil
		in: build.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						hit: true
						facts: {#targetIsEnemy -> true}
						at: 2)) isEmpty.
	self
		defeatFrom: weapon
		headshot: true
		at: 3
		cause: nil
		in: build.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						hit: false
						facts: #()
						at: 4)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						hit: true
						facts: {#targetIsEnemy -> false}
						at: 5)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: other
						hit: true
						facts: {#targetIsEnemy -> true}
						at: 6)) isEmpty.
	shot := self
			shotFrom: weapon
			hit: true
			facts: {#targetIsEnemy -> true}
			at: 7.
	effect := (build receiveConfirmedEvent: shot) first.
	self assert: effect kind equals: #forceHeadshot.
	self assert: effect event identicalTo: shot.
	self assert: (build receiveConfirmedEvent: shot) isEmpty.
	self
		defeatFrom: weapon
		headshot: true
		at: 7
		cause: effect
		in: build.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						hit: true
						facts: {#targetIsEnemy -> true}
						at: 8)) first kind
		equals: #forceHeadshot
]

{ #category : 'tests' }
CGTGHeadshotResolutionTest >> testFirstBloodRequiresFullReloadAndCountsAnUnscopedShot [
	| weapon build scoped |
	weapon := self weaponNamed: 'Classic M44 Carbine' talent: 'First Blood'.
	build := CGGearSet equippedItems: {weapon}.
	scoped := {#targetIsEnemy -> true.
			#scopeMagnification -> 8}.
	self
		confirmOutOfCombatStartFor: weapon
		at: 1
		in: build.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						hit: true
						facts: {#targetIsEnemy -> true}
						at: 2)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						hit: true
						facts: scoped
						at: 3)) isEmpty.
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: weapon
				magazineCapacity: 8
				roundsBeforeReload: 1
				roundsAfterReload: 8
				at: 4).
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: weapon
				magazineCapacity: 8
				roundsBeforeReload: 0
				roundsAfterReload: 7
				at: 5).
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						hit: true
						facts: scoped
						at: 6)) isEmpty.
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: weapon
				magazineCapacity: 8
				roundsBeforeReload: 0
				roundsAfterReload: 8
				at: 7).
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						hit: true
						facts: scoped
						at: 8)) first kind
		equals: #useHeadshotDamage.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						hit: true
						facts: scoped
						at: 9)) isEmpty
]

{ #category : 'tests' }
CGTGHeadshotResolutionTest >> testPerfectFirstBloodUsesTheFirstTwoShotsEvenIfOneMisses [
	| weapon build scoped effect |
	weapon := self
			weaponNamed: 'Test Perfect First Blood'
			talent: 'Perfect First Blood'.
	build := CGGearSet equippedItems: {weapon}.
	self
		confirmOutOfCombatStartFor: weapon
		at: 1
		in: build.
	scoped := {#targetIsEnemy -> true.
			#scopeMagnification -> 8}.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						hit: false
						facts: scoped
						at: 2)) isEmpty.
	effect := (build
			receiveConfirmedEvent: (self
					shotFrom: weapon
					hit: true
					facts: scoped
					at: 3)) first.
	self assert: effect kind equals: #useHeadshotDamage.
	self
		defeatFrom: weapon
		headshot: false
		at: 3
		cause: effect
		in: build.
	self assert: build gameplayOutcomes last event cause identicalTo: effect.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						hit: true
						facts: scoped
						at: 4)) isEmpty.
	self
		confirmOutOfCombatStartFor: weapon
		at: 5
		in: build.
	6
		to: 7
		do: [ :time | 
			self
				assert: (build
						receiveConfirmedEvent: (self
								shotFrom: weapon
								hit: true
								facts: scoped
								at: time)) first kind
				equals: #useHeadshotDamage ]
]

{ #category : 'tests' }
CGTGHeadshotResolutionTest >> testPerfectlyDeterminedBlocksItsOwnDefeatFromRearming [
	| weapon build effect |
	weapon := self
			weaponNamed: 'Test Perfectly Determined'
			talent: 'Perfectly Determined'.
	build := CGGearSet equippedItems: {weapon}.
	self
		defeatFrom: weapon
		headshot: true
		at: 1
		cause: nil
		in: build.
	effect := (build
			receiveConfirmedEvent: (self
					shotFrom: weapon
					hit: true
					facts: {#targetIsEnemy -> true}
					at: 2)) first.
	self assert: effect kind equals: #forceCriticalHeadshot.
	self
		should: [ CGWeaponHitEvent
				confirmedFrom: weapon
				target: #otherEnemy
				at: 2
				facts: #()
				cause: effect ]
		raise: Error.
	self
		defeatFrom: weapon
		headshot: true
		at: 2
		cause: effect
		in: build.
	self assert: build gameplayOutcomes last event cause identicalTo: effect.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						hit: true
						facts: {#targetIsEnemy -> true}
						at: 3)) isEmpty.
	self
		defeatFrom: weapon
		headshot: true
		at: 4
		cause: nil
		in: build.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						hit: true
						facts: {#targetIsEnemy -> true}
						at: 5)) first kind
		equals: #forceCriticalHeadshot
]

{ #category : 'support' }
CGTGHeadshotResolutionTest >> weaponNamed: aLabel talent: talentLabel [
	| definition talent |
	definition := catalog named: aLabel among: catalog items.
	talent := catalog named: talentLabel among: catalog talents.
	^ release
		generateItem: definition
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 19)
		requests: {CGTalentSelectionRequest
					slot: definition talentSlots first
					talent: talent}
]
