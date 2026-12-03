Class {
	#name : 'CGTGHuntersFuryTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGHuntersFuryTest >> damageIn: build using: aWeapon distance: distance mode: mode catalog: catalog [
	^ (self
		resultFor: 'Weapon Damage'
		base: 100
		weapon: aWeapon
		distance: distance
		mode: mode
		in: build
		catalog: catalog) value
]

{ #category : 'support' }
CGTGHuntersFuryTest >> item: aLabel tier: aTier in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceAtLevel: 100
		tier: aTier
		using: (Random seed: 41)
		requests: #()
]

{ #category : 'support' }
CGTGHuntersFuryTest >> killWith: weapon distance: distance at: aTime mode: mode [
	^ CGWeaponHitEvent
		confirmedFrom: weapon
		target: #defeated
		at: aTime
		facts: {#defeatedTarget -> true.
				#combatMode -> mode.
				#distanceMetres -> distance.
				#nearbyEnemies
					-> {#defeated -> 0.
							#atFive -> 5.
							#atEight -> 8.
							#tooFar -> 11}}
]

{ #category : 'support' }
CGTGHuntersFuryTest >> pieces: suffixes in: aCatalog [
	^ suffixes
		collect: [ :suffix | 
			self
				item: 'Hunter''s Fury ' , suffix
				tier: CGItemTier gearSet
				in: aCatalog ]
]

{ #category : 'support' }
CGTGHuntersFuryTest >> resultFor: aLabel base: aValue weapon: aWeapon distance: distance mode: mode in: aBuild catalog: aCatalog [
	| attribute context |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	context := CGWeaponStatContext sourceItem: aWeapon recipient: #wearer.
	distance ifNotNil: [ context distanceMetres: distance ].
	context combatMode: mode.
	^ aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: aValue
		context: context
]

{ #category : 'tests' }
CGTGHuntersFuryTest >> testPveRangeAndKillStacksAreIndependentAndDisorientKeepsItsCause [
	| catalog kit weapon other build base defeat effects disorient confirmation apex |
	catalog := ThatGameCatalog buildCatalog.
	apex := (catalog named: 'Apex Predator' among: catalog talents) gameplayRules
			first.
	kit := self pieces: #('Mask' 'Vest' 'Gloves' 'Kneepads') in: catalog.
	weapon := self
			item: 'ACS-12'
			tier: CGItemTier highEnd
			in: catalog.
	other := self
			item: 'Police UMP-45'
			tier: CGItemTier highEnd
			in: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	base := self
			damageIn: build
			using: weapon
			distance: 16
			mode: #pve
			catalog: catalog.
	self
		assert: ((self
				damageIn: build
				using: weapon
				distance: 15
				mode: #pve
				catalog: catalog) closeTo: base * 1.2).
	self
		assert: (build
				receiveConfirmedEvent: (self
						killWith: other
						distance: 3
						at: 1
						mode: #pve)) isEmpty.
	self
		assert: ((build
				receiveConfirmedEvent: (self
						killWith: weapon
						distance: 16
						at: 2
						mode: #pve)) noneSatisfy: [ :effect | effect rule == apex ]).
	defeat := self
			killWith: weapon
			distance: 15
			at: 3
			mode: #pve.
	effects := (build receiveConfirmedEvent: defeat)
			select: [ :effect | effect rule == apex ].
	self assert: effects size equals: 2.
	self assert: effects first kind equals: #apexPredatorStacks.
	self assert: effects first value equals: 1.
	disorient := effects second.
	self assert: disorient target identicalTo: #atFive.
	self assert: disorient value identicalTo: #confuse.
	self assert: disorient event identicalTo: defeat.
	confirmation := CGStatusAppliedEvent
			confirmed: #confuse
			from: #wearer
			target: #atFive
			at: 3
			cause: disorient.
	self assert: (build receiveConfirmedEvent: confirmation) isEmpty.
	build
		receiveConfirmedEvent: (self
				killWith: weapon
				distance: 10
				at: 4
				mode: #pve).
	self
		assert: ((self
				damageIn: build
				using: weapon
				distance: 16
				mode: #pve
				catalog: catalog) closeTo: base * (1.05 raisedTo: 2)).
	self
		assert: ((self
				damageIn: build
				using: weapon
				distance: 15
				mode: #pve
				catalog: catalog) closeTo: base * 1.2 * (1.05 raisedTo: 2)).
	self assert: (build receiveConfirmedTimeTickAt: 33) isEmpty.
	self assert: (build receiveConfirmedTimeTickAt: 34) first value equals: 0.
	self
		assert: ((self
				damageIn: build
				using: weapon
				distance: 16
				mode: #pve
				catalog: catalog) closeTo: base)
]

{ #category : 'tests' }
CGTGHuntersFuryTest >> testPvpUsesItsOwnMultipliersTheStackCapAndBackpackRadius [
	| catalog kit weapon build base effects |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Backpack' 'Gloves' 'Kneepads') in: catalog.
	weapon := self
			item: 'Police UMP-45'
			tier: CGItemTier highEnd
			in: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	base := self
			damageIn: build
			using: weapon
			distance: 16
			mode: #pvp
			catalog: catalog.
	1
		to: 6
		do: [ :time | 
			effects := build
					receiveConfirmedEvent: (self
							killWith: weapon
							distance: 10
							at: time
							mode: #pvp) ].
	self assert: effects first value equals: 5.
	self
		assert: (effects allButFirst collect: #target) asArray
		equals: #(#atFive #atEight).
	self
		assert: ((self
				damageIn: build
				using: weapon
				distance: 15
				mode: #pvp
				catalog: catalog) closeTo: base * 1.15 * (1.04 raisedTo: 5)).
	self
		assert: ((self
				damageIn: build
				using: weapon
				distance: 16
				mode: #pve
				catalog: catalog) closeTo: base).
	self assert: (build receiveConfirmedTimeTickAt: 15) isEmpty.
	self assert: (build receiveConfirmedTimeTickAt: 16) first value equals: 0
]

{ #category : 'tests' }
CGTGHuntersFuryTest >> testTwoPieceBonusesUseBothWeaponTypesAndThreePieceRecoveryUsesCanonicalStats [
	| catalog set kit shotgun smg rifle build bonuses |
	catalog := ThatGameCatalog buildCatalog.
	set := catalog named: 'Hunter''s Fury' among: catalog classifiedSets.
	kit := self pieces: #('Mask' 'Gloves' 'Kneepads') in: catalog.
	shotgun := self
			item: 'ACS-12'
			tier: CGItemTier highEnd
			in: catalog.
	smg := self
			item: 'Police UMP-45'
			tier: CGItemTier highEnd
			in: catalog.
	rifle := self
			item: 'Police M4'
			tier: CGItemTier highEnd
			in: catalog.
	build := CGGearSet
			equippedItems: kit
					, {shotgun.
							smg}
			confirmedAt: 0.
	{shotgun.
		smg}
		do: [ :weapon | 
			bonuses := (self
					resultFor: 'Weapon Damage'
					base: 100
					weapon: weapon
					distance: 10
					mode: #pve
					in: build
					catalog: catalog) contributions
					select: [ :contribution | set pieceBonuses identityIncludes: contribution source ].
			self assert: (bonuses collect: #magnitude) asArray equals: #(0.15) ].
	build equippedItems: kit , {rifle} confirmedAt: 0.
	bonuses := (self
			resultFor: 'Weapon Damage'
			base: 100
			weapon: rifle
			distance: 10
			mode: #pve
			in: build
			catalog: catalog) contributions
			select: [ :contribution | set pieceBonuses identityIncludes: contribution source ].
	self assert: bonuses isEmpty.
	self
		assert: ((self
				resultFor: 'Armour on Kill'
				base: 0
				weapon: rifle
				distance: nil
				mode: #pve
				in: build
				catalog: catalog) value closeTo: 0.20).
	self
		assert: ((self
				resultFor: 'Health on Kill'
				base: 0
				weapon: rifle
				distance: nil
				mode: #pve
				in: build
				catalog: catalog) value closeTo: 0.50)
]
