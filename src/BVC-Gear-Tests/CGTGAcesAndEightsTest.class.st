Class {
	#name : 'CGTGAcesAndEightsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'assertions' }
CGTGAcesAndEightsTest >> assertStat: aLabel base: aBase equals: expected in: aBuild catalog: aCatalog context: aContext [
	| actual |
	actual := self
			stat: aLabel
			base: aBase
			in: aBuild
			catalog: aCatalog
			context: aContext.
	self
		assert: (actual closeTo: expected)
		description: [ aLabel , ' expected ' , expected printString , ', received '
				, actual printString ]
]

{ #category : 'assertions' }
CGTGAcesAndEightsTest >> effect: aKind in: someEffects [
	^ someEffects detect: [ :effect | effect kind == aKind ]
]

{ #category : 'fixtures' }
CGTGAcesAndEightsTest >> hitWith: aWeapon headshot: headshot at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: {#damage -> 10.
				#headshot -> headshot}
]

{ #category : 'fixtures' }
CGTGAcesAndEightsTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 23)
		requests: #()
]

{ #category : 'fixtures' }
CGTGAcesAndEightsTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Aces & Eights ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 23)
				requests: #() ]
]

{ #category : 'fixtures' }
CGTGAcesAndEightsTest >> revealWith: aWeapon in: aBuild at: aTime [
	self
		assert: (aBuild
				receiveConfirmedEvent: (self
						hitWith: aWeapon
						headshot: true
						at: aTime)) isEmpty.
	self
		assert: (aBuild
				receiveConfirmedEvent: (self
						hitWith: aWeapon
						headshot: true
						at: aTime)) isEmpty.
	^ self
		effect: #revealDeadMansHand
		in: (aBuild
				receiveConfirmedEvent: (self
						hitWith: aWeapon
						headshot: false
						at: aTime))
]

{ #category : 'fixtures' }
CGTGAcesAndEightsTest >> shotFrom: aWeapon at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: #enemy
		hit: true
		inCover: false
		at: aTime
		facts: {#targetIsEnemy -> true}
]

{ #category : 'assertions' }
CGTGAcesAndEightsTest >> stat: aLabel base: aBase in: aBuild catalog: aCatalog context: aContext [
	| attribute |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: aBase
		context: aContext) value
]

{ #category : 'tests' }
CGTGAcesAndEightsTest >> testClassifiedLayoutsAndUpgradesUseCanonicalTypesTalentsAndThresholds [
	| catalog set pieces build activation otherChest |
	catalog := ThatGameCatalog buildCatalog.
	set := catalog named: 'Aces & Eights' among: catalog classifiedSets.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	self
		assert: (catalog items select: [ :item | item setMembership == set ]) size
		equals: 5.
	pieces
		do: [ :piece | 
			self assert: piece setMembership identicalTo: set.
			self assert: piece tier identicalTo: CGItemTier gearSet.
			self assert: piece item attributeLayout minorSlots size equals: 1.
			self
				assert: piece item attributeLayout majorSlots first rules first maximum
				equals: 0.15.
			self assert: piece talents isEmpty.
			self
				assert: piece sockets size
				equals: ((#('Mask' 'Chest' 'Backpack') includes: piece type label)
						ifTrue: [ 1 ]
						ifFalse: [ 0 ]) ].
	set slotUpgrades
		do: [ :upgrade | 
			self
				assert: upgrade itemType
				identicalTo: (catalog named: upgrade itemType label among: catalog itemTypes).
			self
				assert: upgrade talent
				identicalTo: (catalog named: upgrade talent label among: catalog talents).
			self assert: upgrade requiredPieces equals: 4 ].
	build := CGGearSet equippedItems: (pieces first: 3).
	activation := build activationFor: set.
	self assert: activation activeTalents isEmpty.
	otherChest := self instanceNamed: 'Tardigrade Armor System' in: catalog.
	build equippedItems: (pieces first: 3) , {otherChest}.
	self assert: (build activationFor: set) activeUpgrades isEmpty.
	build equippedItems: (pieces first: 4).
	self
		assert: ((build activationFor: set) activeTalents collect: #label) asSet
		equals: #('Dead Man''s Hand' 'No Limit') asSet.
	build equippedItems: (pieces copyFrom: 2 to: 5).
	self
		assert: ((build activationFor: set) activeTalents collect: #label) asSet
		equals: #('Dead Man''s Hand' 'No Limit' 'Ace in the Sleeve') asSet.
	build equippedItems: (pieces first: 3) , {pieces last}.
	self
		assert: ((build activationFor: set) activeTalents collect: #label) asSet
		equals: #('Dead Man''s Hand' 'Ace in the Sleeve') asSet
]

{ #category : 'tests' }
CGTGAcesAndEightsTest >> testDeadMansHandRewardsActualConfirmedRankAndAppliesOnlyTheUpcomingShots [
	| catalog pieces rifle build reveal confirmation ready first second third context baseline result |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	rifle := self instanceNamed: 'Classic M1A' in: catalog.
	build := CGGearSet equippedItems: pieces , {rifle}.
	context := CGWeaponStatContext sourceItem: rifle recipient: #wearer.
	baseline := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	reveal := self
			revealWith: rifle
			in: build
			at: 1.
	confirmation := reveal confirmedHand: #other at: 1.
	self assert: confirmation cause identicalTo: reveal.
	ready := self
			effect: #deadMansHandReady
			in: (build receiveConfirmedEvent: confirmation).
	self assert: ready value equals: 2.
	first := self shotFrom: rifle at: 2.
	second := self shotFrom: rifle at: 3.
	third := self shotFrom: rifle at: 4.
	self
		assert: (self effect: #modifyShotDamage in: (build receiveConfirmedEvent: first)) value
				magnitude
		equals: 2.
	self
		assert: (self effect: #modifyShotDamage in: (build receiveConfirmedEvent: second)) value
				magnitude
		equals: 2.
	self
		deny: ((build receiveConfirmedEvent: third)
				anySatisfy: [ :each | each kind == #modifyShotDamage ]).
	result := build
			calculateStat: (catalog
					statRuleFor: (catalog named: 'Weapon Damage' among: catalog attributes))
			base: 100
			context: context
			forShot: first.
	self assert: (result value closeTo: baseline * 2)
]

{ #category : 'tests' }
CGTGAcesAndEightsTest >> testDroppingBelowFourClearsProgressAndCancelsPendingHands [
	| catalog pieces rifle build oldReveal newReveal effect |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest') in: catalog.
	rifle := self instanceNamed: 'Classic M1A' in: catalog.
	build := CGGearSet equippedItems: pieces , {rifle}.
	oldReveal := self
			revealWith: rifle
			in: build
			at: 1.
	build equippedItems: (pieces first: 3) , {rifle} confirmedAt: 2.
	build equippedItems: pieces , {rifle} confirmedAt: 3.
	self
		assert: (build receiveConfirmedEvent: (oldReveal confirmedHand: #fourOfAKind at: 3))
				isEmpty.
	newReveal := self
			revealWith: rifle
			in: build
			at: 4.
	effect := self
			effect: #deadMansHandReady
			in: (build receiveConfirmedEvent: (newReveal confirmedHand: #acesAndEights at: 4)).
	self assert: effect value equals: 2
]

{ #category : 'tests' }
CGTGAcesAndEightsTest >> testPvpAcesUseThePublishedScopedMagnitudesAndHandValues [
	| catalog set pieces rifle marksman assault build context ready reveal shot contributions |
	catalog := ThatGameCatalog buildCatalog.
	set := catalog named: 'Aces & Eights' among: catalog classifiedSets.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Backpack') in: catalog.
	rifle := self instanceNamed: 'Classic M1A' in: catalog.
	marksman := self instanceNamed: 'Model 700' in: catalog.
	assault := self instanceNamed: 'Police M4' in: catalog.
	build := CGGearSet
			equippedItems: pieces
					, {rifle.
							marksman.
							assault}.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	contributions := [ :source :attribute | 
		| rule |
		context := CGStatContext sourceItem: source recipient: #wearer.
		rule := catalog named: attribute among: catalog attributes.
		(build statContributionsFor: rule context: context)
			select: [ :contribution | 
				build activeSetBonuses
					anySatisfy: [ :bonus | 
						bonus statContributions
							anySatisfy: [ :original | 
								original attribute == contribution attribute
									and: [ original scope == contribution scope ] ] ] ] ].
	self
		assert: ((contributions value: rifle value: 'Weapon Damage') collect: #magnitude)
				asArray
		equals: #(0.14).
	self
		assert: ((contributions value: marksman value: 'Weapon Damage') collect: #magnitude)
				asArray
		equals: #(0.10).
	self assert: (contributions value: assault value: 'Weapon Damage') isEmpty.
	self
		assert: ((contributions value: rifle value: 'Headshot Damage') collect: #magnitude)
				asArray
		equals: #(0.14).
	self
		assert: ((contributions value: rifle value: 'Weapon Handling') collect: #magnitude)
				asArray
		equals: #(0.15).
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitWith: assault
						headshot: true
						at: 1)) isEmpty.
	reveal := self
			revealWith: marksman
			in: build
			at: 2.
	ready := self
			effect: #deadMansHandReady
			in: (build receiveConfirmedEvent: (reveal confirmedHand: #fourOfAKind at: 2)).
	self assert: ready value equals: 5.
	shot := self
			effect: #modifyShotDamage
			in: (build receiveConfirmedEvent: (self shotFrom: rifle at: 3)).
	self assert: shot value magnitude equals: 1.30.
	build
		equippedItems: pieces , (self pieces: #('Vest') in: catalog)
				, {rifle.
						marksman.
						assault}
		confirmedAt: 4.
	shot := self
			effect: #modifyShotDamage
			in: (build receiveConfirmedEvent: (self shotFrom: rifle at: 5)).
	self assert: shot value magnitude equals: 1.50
]

{ #category : 'tests' }
CGTGAcesAndEightsTest >> testSubstitutionDoesNotCountAsTheBackpackForAnUpgrade [
	| catalog set pieces pack build activation |
	catalog := ThatGameCatalog buildCatalog.
	set := catalog named: 'Aces & Eights' among: catalog classifiedSets.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads') in: catalog.
	pack := self instanceNamed: 'NinjaBike Messenger Backpack' in: catalog.
	build := CGGearSet equippedItems: pieces , {pack}.
	activation := build activationFor: set.
	self assert: activation pieceCount equals: 4.
	self assert: activation substitutingPieces asArray equals: {pack}.
	self
		assert: (activation activeTalents collect: #label) asArray
		equals: #('Dead Man''s Hand')
]
