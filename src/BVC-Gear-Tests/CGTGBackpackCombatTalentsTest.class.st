"
Exercises weapon swaps, defeat stacks, proximity, cover and headshot windows.
"
Class {
	#name : 'CGTGBackpackCombatTalentsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGBackpackCombatTalentsTest >> cover: state at: time [
	^ CGCoverChangedEvent
		confirmedFor: #wearer
		state: state
		allies: #()
		combatMode: #pve
		at: time
]

{ #category : 'fixtures' }
CGTGBackpackCombatTalentsTest >> damageIn: aBuild catalog: aCatalog context: aContext [
	| attribute |
	attribute := aCatalog named: 'Weapon Damage' among: aCatalog attributes.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: 100
		context: aContext) value
]

{ #category : 'fixtures' }
CGTGBackpackCombatTalentsTest >> hitFrom: aWeapon zone: hitZone defeated: defeated mode: mode at: time [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: time
		facts: {#hitZone -> hitZone.
				#defeatedTarget -> defeated.
				#combatMode -> mode}
]

{ #category : 'fixtures' }
CGTGBackpackCombatTalentsTest >> itemNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 97)
		requests: #()
]

{ #category : 'fixtures' }
CGTGBackpackCombatTalentsTest >> itemNamed: aLabel talent: aTalentName in: aCatalog [
	| item talent |
	item := aCatalog named: aLabel among: aCatalog items.
	talent := aCatalog named: aTalentName among: aCatalog talents.
	^ item
		newInstanceUsing: (Random seed: 97)
		requests: {CGTalentSelectionRequest slot: item talentSlots first talent: talent}
]

{ #category : 'fixtures' }
CGTGBackpackCombatTalentsTest >> proximityAlly: ally gadget: gadget at: time [
	^ CGProximityChangedEvent
		confirmedFor: #wearer
		nearestAllyMetres: ally
		nearestEligibleGadgetMetres: gadget
		at: time
]

{ #category : 'fixtures' }
CGTGBackpackCombatTalentsTest >> swapFrom: aWeapon to: another at: time in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGWeaponSwapEvent
				confirmedFrom: aWeapon
				to: another
				at: time)
]

{ #category : 'tests' }
CGTGBackpackCombatTalentsTest >> testCompanionUsesStoredAllyAndGadgetProximityOnce [
	| catalog standard perfect |
	catalog := ThatGameCatalog buildCatalog.
	standard := self
			itemNamed: 'Gila Guard Backpack'
			talent: 'Companion'
			in: catalog.
	perfect := self itemNamed: 'Henri' in: catalog.
	{{standard.
			5.
			115}.
		{perfect.
			10.
			120}}
		do: [ :row | 
			| build ctx damage current radius |
			radius := row second.
			build := CGGearSet equippedItems: #() confirmedAt: 0.
			ctx := CGStatContext sourceItem: nil recipient: #enemy.
			damage := [ self
					damageIn: build
					catalog: catalog
					context: ctx ].
			build
				receiveConfirmedEvent: (self
						proximityAlly: radius
						gadget: nil
						at: 1).
			build equippedItems: {row first} confirmedAt: 1.
			self assert: damage value closeTo: row third.
			current := self
					proximityAlly: radius
					gadget: radius
					at: 2.
			self assert: (build receiveConfirmedEvent: current) isEmpty.
			self assert: damage value closeTo: row third.
			build
				receiveConfirmedEvent: (self
						proximityAlly: radius + 1
						gadget: radius
						at: 3).
			self assert: damage value closeTo: row third.
			self
				assert: (build
						receiveConfirmedEvent: (self
								proximityAlly: nil
								gadget: radius + 0.1
								at: 4)) first kind
				equals: #talentBonusEnded.
			self assert: damage value equals: 100 ]
]

{ #category : 'tests' }
CGTGBackpackCombatTalentsTest >> testComposureUsesConfirmedCoverAndClearsDuringCoverToCover [
	| catalog standard perfect |
	catalog := ThatGameCatalog buildCatalog.
	standard := self
			itemNamed: 'Gila Guard Backpack'
			talent: 'Composure'
			in: catalog.
	perfect := self itemNamed: 'Bulldog' in: catalog.
	{{standard.
			0.15}.
		{perfect.
			0.20}}
		do: [ :row | 
			| build ctx damage base |
			build := CGGearSet equippedItems: {row first} confirmedAt: 0.
			ctx := (CGStatContext sourceItem: nil recipient: #enemy)
					inCover: false;
					yourself.
			damage := [ self
					damageIn: build
					catalog: catalog
					context: ctx ].
			base := damage value.
			self
				assert: (build receiveConfirmedEvent: (self cover: #inCover at: 1)) first kind
				equals: #talentBonusActivated.
			self assert: damage value closeTo: base * (1 + row second).
			self
				assert: (build receiveConfirmedEvent: (self cover: #coverToCover at: 2)) first kind
				equals: #talentBonusEnded.
			self assert: damage value equals: base.
			build receiveConfirmedEvent: (self cover: #inCover at: 3).
			self assert: damage value closeTo: base * (1 + row second).
			build receiveConfirmedEvent: (self cover: #exposed at: 4).
			self assert: damage value equals: base ]
]

{ #category : 'tests' }
CGTGBackpackCombatTalentsTest >> testConcussionKeepsSeparateHitAndDefeatWindows [
	| catalog standard perfect normal marksman definition talent |
	catalog := ThatGameCatalog buildCatalog.
	standard := self
			itemNamed: 'Gila Guard Backpack'
			talent: 'Concussion'
			in: catalog.
	talent := catalog named: 'Perfect Concussion' among: catalog talents.
	definition := CGGear new
			type: standard type;
			talentSlots: {CGTalentSlot fixed: talent};
			yourself.
	perfect := definition newInstance.
	normal := self weaponNamed: 'ACR' in: catalog.
	marksman := self weaponNamed: 'M700 Tactical' in: catalog.
	{{standard.
			0.10}.
		{perfect.
			0.20}}
		do: [ :row | 
			| build ctx damage base effects |
			build := CGGearSet
					equippedItems: {row first.
							normal.
							marksman}
					confirmedAt: 0.
			ctx := self weaponContextFor: normal distance: 20.
			damage := [ self
					damageIn: build
					catalog: catalog
					context: ctx ].
			base := damage value.
			self
				assert: (build
						receiveConfirmedEvent: (self
								hitFrom: normal
								zone: #body
								defeated: true
								mode: #pve
								at: 1)) isEmpty.
			effects := build
					receiveConfirmedEvent: (self
							hitFrom: normal
							zone: #head
							defeated: true
							mode: #pve
							at: 2).
			self assert: (effects collect: #durationSeconds) asArray equals: #(1.5 10).
			self assert: damage value closeTo: base * (1.15 + row second).
			build advanceConfirmedTimeTo: 3.5.
			self assert: damage value closeTo: base * 1.15.
			effects := build
					receiveConfirmedEvent: (self
							hitFrom: marksman
							zone: #head
							defeated: false
							mode: #pve
							at: 9).
			self assert: effects first durationSeconds equals: 5.
			self assert: damage value closeTo: base * (1.15 + row second).
			build advanceConfirmedTimeTo: 12.
			self assert: damage value closeTo: base * (1 + row second).
			build advanceConfirmedTimeTo: 14.
			self assert: damage value equals: base ]
]

{ #category : 'tests' }
CGTGBackpackCombatTalentsTest >> testNamedPiecesResolveTheirPerfectTalentsAndRegularPoolStaysStandard [
	| catalog pool |
	catalog := ThatGameCatalog buildCatalog.
	pool := catalog named: 'Backpack Talents' among: catalog pools.
	self
		assert: (#('Versatile' 'Unstoppable Force' 'Companion' 'Composure' 'Concussion')
				allSatisfy: [ :label | pool members anySatisfy: [ :talent | talent label = label ] ]).
	self
		deny: (pool members anySatisfy: [ :talent | talent label beginsWith: 'Perfect' ]).
	#(#('Backbone' 'Backpack' 'Perfectly Unstoppable Force') #('Vigil' 'Backpack' 'Perfect Versatile') #('Bulldog' 'Backpack' 'Perfect Composure') #('Henri' 'Chest' 'Perfect Companion'))
		do: [ :row | 
			| instance |
			instance := self itemNamed: row first in: catalog.
			self assert: instance type label equals: row second.
			self
				assert: instance talents first
				identicalTo: (catalog named: row third among: catalog talents) ]
]

{ #category : 'tests' }
CGTGBackpackCombatTalentsTest >> testUnstoppableForceCountsConfirmedDefeatsAndRefreshesAtCap [
	| catalog standard perfect weapon |
	catalog := ThatGameCatalog buildCatalog.
	standard := self
			itemNamed: 'Gila Guard Backpack'
			talent: 'Unstoppable Force'
			in: catalog.
	perfect := self itemNamed: 'Backbone' in: catalog.
	weapon := self weaponNamed: 'ACR' in: catalog.
	{{standard.
			#pve.
			0.05.
			15.
			5.
			2}.
		{standard.
			#pvp.
			0.14.
			6.
			2.
			1}.
		{perfect.
			#pve.
			0.07.
			15.
			5.
			2}.
		{perfect.
			#pvp.
			0.18.
			10.
			2.
			2}}
		do: [ :row | 
			| mode build context damage base add grenade bonus |
			mode := row second.
			bonus := row third.
			build := CGGearSet
					equippedItems: {row first.
							weapon}
					confirmedAt: 0.
			context := (self weaponContextFor: weapon distance: 10)
					combatMode: mode;
					yourself.
			damage := [ self
					damageIn: build
					catalog: catalog
					context: context ].
			base := damage value.
			add := [ :time | 
				build
					receiveConfirmedEvent: (self
							hitFrom: weapon
							zone: #body
							defeated: true
							mode: mode
							at: time) ].
			grenade := [ :id :count :time | 
				build
					receiveConfirmedEvent: (CGGrenadeResolvedEvent
							confirmedFor: id
							thrownBy: #wearer
							defeats: count
							combatMode: mode
							at: time) ].
			self
				assert: (grenade
						value: #empty
						value: 0
						value: 1) isEmpty.
			self
				assert: (build
						receiveConfirmedEvent: (self
								hitFrom: weapon
								zone: #body
								defeated: false
								mode: mode
								at: 1)) isEmpty.
			self assert: damage value equals: base.
			add value: 2.
			self assert: damage value closeTo: base * (1 + bonus).
			grenade
				value: #one
				value: 1
				value: 3.
			self
				assert: damage value
				closeTo: base * (1 + ((1 + row sixth min: row fifth) * bonus)).
			grenade
				value: #many
				value: 4
				value: 4.
			self assert: damage value closeTo: base * (1 + (row fifth * bonus)).
			add value: 5.
			build advanceConfirmedTimeTo: 4 + row fourth.
			self assert: damage value closeTo: base * (1 + (row fifth * bonus)).
			build advanceConfirmedTimeTo: 5 + row fourth.
			self assert: damage value equals: base.
			add value: 6 + row fourth.
			self assert: damage value closeTo: base * (1 + bonus) ]
]

{ #category : 'tests' }
CGTGBackpackCombatTalentsTest >> testVersatileUsesAllBandsAndTheIncomingWeaponOnly [
	| catalog standard perfect primary secondary gear |
	catalog := ThatGameCatalog buildCatalog.
	standard := self
			itemNamed: 'Gila Guard Backpack'
			talent: 'Versatile'
			in: catalog.
	perfect := self itemNamed: 'Vigil' in: catalog.
	primary := CGEquipmentSlot primary.
	secondary := CGEquipmentSlot secondary.
	gear := CGEquipmentSlot accepting: CGGearType.
	{{standard.
			1.35.
			1.10}.
		{perfect.
			1.45.
			1.20}}
		do: [ :edition | 
			#(#('Six12' #(14.9 15 25 25.1) #(2 1 1 1)) #('MP7' #(14.9 15 25 25.1) #(2 1 1 1)) #('ACR' #(14.9 15 25 25.1) #(1 3 3 1)) #('Stoner LAMG' #(14.9 15 25 25.1) #(1 3 3 1)) #('M1A CQB' #(14.9 15 25 25.1) #(1 1 1 2)) #('M700 Tactical' #(14.9 15 25 25.1) #(1 1 1 2)))
				do: [ :row | 
					| incoming outgoing build results baseline outgoingContext outgoingBase activation |
					incoming := self weaponNamed: row first in: catalog.
					outgoing := self weaponNamed: 'FAL' in: catalog.
					build := CGGearSet
							equipmentSlots: {primary.
									secondary.
									gear}.
					build
						equip: outgoing
						in: primary
						confirmedAt: 0.
					build
						equip: incoming
						in: secondary
						confirmedAt: 0.
					build
						equip: edition first
						in: gear
						confirmedAt: 0.
					results := [ row second
							collect: [ :metres | 
								self
									damageIn: build
									catalog: catalog
									context: (self weaponContextFor: incoming distance: metres) ] ].
					baseline := results value.
					outgoingContext := self weaponContextFor: outgoing distance: 20.
					outgoingBase := self
							damageIn: build
							catalog: catalog
							context: outgoingContext.
					activation := (self
							swapFrom: outgoing
							to: incoming
							at: 1
							in: build) detect: [ :effect | effect kind == #talentBonusActivated ].
					self assert: activation durationSeconds equals: 10.
					self assert: activation value identicalTo: incoming.
					(results value with: baseline collect: [ :current :base | current / base ])
						with: row third
						do: [ :measured :index | 
							self
								assert: measured
								closeTo: ({1.
										edition second.
										edition third} at: index) ].
					self
						assert: (self
								damageIn: build
								catalog: catalog
								context: outgoingContext)
						equals: outgoingBase.
					build advanceConfirmedTimeTo: 11.
					self assert: results value equals: baseline ] ]
]

{ #category : 'tests' }
CGTGBackpackCombatTalentsTest >> testVersatileUsesExactTypeCooldownAndRejectsAuxiliarySwaps [
	| catalog backpack primary secondary auxiliary gear build rifle first second sidearm effects |
	catalog := ThatGameCatalog buildCatalog.
	backpack := self itemNamed: 'Vigil' in: catalog.
	primary := CGEquipmentSlot primary.
	secondary := CGEquipmentSlot secondary.
	auxiliary := CGEquipmentSlot auxiliary.
	gear := CGEquipmentSlot accepting: CGGearType.
	build := CGGearSet
			equipmentSlots: {primary.
					secondary.
					auxiliary.
					gear}.
	rifle := self weaponNamed: 'ACR' in: catalog.
	first := self weaponNamed: 'MP7' in: catalog.
	second := self weaponNamed: 'MP7' in: catalog.
	sidearm := self weaponNamed: 'M1911' in: catalog.
	build
		equip: rifle
		in: primary
		confirmedAt: 0.
	build
		equip: first
		in: secondary
		confirmedAt: 0.
	build
		equip: sidearm
		in: auxiliary
		confirmedAt: 0.
	build
		equip: backpack
		in: gear
		confirmedAt: 0.
	self
		assert: ((self
				swapFrom: rifle
				to: first
				at: 1
				in: build) anySatisfy: [ :effect | effect kind == #talentBonusActivated ]).
	self
		assert: ((self
				swapFrom: first
				to: rifle
				at: 2
				in: build) anySatisfy: [ :effect | effect kind == #talentBonusActivated ]).
	build
		equip: second
		in: secondary
		confirmedAt: 3.
	effects := self
			swapFrom: rifle
			to: second
			at: 5
			in: build.
	self assert: ((effects collect: #kind) includes: #talentBonusEnded).
	self deny: ((effects collect: #kind) includes: #talentBonusActivated).
	self
		deny: ((self
				swapFrom: sidearm
				to: second
				at: 5.5
				in: build) anySatisfy: [ :effect | effect kind == #talentBonusActivated ]).
	self
		assert: ((self
				swapFrom: rifle
				to: second
				at: 6
				in: build) anySatisfy: [ :effect | effect kind == #talentBonusActivated ])
]

{ #category : 'fixtures' }
CGTGBackpackCombatTalentsTest >> weaponContextFor: aWeapon distance: metres [
	^ (CGWeaponStatContext sourceItem: aWeapon recipient: #enemy)
		distanceMetres: metres;
		yourself
]

{ #category : 'fixtures' }
CGTGBackpackCombatTalentsTest >> weaponNamed: aLabel in: aCatalog [
	^ self
		itemNamed: aLabel
		talent: 'Steady Handed'
		in: aCatalog
]
