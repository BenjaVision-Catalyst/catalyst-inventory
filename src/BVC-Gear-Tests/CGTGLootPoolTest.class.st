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
	| catalog light dark exotic summit capacitor mask excluded |
	catalog := ThatGameCatalog buildCatalog.
	light := catalog named: 'Light Zone' among: catalog lootPools.
	dark := catalog named: 'Dark Zone' among: catalog lootPools.
	exotic := catalog named: 'Exotic Caches' among: catalog lootPools.
	summit := catalog named: 'The Summit Challenges' among: catalog lootPools.
	capacitor := catalog named: 'Capacitor' among: catalog items.
	mask := catalog named: 'Punch Drunk' among: catalog items.
	excluded := catalog named: 'System Corruption Mask' among: catalog items.
	self assert: (light includes: mask).
	self deny: (light includes: excluded).
	self assert: (dark includes: excluded).
	self assert: (exotic entryFor: capacitor) requiresBlueprint.
	self deny: (summit entryFor: capacitor) requiresBlueprint.
	self assert: ((catalog lootPoolsFor: capacitor) identityIncludes: exotic).
	self assert: ((catalog lootPoolsFor: capacitor) identityIncludes: summit).
	self
		assert: (catalog lootPools
				allSatisfy: [ :pool | pool members noneSatisfy: [ :item | item type label = 'Holster' ] ])
]
