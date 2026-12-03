Class {
	#name : 'CGTGLootPoolTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'tests' }
CGTGLootPoolTest >> testBlueprintGatesApplyToNormalAndExplicitDraws [
	| catalog pool capacitor chameleon foreign copy |
	catalog := ThatGameCatalog buildCatalog.
	capacitor := catalog named: 'Capacitor' among: catalog items.
	chameleon := catalog named: 'Chameleon' among: catalog items.
	pool := CGLootPool new
			label: 'Test Cache';
			sourceKind: #cache;
			yourself.
	pool
		add: capacitor
		requiringBlueprint: true
		chance: nil.
	pool
		add: chameleon
		requiringBlueprint: false
		chance: 0.05.
	self
		assert: pool members asArray
		equals: {capacitor.
				chameleon}.
	self
		assert: (pool membersAvailableWithBlueprints: #()) asArray
		equals: {chameleon}.
	self should: [ pool draw: capacitor ] raise: Error.
	self
		should: [ pool
				draw: capacitor
				atLevel: 100
				tier: CGItemTier exotic
				using: (Random seed: 227)
				requests: #() ]
		raise: Error.
	self
		assert: (pool
				drawUsing: [ :size | 
					self assert: size equals: 1.
					1 ]) item
		identicalTo: chameleon.
	foreign := ThatGameCatalog buildCatalog items
			detect: [ :item | item label = 'Capacitor' ].
	self
		assert: (pool membersAvailableWithBlueprints: {foreign}) asArray
		equals: {chameleon}.
	copy := pool
			draw: capacitor
			atLevel: 100
			tier: CGItemTier exotic
			using: (Random seed: 227)
			requests: #()
			blueprints: {capacitor}.
	self assert: copy item identicalTo: capacitor.
	self assert: copy itemLevel equals: 100.
	self assert: (pool entryFor: chameleon) dropChance closeTo: 0.05.
	self assert: (pool entryFor: capacitor) dropChance isNil
]

{ #category : 'tests' }
CGTGLootPoolTest >> testGalvestonRollsImpetusSeparatelyFromBTSUDatagloves [
	| catalog highEnd exotic impetus datagloves roll |
	catalog := ThatGameCatalog buildCatalog.
	highEnd := catalog
			named: 'Galveston at Camp White Oak High-End Rewards'
			among: catalog lootPools.
	exotic := catalog named: 'Galveston at Camp White Oak' among: catalog lootPools.
	impetus := catalog named: 'Impetus' among: catalog items.
	datagloves := catalog named: 'BTSU Datagloves' among: catalog items.
	self assert: highEnd sourceKind equals: #boss.
	self assert: highEnd members asArray equals: {impetus}.
	self assert: exotic members asArray equals: {datagloves}.
	roll := [ :pool :tier | 
		pool
			drawAtLevel: 100
			tier: tier
			using: (Random seed: 229)
			requests: #()
			blueprints: #() ].
	self
		assert: (roll value: highEnd value: CGItemTier highEnd) item
		identicalTo: impetus.
	self
		assert: (roll value: exotic value: CGItemTier exotic) item
		identicalTo: datagloves
]

{ #category : 'tests' }
CGTGLootPoolTest >> testGeneralLootContainsOnlyClassifiedPiecesAtLaunch [
	| catalog emberPieces |
	catalog := ThatGameCatalog buildCatalog.
	emberPieces := catalog items
			select: [ :item | item classifiedSet notNil and: [ item classifiedSet label = 'Ember Engine' ] ].
	self assert: emberPieces size equals: 5.
	#('Light Zone' 'Dark Zone')
		do: [ :name | 
			| pool |
			pool := catalog named: name among: catalog lootPools.
			self assert: (pool members allSatisfy: [ :item | item classifiedSet notNil ]).
			self assert: (emberPieces allSatisfy: [ :item | pool includes: item ]) ].
	self
		assert: (catalog lootPools
				noneSatisfy: [ :pool | #('Targeted Loot' 'Cache Rewards' 'Exotic Caches') includes: pool label ])
]

{ #category : 'tests' }
CGTGLootPoolTest >> testProvisionalMissionRewardsContainOnlyExotics [
	| catalog pool |
	catalog := ThatGameCatalog buildCatalog.
	pool := catalog named: 'Mission Exotic Rewards' among: catalog lootPools.
	self assert: pool sourceKind equals: #mission.
	self
		assert: (pool members
				allSatisfy: [ :item | item allowedTiers size = 1 and: [ item allowsTier: CGItemTier exotic ] ]).
	#('Caduceus' 'Underboss' 'Big Alejandro' 'The Sheriff' 'Whiplash' 'Investor' 'Harrier Pride' 'Beacon' 'Nurse''s Kneepads')
		do: [ :name | self assert: (pool includes: (catalog named: name among: catalog items)) ].
	self
		assert: (catalog items noneSatisfy: [ :item | item label includesSubstring: ' (PTS)' ])
]

{ #category : 'tests' }
CGTGLootPoolTest >> testRandomLootUsesEligibleTiersAndRequestsWithTheExistingItemFactory [
	| catalog pool weapon exotic item |
	catalog := ThatGameCatalog buildCatalog.
	weapon := catalog named: 'Police M4' among: catalog items.
	exotic := catalog named: 'Capacitor' among: catalog items.
	pool := CGLootPool new
			label: 'Test Chest';
			sourceKind: #cache;
			yourself.
	pool add: weapon.
	pool
		add: exotic
		requiringBlueprint: true
		chance: nil.
	item := pool
			drawAtLevel: 50
			tier: CGItemTier highEnd
			using: (Random seed: 229)
			requests: #()
			blueprints: {exotic}.
	self assert: item item identicalTo: weapon.
	self assert: item itemLevel equals: 50.
	self
		should: [ pool
				drawAtLevel: 100
				tier: CGItemTier exotic
				using: (Random seed: 229)
				requests: #() ]
		raise: Error.
	item := pool
			drawAtLevel: 100
			tier: CGItemTier exotic
			using: (Random seed: 229)
			requests: #()
			blueprints: {exotic}.
	self assert: item item identicalTo: exotic
]

{ #category : 'tests' }
CGTGLootPoolTest >> testThatGamePoolsLinkZonesBlueprintsAndBossSourcesByIdentity [
	| catalog light dark mission summit legendary capacitor mask excluded bighorn |
	catalog := ThatGameCatalog buildCatalog.
	light := catalog named: 'Light Zone' among: catalog lootPools.
	dark := catalog named: 'Dark Zone' among: catalog lootPools.
	mission := catalog named: 'Mission Exotic Rewards' among: catalog lootPools.
	summit := catalog named: 'The Summit Challenges' among: catalog lootPools.
	legendary := catalog named: 'Legendary Bosses' among: catalog lootPools.
	capacitor := catalog named: 'Capacitor' among: catalog items.
	mask := catalog named: 'Punch Drunk' among: catalog items.
	excluded := catalog named: 'System Corruption Mask' among: catalog items.
	bighorn := catalog named: 'The Bighorn' among: catalog items.
	self deny: (light includes: mask).
	self deny: (light includes: excluded).
	self assert: (dark includes: excluded).
	self deny: (dark includes: bighorn).
	self deny: (mission includes: bighorn).
	self assert: (legendary entryFor: bighorn) dropChance closeTo: 0.05.
	self assert: (mission entryFor: capacitor) requiresBlueprint.
	self deny: (summit entryFor: capacitor) requiresBlueprint.
	self assert: ((catalog lootPoolsFor: capacitor) identityIncludes: mission).
	self assert: ((catalog lootPoolsFor: capacitor) identityIncludes: summit).
	self
		assert: (catalog lootPools
				allSatisfy: [ :pool | pool members noneSatisfy: [ :item | item type label = 'Holster' ] ])
]

{ #category : 'tests' }
CGTGLootPoolTest >> testUnderbossDrawsItsFixedProfileFromMissionExoticRewards [
	| catalog pool definition instance |
	catalog := ThatGameCatalog buildCatalog.
	pool := catalog named: 'Mission Exotic Rewards' among: catalog lootPools.
	definition := catalog named: 'Underboss' among: catalog items.
	instance := pool
			draw: definition
			atLevel: 100
			tier: CGItemTier exotic
			using: (Random seed: 229)
			requests: #()
			blueprints: #().
	self assert: instance item identicalTo: definition.
	#(#('Weapon Damage' 39000) #('Rate of Fire' 850) #('Magazine Capacity' 32) #('Reload Time' 1.9) #('Optimal Range' 21))
		do: [ :expected | 
			| attribute value |
			attribute := catalog named: expected first among: catalog attributes.
			value := instance fixedAttributes
					detect: [ :each | each attribute == attribute ].
			self assert: value magnitude equals: expected second ]
]
