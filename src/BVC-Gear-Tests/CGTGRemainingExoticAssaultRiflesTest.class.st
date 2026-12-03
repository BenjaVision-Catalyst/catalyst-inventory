"
Exercises the remaining Exotic Assault Rifle mechanics and locked fittings.
"
Class {
	#name : 'CGTGRemainingExoticAssaultRiflesTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGRemainingExoticAssaultRiflesTest >> event: aKind from: aWeapon at: aTime [
	^ CGGameplayEvent
		confirmed: aKind
		source: aWeapon
		target: nil
		at: aTime
]

{ #category : 'support' }
CGTGRemainingExoticAssaultRiflesTest >> generate: aName tier: aTier [
	| item |
	item := catalog named: aName among: catalog items.
	^ release
		generateItem: item
		atLevel: 40
		tier: aTier
		using: (Random seed: 41)
		requests: {CGAttributeRollRequest
					slot: item attributeLayout majorSlots first
					minimum: 0
					maximum: 0}
]

{ #category : 'support' }
CGTGRemainingExoticAssaultRiflesTest >> hitFrom: aWeapon facts: someFacts at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #defeatedEnemy
		at: aTime
		facts: someFacts
]

{ #category : 'running' }
CGTGRemainingExoticAssaultRiflesTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGRemainingExoticAssaultRiflesTest >> stat: aLabel base: aBase using: aWeapon in: aBuild [
	^ (aBuild
		calculateStat: (self statNamed: aLabel)
		base: aBase
		context: (CGStatContext sourceItem: aWeapon recipient: #wearer)) value
]

{ #category : 'support' }
CGTGRemainingExoticAssaultRiflesTest >> statNamed: aLabel [
	^ catalog statRuleFor: (catalog named: aLabel among: catalog attributes)
]

{ #category : 'support' }
CGTGRemainingExoticAssaultRiflesTest >> swapFrom: outgoing to: incoming at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGWeaponSwapEvent
				confirmedFrom: outgoing
				to: incoming
				at: aTime)
]

{ #category : 'tests' }
CGTGRemainingExoticAssaultRiflesTest >> testBighornAppliesScopedShotDamageAndDelaysDecayOnAHeadshot [
	| bighorn build effect shot context |
	bighorn := self generate: 'The Bighorn' tier: CGItemTier exotic.
	build := CGGearSet equippedItems: {bighorn}.
	effect := (build
			receiveConfirmedEvent: (self
					event: #weaponScoped
					from: bighorn
					at: 1)) first.
	self assert: effect value equals: #semiAutomatic.
	shot := CGWeaponShotEvent
			confirmedFrom: bighorn
			target: #enemy
			hit: true
			inCover: false
			at: 2
			facts: {#scopeMagnification -> 4}.
	build receiveConfirmedEvent: shot.
	context := CGStatContext sourceItem: bighorn recipient: #wearer.
	self
		assert: (build
				calculateStat: (self statNamed: 'Weapon Damage')
				base: 100
				context: context
				forShot: shot) value
		closeTo: 450.
	self
		assert: (build
				receiveConfirmedEvent: (self
						event: #weaponUnscoped
						from: bighorn
						at: 2)) first kind
		equals: #clearFireModeOverride.
	1
		to: 25
		do: [ :each | 
			build
				receiveConfirmedEvent: (self
						hitFrom: bighorn
						facts: {#headshot -> true}
						at: 3) ].
	self
		assert: (self
				stat: 'Headshot Damage'
				base: 0
				using: bighorn
				in: build)
		closeTo: 1.90.
	build advanceConfirmedTimeTo: 7.
	self
		assert: (self
				stat: 'Headshot Damage'
				base: 0
				using: bighorn
				in: build)
		closeTo: 1.30.
	build
		receiveConfirmedEvent: (self
				hitFrom: bighorn
				facts: {#headshot -> true}
				at: 8).
	build advanceConfirmedTimeTo: 11.
	self
		assert: (self
				stat: 'Headshot Damage'
				base: 0
				using: bighorn
				in: build)
		closeTo: 1.36.
	build advanceConfirmedTimeTo: 12.
	self
		assert: (self
				stat: 'Headshot Damage'
				base: 0
				using: bighorn
				in: build)
		closeTo: 0.76
]

{ #category : 'tests' }
CGTGRemainingExoticAssaultRiflesTest >> testEagleStrikeAccuracyCapsAndResetsOnFiringStop [
	| eagle build |
	eagle := self generate: 'Eagle Bearer' tier: CGItemTier exotic.
	build := CGGearSet equippedItems: {eagle}.
	1
		to: 35
		do: [ :time | 
			build
				receiveConfirmedEvent: (CGWeaponShotEvent
						confirmedFrom: eagle
						target: nil
						hit: false
						inCover: false
						at: time) ].
	self
		assert: (self
				stat: 'Accuracy'
				base: 0
				using: eagle
				in: build)
		closeTo: 0.30.
	build
		receiveConfirmedEvent: (self
				event: #weaponFiringStopped
				from: eagle
				at: 36).
	self
		assert: (self
				stat: 'Accuracy'
				base: 0
				using: eagle
				in: build)
		equals: 0
]

{ #category : 'tests' }
CGTGRemainingExoticAssaultRiflesTest >> testPerturbUsesTheObservedHolsterIntervalAndClearsOnSwapAway [
	| agitator other build |
	agitator := self generate: 'Agitator' tier: CGItemTier exotic.
	other := self generate: 'ACR SS' tier: CGItemTier highEnd.
	build := CGGearSet
			equippedItems: {agitator.
					other}.
	self
		swapFrom: other
		to: agitator
		at: 1
		in: build.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				using: agitator
				in: build)
		closeTo: 100.
	self
		swapFrom: agitator
		to: other
		at: 2
		in: build.
	self
		assert: (self
				stat: 'Threat'
				base: 10
				using: other
				in: build)
		closeTo: 5.
	self
		swapFrom: other
		to: agitator
		at: 12
		in: build.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				using: agitator
				in: build)
		closeTo: 130.
	self
		assert: (self
				stat: 'Rate of Fire'
				base: 100
				using: agitator
				in: build)
		closeTo: 125.
	self
		assert: (self
				stat: 'Threat'
				base: 10
				using: agitator
				in: build)
		closeTo: 20.
	self
		assert: (self
				stat: 'Swap Speed'
				base: 0
				using: agitator
				in: build)
		closeTo: 0.50.
	self
		swapFrom: agitator
		to: other
		at: 13
		in: build.
	self
		assert: (self
				stat: 'Weapon Damage'
				base: 100
				using: agitator
				in: build)
		closeTo: 100.
	self
		swapFrom: other
		to: agitator
		at: 22
		in: build.
	self
		assert: (self
				stat: 'Threat'
				base: 10
				using: agitator
				in: build)
		closeTo: 10
]

{ #category : 'tests' }
CGTGRemainingExoticAssaultRiflesTest >> testTenacitySettlesAfterUnequippingAndCountsAnotherWeaponsDefeat [
	| eagle other build first second settlement |
	eagle := self generate: 'Eagle Bearer' tier: CGItemTier exotic.
	other := self generate: 'ACR SS' tier: CGItemTier highEnd.
	build := CGGearSet
			equippedItems: {eagle.
					other}.
	build
		receiveConfirmedEvent: (self
				hitFrom: eagle
				facts: {#headshot -> true.
						#defeatedTarget -> true}
				at: 1).
	first := (build
			receiveConfirmedEvent: (CGIncomingDamageEvent
					confirmed: 100
					to: #wearer
					from: #enemy
					at: 2)) first.
	self assert: first kind equals: #deferDamage.
	self assert: first value closeTo: 40.
	build
		receiveConfirmedEvent: (self
				hitFrom: eagle
				facts: {#hitZone -> #body}
				at: 3).
	build
		receiveConfirmedEvent: (self
				hitFrom: eagle
				facts: {#hitZone -> #head}
				at: 4).
	second := (build
			receiveConfirmedEvent: (CGIncomingDamageEvent
					confirmed: 100
					to: #wearer
					from: #enemy
					at: 5)) first.
	self assert: second value closeTo: 46.
	build equippedItems: {other} confirmedAt: 6.
	build
		receiveConfirmedEvent: (self
				hitFrom: other
				facts: {#defeatedTarget -> true}
				at: 7).
	self assert: (build receiveConfirmedTimeTickAt: 15) isEmpty.
	settlement := (build receiveConfirmedTimeTickAt: 16) first.
	self assert: settlement kind equals: #settleDeferredDamage.
	self assert: settlement target identicalTo: #wearer.
	self assert: settlement origin identicalTo: eagle.
	self assert: settlement value closeTo: 86 * 2 / 3.
	self
		assert: (build receiveConfirmedEvent: (settlement confirmedAt: 16)) isEmpty.
	self assert: (build receiveConfirmedTimeTickAt: 17) isEmpty
]

{ #category : 'tests' }
CGTGRemainingExoticAssaultRiflesTest >> testUnnerveMarksOnlyNeighboursAndKeepsTheExpiryAtCap [
	| strega build facts effects context rule |
	strega := self generate: 'Strega' tier: CGItemTier exotic.
	build := CGGearSet equippedItems: {strega}.
	facts := {#defeatedTarget -> true.
			#nearbyEnemies
				-> {#markedEnemy -> 20.
						#outsideRange -> 20.1.
						#defeatedEnemy -> 0}}.
	1
		to: 5
		do: [ :time | 
			effects := build
					receiveConfirmedEvent: (self
							hitFrom: strega
							facts: facts
							at: time).
			self assert: effects size equals: 1.
			self assert: effects first target identicalTo: #markedEnemy.
			self assert: (effects first value countAt: time) equals: time ].
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: strega
						facts: facts
						at: 10)) isEmpty.
	context := CGWeaponStatContext sourceItem: strega recipient: #wearer.
	context target: #markedEnemy.
	rule := self statNamed: 'Weapon Damage'.
	build advanceConfirmedTimeTo: 14.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context) value
		closeTo: 175.
	build advanceConfirmedTimeTo: 15.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context) value
		closeTo: 100
]
