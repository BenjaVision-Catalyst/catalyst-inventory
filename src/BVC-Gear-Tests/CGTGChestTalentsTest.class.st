"
Verifies chest talent selection, mode profiles, confirmed triggers and fixed named gear.
"
Class {
	#name : 'CGTGChestTalentsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGChestTalentsTest >> hitFrom: aWeapon critical: aBoolean mode: aMode at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: aWeapon
				target: #enemy
				at: aTime
				facts: {#critical -> aBoolean.
						#combatMode -> aMode})
]

{ #category : 'fixtures' }
CGTGChestTalentsTest >> itemNamed: aLabel in: aCatalog [
	^ aCatalog named: aLabel among: aCatalog items
]

{ #category : 'fixtures' }
CGTGChestTalentsTest >> statNamed: aLabel in: aCatalog [
	^ aCatalog statRuleFor: (aCatalog named: aLabel among: aCatalog attributes)
]

{ #category : 'fixtures' }
CGTGChestTalentsTest >> swapFrom: outgoing to: incoming mode: aMode at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGWeaponSwapEvent
				confirmedFrom: outgoing
				to: incoming
				applyingTalentFrom: nil
				combatMode: aMode
				at: aTime)
]

{ #category : 'tests' }
CGTGChestTalentsTest >> testBracedUsesConfirmedCoverAndContributesFlatHandling [
	| catalog cases |
	catalog := ThatGameCatalog buildCatalog.
	cases := {{self vestWithTalentNamed: 'Braced' in: catalog.
				0.45.
				0.42}.
			{(self itemNamed: 'Vedmedytsya Vest' in: catalog) newInstance.
				0.50.
				0.58}}.
	cases
		do: [ :each | 
			| context build base |
			build := CGGearSet equippedItems: {each first}.
			context := CGWeaponStatContext sourceItem: nil recipient: #player.
			base := self
					valueFor: 'Weapon Handling'
					base: 0
					in: build
					context: context
					catalog: catalog.
			context inCover: true.
			self
				assert: ((self
						valueFor: 'Weapon Handling'
						base: 0
						in: build
						context: context
						catalog: catalog) - base - each second) abs < 0.000001.
			context combatMode: #pvp.
			self
				assert: ((self
						valueFor: 'Weapon Handling'
						base: 0
						in: build
						context: context
						catalog: catalog) - base - each third) abs < 0.000001.
			context inCover: false.
			self
				assert: (self
						valueFor: 'Weapon Handling'
						base: 0
						in: build
						context: context
						catalog: catalog)
				equals: base ]
]

{ #category : 'tests' }
CGTGChestTalentsTest >> testGlassCannonAppliesAtTheDamageSettlementStageInBothModes [
	| catalog cases context |
	catalog := ThatGameCatalog buildCatalog.
	context := CGStatContext sourceItem: nil recipient: #player.
	cases := {{self vestWithTalentNamed: 'Glass Cannon' in: catalog.
				#(125 150 120 140)}.
			{(self itemNamed: 'The Sacrifice' in: catalog) newInstance.
				#(130 160 125 150)}}.
	cases
		do: [ :each | 
			| build values |
			build := CGGearSet equippedItems: {each first}.
			values := each second.
			context combatMode: #pve.
			self
				assert: ((self
						valueFor: 'Damage Dealt'
						base: 100
						in: build
						context: context
						catalog: catalog) - values first) abs < 0.000001.
			self
				assert: ((self
						valueFor: 'Damage Taken'
						base: 100
						in: build
						context: context
						catalog: catalog) - values second) abs < 0.000001.
			context combatMode: #pvp.
			self
				assert: ((self
						valueFor: 'Damage Dealt'
						base: 100
						in: build
						context: context
						catalog: catalog) - values third) abs < 0.000001.
			self
				assert: ((self
						valueFor: 'Damage Taken'
						base: 100
						in: build
						context: context
						catalog: catalog) - values fourth) abs < 0.000001 ]
]

{ #category : 'tests' }
CGTGChestTalentsTest >> testGunslingerUsesConfirmedSwapsAndExactWindowBoundaries [
	| catalog outgoing incoming unequipped standard named |
	catalog := ThatGameCatalog buildCatalog.
	outgoing := (self itemNamed: 'ACR' in: catalog) newInstance.
	incoming := (self itemNamed: 'MP7' in: catalog) newInstance.
	unequipped := (self itemNamed: 'Super 90' in: catalog) newInstance.
	standard := self vestWithTalentNamed: 'Gunslinger' in: catalog.
	named := (self itemNamed: 'Robin' in: catalog) newInstance.
	{{standard.
			#pve.
			5.
			1.23}.
		{standard.
			#pvp.
			4.
			1.15}.
		{named.
			#pve.
			5.
			1.28}.
		{named.
			#pvp.
			4.
			1.20}}
		do: [ :row | 
			| build context base damage mode time |
			mode := row second.
			time := row third.
			build := CGGearSet
					equippedItems: {row first.
							outgoing.
							incoming}.
			context := (CGStatContext sourceItem: nil recipient: #player)
					combatMode: mode;
					yourself.
			damage := [ self
					valueFor: 'Weapon Damage'
					base: 100
					in: build
					context: context
					catalog: catalog ].
			base := damage value.
			self
				swapFrom: outgoing
				to: unequipped
				mode: mode
				at: 0
				in: build.
			self assert: damage value equals: base.
			self
				swapFrom: outgoing
				to: incoming
				mode: mode
				at: 1
				in: build.
			self assert: (damage value - (base * row fourth)) abs < 0.000001.
			self
				swapFrom: incoming
				to: outgoing
				mode: mode
				at: 2
				in: build.
			self assert: damage value equals: base.
			self
				swapFrom: outgoing
				to: incoming
				mode: mode
				at: 3
				in: build.
			self assert: damage value equals: base.
			self
				swapFrom: incoming
				to: outgoing
				mode: mode
				at: 2 + time
				in: build.
			self assert: (damage value - (base * row fourth)) abs < 0.000001.
			build advanceConfirmedTimeTo: 2 + time + time.
			self assert: damage value equals: base ]
]

{ #category : 'tests' }
CGTGChestTalentsTest >> testObliterateExpiresStacksIndividuallyAndRespectsBothCaps [
	| catalog weapon standard named |
	catalog := ThatGameCatalog buildCatalog.
	weapon := (self itemNamed: 'ACR' in: catalog) newInstance.
	standard := self vestWithTalentNamed: 'Obliterate' in: catalog.
	named := (self itemNamed: 'Equalizer' in: catalog) newInstance.
	{{standard.
			#pve.
			20}.
		{standard.
			#pvp.
			16}.
		{named.
			#pve.
			24}.
		{named.
			#pvp.
			20}}
		do: [ :row | 
			| build context damage base mode cap |
			mode := row second.
			cap := row third.
			build := CGGearSet
					equippedItems: {row first.
							weapon}.
			context := (CGStatContext sourceItem: nil recipient: #player)
					combatMode: mode;
					yourself.
			damage := [ self
					valueFor: 'Weapon Damage'
					base: 100
					in: build
					context: context
					catalog: catalog ].
			base := damage value.
			self
				hitFrom: weapon
				critical: false
				mode: mode
				at: 0
				in: build.
			self assert: damage value equals: base.
			self
				hitFrom: weapon
				critical: true
				mode: mode
				at: 1
				in: build.
			cap
				timesRepeat: [ self
						hitFrom: weapon
						critical: true
						mode: mode
						at: 2
						in: build ].
			self assert: (damage value - (base * (1 + (cap * 0.01)))) abs < 0.000001.
			build advanceConfirmedTimeTo: 11.
			self
				assert: (damage value - (base * (1 + ((cap - 1) * 0.01)))) abs < 0.000001.
			self
				hitFrom: weapon
				critical: true
				mode: mode
				at: 11
				in: build.
			self assert: (damage value - (base * (1 + (cap * 0.01)))) abs < 0.000001.
			build advanceConfirmedTimeTo: 12.
			self assert: (damage value - (base * 1.01)) abs < 0.000001 ]
]

{ #category : 'tests' }
CGTGChestTalentsTest >> testRegularVestsShareTheStandardPoolAndNamedVestsKeepTheirFixedTalents [
	| catalog pool regular named expected |
	catalog := ThatGameCatalog buildCatalog.
	pool := catalog named: 'Chest Talents' among: catalog pools.
	expected := #('Braced' 'Glass Cannon' 'Gunslinger' 'Obliterate' 'Spotter').
	expected
		do: [ :label | self assert: (pool members anySatisfy: [ :talent | talent label = label ]) ].
	self
		deny: (pool members anySatisfy: [ :talent | talent label beginsWith: 'Perfect' ]).
	regular := self itemNamed: 'Gila Guard Vest' in: catalog.
	self assert: regular talentSlots first talentPool identicalTo: pool.
	self
		assert: (self itemNamed: 'Royal Works Vest' in: catalog) talentSlots first talentPool
		identicalTo: pool.
	#(#('Vedmedytsya Vest' 'Petrov Defense Group' 'Perfect Braced' 'Weapon Damage Bonus') #('The Sacrifice' 'Providence Defense' 'Perfect Glass Cannon' 'Weapon Damage Bonus') #('Closer' 'Uzina Getica' 'Perfect Spotter' 'Armour') #('Robin' 'Royal Works' 'Perfect Gunslinger' 'Weapon Damage Bonus') #('Equalizer' 'Unit Alloys' 'Perfect Obliterate' 'Weapon Damage Bonus'))
		do: [ :row | 
			| gear instance expectedBrand |
			gear := self itemNamed: row first in: catalog.
			expectedBrand := catalog named: row second among: catalog itemSets.
			self assert: gear setMembership identicalTo: expectedBrand.
			self assert: gear allowedTiers equals: {CGItemTier highEnd}.
			instance := gear newInstanceUsing: (Random seed: 37) requests: #().
			self
				assert: instance talents first
				identicalTo: (catalog named: row third among: catalog talents).
			self
				assert: instance majorAttributeRolls first value attribute label
				equals: row fourth.
			self assert: gear attributeLayout minorSlots size equals: 2.
			self assert: gear sockets first interface label equals: 'Gear Mod' ]
]

{ #category : 'tests' }
CGTGChestTalentsTest >> testSpotterAmplifiesOnlyPulsedTargetsForWeaponsAndGadgets [
	| catalog cases |
	catalog := ThatGameCatalog buildCatalog.
	cases := {{self vestWithTalentNamed: 'Spotter' in: catalog.
				1.15.
				1.10}.
			{(self itemNamed: 'Closer' in: catalog) newInstance.
				1.20.
				1.15}}.
	cases
		do: [ :each | 
			| build |
			build := CGGearSet equippedItems: {each first}.
			{'Weapon Damage' -> CGWeaponStatContext.
				'Gadget Damage' -> CGStatContext}
				do: [ :entry | 
					| ctx base |
					ctx := entry value sourceItem: nil recipient: #enemy.
					ctx targetStatuses: #(bleed).
					base := self
							valueFor: entry key
							base: 100
							in: build
							context: ctx
							catalog: catalog.
					ctx targetStatuses: #(pulse bleed).
					self
						assert: ((self
								valueFor: entry key
								base: 100
								in: build
								context: ctx
								catalog: catalog) - (base * each second)) abs < 0.000001.
					ctx combatMode: #pvp.
					self
						assert: ((self
								valueFor: entry key
								base: 100
								in: build
								context: ctx
								catalog: catalog) - (base * each third)) abs < 0.000001.
					ctx targetStatuses: #().
					self
						assert: (self
								valueFor: entry key
								base: 100
								in: build
								context: ctx
								catalog: catalog)
						equals: base ] ]
]

{ #category : 'fixtures' }
CGTGChestTalentsTest >> valueFor: aLabel base: aBase in: aBuild context: aContext catalog: aCatalog [
	^ (aBuild
		calculateStat: (self statNamed: aLabel in: aCatalog)
		base: aBase
		context: aContext) value
]

{ #category : 'fixtures' }
CGTGChestTalentsTest >> vestWithTalentNamed: aTalentName in: aCatalog [
	| vest talent slot |
	vest := self itemNamed: 'Gila Guard Vest' in: aCatalog.
	talent := aCatalog named: aTalentName among: aCatalog talents.
	slot := vest talentSlots first.
	^ vest
		newInstanceUsing: (Random seed: 13)
		requests: {CGTalentSelectionRequest slot: slot talent: talent}
]
