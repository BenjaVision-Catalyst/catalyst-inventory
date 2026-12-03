"
Exercises all six Exotic holster layouts and their gameplay behavior.
"
Class {
	#name : 'CGTGExoticHolstersTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGExoticHolstersTest >> armorWith: points [
	^ CGArmorSnapshot
		of: #wearer
		current: points
		maximum: 1000
]

{ #category : 'fixtures' }
CGTGExoticHolstersTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 23)
		requests: #()
]

{ #category : 'fixtures' }
CGTGExoticHolstersTest >> shotFrom: aWeapon landed: landed at: time [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: #enemy
		hit: landed
		inCover: false
		at: time
		facts: {#targetIsEnemy -> true}
]

{ #category : 'fixtures' }
CGTGExoticHolstersTest >> stat: aLabel base: base in: aBuild catalog: aCatalog from: anItem [
	| attribute |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: base
		context: (CGStatContext sourceItem: anItem recipient: #enemy)) value
]

{ #category : 'fixtures' }
CGTGExoticHolstersTest >> swapFrom: outgoing to: incoming mode: mode at: time in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGWeaponSwapEvent
				confirmedFrom: outgoing
				to: incoming
				applyingTalentFrom: nil
				combatMode: mode
				at: time)
]

{ #category : 'tests' }
CGTGExoticHolstersTest >> testAlternatingCurrentMovesStacksAtTheConfirmedBoundaries [
	| catalog item first second replacement build firstBase secondBase stat effects |
	catalog := ThatGameCatalog buildCatalog.
	item := self instanceNamed: 'Waveform' in: catalog.
	first := self instanceNamed: 'Scanner Pulse' in: catalog.
	second := self instanceNamed: 'Bulwark Shield' in: catalog.
	replacement := self instanceNamed: 'Assault Turret' in: catalog.
	build := CGGearSet
			equippedItems: {item.
					first.
					second}
			confirmedAt: 0.
	stat := [ :source | 
		self
			stat: 'Gadget Damage'
			base: 100
			in: build
			catalog: catalog
			from: source ].
	firstBase := stat value: first.
	secondBase := stat value: second.
	effects := build receiveConfirmedTimeTickAt: 1.
	self assert: effects first target identicalTo: first.
	self assert: effects first value equals: 1.
	self assert: (stat value: first) closeTo: firstBase + 3.
	self assert: (stat value: second) equals: secondBase.
	build advanceConfirmedTimeTo: 19.9.
	self assert: (stat value: first) closeTo: firstBase + 30.
	effects := build receiveConfirmedTimeTickAt: 20.
	self assert: effects first target identicalTo: second.
	self assert: (stat value: first) equals: firstBase.
	self assert: (stat value: second) closeTo: secondBase + 30.
	build advanceConfirmedTimeTo: 30.
	self assert: (stat value: first) closeTo: firstBase + 30.
	build
		equippedItems: {item.
				first.
				replacement}
		confirmedAt: 32.
	self assert: (stat value: first) equals: firstBase.
	build advanceConfirmedTimeTo: 33.
	self assert: (stat value: first) closeTo: firstBase + 3
]

{ #category : 'tests' }
CGTGExoticHolstersTest >> testBobAndWeaveCountsWholeMetresAndRepairsDamageDuringMovement [
	| catalog item build cover travel result |
	catalog := ThatGameCatalog buildCatalog.
	item := self instanceNamed: 'Nimble Holster' in: catalog.
	build := CGGearSet equippedItems: {item} confirmedAt: 0.
	cover := [ :state :time | 
		CGCoverChangedEvent
			confirmedFor: #wearer
			state: state
			allies: #()
			combatMode: #pve
			at: time ].
	travel := [ :metres :mode :time | 
		CGCoverTravelEvent
			confirmedWithArmor: (self armorWith: 800)
			metres: metres
			combatMode: mode
			at: time ].
	self
		assert: (build
				receiveConfirmedEvent: (travel
						value: 2
						value: #pve
						value: 1)) isEmpty.
	build receiveConfirmedEvent: (cover value: #coverToCover value: 2).
	self
		assert: (build
				receiveConfirmedEvent: (travel
						value: 3 / 4
						value: #pve
						value: 3)) isEmpty.
	result := build
			receiveConfirmedEvent: (travel
					value: 1 / 4
					value: #pve
					value: 4).
	self assert: result first value closeTo: 50.
	result := build
			receiveConfirmedEvent: (CGWearerDamagedEvent
					confirmedFor: #wearer
					amount: 120
					from: #enemy
					at: 5).
	self assert: result first value equals: 120.
	self assert: result first durationSeconds equals: 10.
	build
		receiveConfirmedEvent: (travel
				value: 3 / 4
				value: #pve
				value: 5).
	build receiveConfirmedEvent: (cover value: #inCover value: 6).
	self
		assert: (build
				receiveConfirmedEvent: (CGWearerDamagedEvent
						confirmedFor: #wearer
						amount: 120
						from: #enemy
						at: 6)) isEmpty.
	build receiveConfirmedEvent: (cover value: #coverToCover value: 7).
	self
		assert: (build
				receiveConfirmedEvent: (travel
						value: 1 / 4
						value: #pvp
						value: 8)) isEmpty.
	result := build
			receiveConfirmedEvent: (travel
					value: 3 / 4
					value: #pvp
					value: 9).
	self assert: result first value closeTo: 30
]

{ #category : 'tests' }
CGTGExoticHolstersTest >> testCounterCyclesBothModeProfilesAndSidearmClearsWithoutAdvancing [
	| catalog holster first second pistol |
	catalog := ThatGameCatalog buildCatalog.
	holster := self instanceNamed: 'Centurion Scabbard' in: catalog.
	first := self weaponNamed: 'ACR' in: catalog.
	second := self weaponNamed: 'MP7' in: catalog.
	pistol := self weaponNamed: 'M1911' in: catalog.
	#(#(pve 20 50 12) #(pvp 10 25 10))
		do: [ :row | 
			| mode build stat damage rate magazine effect |
			mode := row first.
			build := CGGearSet
					equippedItems: {holster.
							first.
							second.
							pistol}
					confirmedAt: 0.
			stat := [ :name :weapon | 
				self
					stat: name
					base: 100
					in: build
					catalog: catalog
					from: weapon ].
			damage := stat value: 'Weapon Damage' value: second.
			rate := stat value: 'Rate of Fire' value: second.
			magazine := stat value: 'Magazine Capacity' value: first.
			effect := (self
					swapFrom: first
					to: second
					mode: mode
					at: 1
					in: build) first.
			self assert: effect value identicalTo: #firepower.
			self assert: effect durationSeconds equals: row fourth.
			self
				assert: (stat value: 'Weapon Damage' value: second)
				closeTo: damage + row second.
			self
				assert: (stat value: 'Rate of Fire' value: second)
				closeTo: rate + row second.
			effect := (self
					swapFrom: second
					to: pistol
					mode: mode
					at: 2
					in: build) first.
			self assert: effect kind identicalTo: #counterBonusEnded.
			self assert: (stat value: 'Weapon Damage' value: second) equals: damage.
			effect := (self
					swapFrom: pistol
					to: first
					mode: mode
					at: 3
					in: build) first.
			self assert: effect value identicalTo: #magazine.
			self
				assert: (stat value: 'Magazine Capacity' value: first)
				closeTo: magazine + row third.
			self assert: (stat value: 'Reload Speed' value: first) closeTo: 100.5.
			build advanceConfirmedTimeTo: 3 + row fourth.
			self assert: (stat value: 'Magazine Capacity' value: first) equals: magazine.
			self
				assert: (self
						swapFrom: first
						to: second
						mode: mode
						at: 3 + row fourth
						in: build) first value
				identicalTo: #firepower ]
]

{ #category : 'tests' }
CGTGExoticHolstersTest >> testDefibrillatorMitigatesShockAndCombinesRifleAndShield [
	| catalog holster shield rifle other build strike ready result |
	catalog := ThatGameCatalog buildCatalog.
	holster := self instanceNamed: 'Shocker Punch' in: catalog.
	shield := self instanceNamed: 'Bulwark Shield' in: catalog.
	rifle := self instanceNamed: 'St. Elmo''s Engine' in: catalog.
	other := self weaponNamed: 'ACR' in: catalog.
	build := CGGearSet
			equippedItems: {holster.
					shield.
					rifle.
					other}
			confirmedAt: 0.
	self
		assert: (self
				stat: 'Melee Damage'
				base: 100
				in: build
				catalog: catalog
				from: rifle)
		equals: 200.
	self
		assert: (self
				stat: 'Melee Damage'
				base: 100
				in: build
				catalog: catalog
				from: other)
		equals: 100.
	result := build
			receiveConfirmedEvent: (CGIncomingStatusEvent
					confirmed: #shock
					from: #enemy
					to: #wearer
					duration: 7
					at: 1).
	self assert: result first value equals: 7 / 2.
	self
		assert: (build
				receiveConfirmedEvent: (CGIncomingStatusEvent
						confirmed: #burn
						from: #enemy
						to: #wearer
						duration: 7
						at: 1)) isEmpty.
	strike := [ :weapon :time | 
		CGWeaponMeleeHitEvent
			confirmedFrom: weapon
			target: #enemy
			elite: false
			nearbyEnemies: {#enemy -> 0.
					#edge -> 5.
					#outside -> 5.1}
			at: time ].
	result := build receiveConfirmedEvent: (strike value: rifle value: 2).
	self assert: (result collect: #target) asArray equals: #(enemy).
	ready := shield item cooldownDuration max: 18.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: shield
				at: ready
				nearby: nil).
	self
		assert: (self
				stat: 'Melee Damage'
				base: 100
				in: build
				catalog: catalog
				from: rifle)
		equals: 300.
	self
		assert: (self
				stat: 'Melee Damage'
				base: 100
				in: build
				catalog: catalog
				from: other)
		equals: 200.
	self
		assert: (build receiveConfirmedEvent: (strike value: other value: ready)) isEmpty.
	result := build receiveConfirmedEvent: (strike value: rifle value: ready).
	self assert: (result collect: #target) asArray equals: #(enemy edge).
	self assert: (result allSatisfy: [ :effect | effect value == #shock ]).
	self
		assert: (build receiveConfirmedEvent: (strike value: rifle value: ready + 14.9)) isEmpty.
	self
		assert: (build receiveConfirmedEvent: (strike value: rifle value: ready + 15)) size
		equals: 2
]

{ #category : 'tests' }
CGTGExoticHolstersTest >> testDragonsGlareSelectsNearestEnemyAndUsesConfirmedCombatTime [
	| catalog build observe effects |
	catalog := ThatGameCatalog buildCatalog.
	build := CGGearSet
			equippedItems: {self instanceNamed: 'Imperial Dynasty' in: catalog}
			confirmedAt: 0.
	observe := [ :fighting :distances :time | 
		CGEnemyProximityEvent
			confirmedWithArmor: (self armorWith: 800)
			enemies: distances
			inCombat: fighting
			combatMode: #pve
			at: time ].
	self
		assert: (build
				receiveConfirmedEvent: (observe
						value: false
						value: {#near -> 1}
						value: 1)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (observe
						value: true
						value: {#outside -> 21}
						value: 2)) isEmpty.
	effects := build
			receiveConfirmedEvent: (observe
					value: true
					value: {#far -> 19.
							#closest -> 4.
							#otherAtSameRange -> 4}
					value: 3).
	self assert: effects first target identicalTo: #closest.
	self assert: effects first value identicalTo: #burn.
	build
		receiveConfirmedEvent: (CGStatusAppliedEvent
				confirmed: #burn
				from: #wearer
				target: #closest
				at: 3
				cause: effects first).
	self
		assert: (build
				receiveConfirmedEvent: (observe
						value: true
						value: {#near -> 1}
						value: 37.9)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (observe
						value: true
						value: {#boundary -> 20}
						value: 38)) first target
		identicalTo: #boundary
]

{ #category : 'tests' }
CGTGExoticHolstersTest >> testExoticHolstersGenerateTheirFixedTalents [
	| catalog release type pieces |
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog.
	type := catalog named: 'Holster' among: catalog itemTypes.
	pieces := (catalog itemsOfType: type)
			select: [ :item | item allowsTier: CGItemTier exotic ].
	self assert: pieces size equals: 6.
	#(#('Centurion Scabbard' 'Counter') #('Dodge City Gunslinger''s Holster' 'Quick Draw') #('Imperial Dynasty' 'Dragon''s Glare') #('Shocker Punch' 'Defibrillator') #('Waveform' 'Alternating Current') #('Nimble Holster' 'Bob and Weave'))
		do: [ :row | 
			| item instance talent |
			item := catalog named: row first among: pieces.
			talent := catalog named: row second among: catalog talents.
			instance := release
					generateItem: item
					atLevel: 100
					tier: CGItemTier exotic
					using: (Random seed: 23)
					requests: #().
			self assert: instance talents first identicalTo: talent.
			self assert: instance type identicalTo: type.
			self assert: instance tier identicalTo: CGItemTier exotic.
			self assert: item setMembership isNil.
			self assert: instance sockets isEmpty.
			self assert: instance minorAttributeRolls size equals: 2 ]
]

{ #category : 'tests' }
CGTGExoticHolstersTest >> testQuickDrawUsesWholeIntervalsCapsAndSpendsTheFirstShot [
	| catalog holster pistol main build shot effects base amount damageStat forced |
	catalog := ThatGameCatalog buildCatalog.
	holster := self instanceNamed: 'Dodge City Gunslinger''s Holster' in: catalog.
	pistol := self weaponNamed: 'M1911' in: catalog.
	main := self weaponNamed: 'ACR' in: catalog.
	build := CGGearSet
			equippedItems: {holster.
					main.
					pistol}
			confirmedAt: 0.
	self
		assert: (self
				swapFrom: main
				to: pistol
				mode: #pve
				at: 0.29
				in: build) isEmpty.
	self
		swapFrom: pistol
		to: main
		mode: #pve
		at: 1
		in: build.
	self
		assert: (self
				swapFrom: main
				to: pistol
				mode: #pve
				at: 1.3
				in: build) first value
		equals: 1.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: pistol
						landed: false
						at: 2)) first kind
		identicalTo: #quickDrawSpent.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: pistol
						landed: true
						at: 2.5)) isEmpty.
	self
		swapFrom: pistol
		to: main
		mode: #pve
		at: 3
		in: build.
	self
		assert: (self
				swapFrom: main
				to: pistol
				mode: #pve
				at: 50
				in: build) first value
		equals: 100.
	shot := self
			shotFrom: pistol
			landed: true
			at: 51.
	base := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			from: pistol.
	effects := build receiveConfirmedEvent: shot.
	forced := effects detect: [ :effect | effect kind == #forceHeadshot ].
	damageStat := catalog
			statRuleFor: (catalog named: 'Weapon Damage' among: catalog attributes).
	amount := (build
			calculateStat: damageStat
			base: 100
			context: (CGWeaponStatContext sourceItem: pistol recipient: #enemy)
			forShot: shot) value.
	self assert: amount closeTo: 11 * base.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: pistol
				target: #enemy
				at: 51
				facts: {#headshot -> true}
				cause: forced).
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: pistol
						landed: true
						at: 52)) isEmpty
]

{ #category : 'fixtures' }
CGTGExoticHolstersTest >> weaponNamed: aLabel in: aCatalog [
	| item talent |
	item := aCatalog named: aLabel among: aCatalog items.
	talent := aCatalog named: 'Steady Handed' among: aCatalog talents.
	^ item
		newInstanceUsing: (Random seed: 23)
		requests: {CGTalentSelectionRequest slot: item talentSlots first talent: talent}
]
