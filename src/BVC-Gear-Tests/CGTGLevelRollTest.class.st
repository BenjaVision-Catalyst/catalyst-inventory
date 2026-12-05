Class {
	#name : 'CGTGLevelRollTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'tests' }
CGTGLevelRollTest >> testCaduceusGeneratesAtMaximumLevelAndProjectsAsExotic [
	| catalog release definition pool low full drawn legacy basic row restored rolls core request |
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogRelease catalog: catalog after: nil.
	definition := catalog named: 'Caduceus' among: catalog items.
	pool := catalog named: 'Mission Exotic Rewards' among: catalog lootPools.
	low := release
			generateItem: definition
			atNormalizedLevel: 0.1
			using: (Random seed: 42)
			requests: #().
	full := release
			generateItem: definition
			atNormalizedLevel: 1.0
			using: (Random seed: 42)
			requests: #().
	core := low majorAttributeRolls first.
	request := CGAttributeRollRequest
			slot: core slot
			minimum: core hardMaximum
			maximum: core hardMaximum.
	drawn := release
			drawEquipmentFromPool: pool
			atNormalizedLevel: 0.2
			fixedTier: CGItemTier exotic
			using: (Random seed: 42)
			requests: {request}
			blueprints: #()
			matching: [ :item | item == definition ].
	legacy := definition newInstanceAtLevel: 5 tier: CGItemTier exotic.
	basic := definition newInstance.
	restored := STON fromString: (STON toString: drawn).
	{low.
		full.
		drawn.
		legacy.
		basic.
		restored}
		do: [ :instance |
			self assert: instance normalizedItemLevel equals: 1.0.
			self assert: instance tier number equals: 6 ].
	rolls := [ :instance |
		instance majorAttributeRolls , instance minorAttributeRolls
			collect: [ :roll |
				{roll value magnitude.
					roll generationBounds} ] ].
	self assert: (rolls value: low) equals: (rolls value: full).
	self
		assert: ((rolls value: drawn)
				allSatisfy: [ :pair |
					pair second notNil
						and: [ pair first between: pair second first and: pair second second ] ]).
	row := CIInventoryEquipmentSummary
			item: 'caduceus-test'
			fromDefinition: (CIInventoryItemDefinition
					id: definition identifier asString
					name: definition label
					icon: nil)
			metadata: (Dictionary new
					at: #presentationKind put: 'weapon';
					at: #inventoryTypeCount put: 1;
					yourself).
	row := row withCarriedObject: restored.
	self
		assert: ((CGInventoryItemPresentation on: row) tileFields at: 'tierId')
		equals: 6
]

{ #category : 'tests' }
CGTGLevelRollTest >> testEveryExoticGeneratesAtMaximumLevel [
	| catalog release exotics |
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogRelease catalog: catalog after: nil.
	exotics := catalog items
			select: [ :item | (item isWeapon or: [ item isGear ]) and: [ item allowsTier: CGItemTier exotic ] ].
	self assert: (exotics anySatisfy: #isGear).
	self assert: (exotics anySatisfy: #isWeapon).
	exotics
		do: [ :definition |
			| item restored |
			item := release
					generateItem: definition
					atNormalizedLevel: 0.25
					using: (Random seed: 179)
					requests: #().
			self assert: item normalizedItemLevel equals: 1.0.
			self assert: item tier number equals: 6.
			self
				assert: (item majorAttributeRolls , item minorAttributeRolls
						allSatisfy: [ :roll | roll generationBounds isNil or: [ roll generationMaximum = roll hardMaximum ] ]).
			item initializeNormalizedItemLevel: 0.25 tier: CGItemTier exotic.
			restored := STON fromString: (STON toString: item).
			self assert: restored normalizedItemLevel equals: 1.0.
			item initializeNormalizedItemLevel: nil tier: nil.
			restored := STON fromString: (STON toString: item).
			self assert: restored normalizedItemLevel equals: 1.0.
			self assert: restored tier number equals: 6 ]
]

{ #category : 'tests' }
CGTGLevelRollTest >> testFixedTiersAndAuthoredValuesKeepTheirMeaning [
	| catalog release mission light exotic classified armor utility |
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogRelease catalog: catalog after: nil.
	mission := catalog
			named: 'Galveston at Camp White Oak'
			among: catalog lootPools.
	light := catalog named: 'Light Zone' among: catalog lootPools.
	exotic := release
			drawEquipmentFromPool: mission
			atNormalizedLevel: 0.2
			fixedTier: CGItemTier exotic
			using: (Random seed: 7)
			requests: #()
			blueprints: #()
			matching: [ :item | item label = 'BTSU Datagloves' ].
	classified := release
			drawEquipmentFromPool: light
			atNormalizedLevel: 0.92
			fixedTier: CGItemTier gearSet
			using: (Random seed: 7)
			requests: #()
			blueprints: #().
	self assert: exotic tier equals: CGItemTier exotic.
	self assert: exotic normalizedItemLevel equals: 1.0.
	self assert: classified tier equals: CGItemTier gearSet.
	self assert: classified normalizedItemLevel equals: 0.92.
	armor := release
			generateItem: classified item
			atNormalizedLevel: 1
			using: (Random seed: 7)
			requests: #().
	self assert: classified baseArmor < armor baseArmor.
	utility := exotic fixedAttributes
			detect: [ :value | value attribute label = 'Utility' ].
	self assert: utility magnitude equals: 1
]

{ #category : 'tests' }
CGTGLevelRollTest >> testGeneratedRollsPersistAndLegacyRollsKeepTheirBounds [
	| catalog release weapon random newItem legacyItem restored rolls request |
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogRelease catalog: catalog after: nil.
	weapon := catalog named: 'Police M4' among: catalog items.
	random := Random seed: 4521.
	newItem := release
			generateItem: weapon
			atNormalizedLevel: 0.26
			using: random
			requests: #().
	self assert: newItem tier equals: CGItemTier specialized.
	restored := STON fromString: (STON toString: newItem).
	rolls := [ :item | item majorAttributeRolls , item minorAttributeRolls ].
	self deny: (rolls value: newItem) isEmpty.
	(rolls value: newItem)
		with: (rolls value: restored)
		do: [ :original :saved |
			self assert: saved value magnitude equals: original value magnitude.
			self assert: saved generationBounds equals: original generationBounds.
			self
				assert: (saved value magnitude
						between: saved generationBounds first
						and: saved generationMaximum).
			self assert: saved generationMaximum < saved hardMaximum ].
	legacyItem := weapon newInstanceAtLevel: 23 tier: CGItemTier highEnd.
	restored := STON fromString: (STON toString: legacyItem).
	(rolls value: legacyItem)
		with: (rolls value: restored)
		do: [ :original :saved |
			self assert: saved value magnitude equals: original value magnitude.
			self assert: saved generationBounds isNil.
			self assert: saved generationMaximum equals: saved hardMaximum ].
	request := CGAttributeRollRequest
			slot: (rolls value: newItem) first slot
			minimum: (rolls value: newItem) first hardMaximum
			maximum: (rolls value: newItem) first hardMaximum.
	self
		should: [ release
				generateItem: weapon
				atNormalizedLevel: 0.26
				using: random
				requests: {request} ]
		raise: Error
]

{ #category : 'tests' }
CGTGLevelRollTest >> testPoolWeightsAreRelativeAndEligibilityComesFirst [
	| catalog first second disabled boss chest random hits |
	catalog := ThatGameCatalog buildCatalog.
	first := catalog named: 'Chameleon' among: catalog items.
	second := catalog named: 'Capacitor' among: catalog items.
	disabled := catalog named: 'The Sheriff' among: catalog items.
	boss := CGLootPool new.
	boss add: first.
	boss add: second.
	chest := CGLootPool new.
	chest add: first weight: 1.
	chest
		add: second
		requiringBlueprint: true
		weight: 19.
	chest add: disabled weight: 0.
	self
		assert: (boss selectMemberFrom: boss members using: #(0.3) readStream)
		identicalTo: first.
	self
		assert: (chest selectMemberFrom: chest members using: #(0.3) readStream)
		identicalTo: second.
	self
		assert: (chest
				selectMemberFrom: (chest membersAvailableWithBlueprints: #())
				using: #(0.999) readStream)
		identicalTo: first.
	self assert: (chest copy weightOf: second) equals: 19.
	self should: [ chest add: first weight: -1 ] raise: Error.
	random := Random seed: 4591.
	hits := (1 to: 2000)
			count: [ :unused | (chest selectMemberFrom: chest members using: random) == first ].
	self assert: (hits between: 65 and: 140)
]

{ #category : 'tests' }
CGTGLevelRollTest >> testRangesOverlapAtTierBoundaries [
	| catalog attribute rule top adjacent |
	catalog := ThatGameCatalog buildCatalog.
	attribute := catalog named: 'Weapon Damage' among: catalog attributes.
	rule := CGAttributeRollRule
			attribute: attribute
			minimum: 20
			maximum: 100.
	self assert: (rule generationBoundsAt: 0) first equals: 20.
	self assert: (rule generationBoundsAt: 0) second closeTo: 52.
	top := rule generationBoundsAt: 1.
	self assert: top first closeTo: 68.
	self assert: top second equals: 100.
	CGItemTier progressionCutoffs
		do: [ :cutoff |
			adjacent := {rule generationBoundsAt: cutoff - 0.01.
					rule generationBoundsAt: cutoff}.
			self assert: adjacent first first < adjacent second first.
			self assert: adjacent first second > adjacent second first.
			self assert: adjacent first second < adjacent second second ]
]

{ #category : 'tests' }
CGTGLevelRollTest >> testWeaponProgressionPoolContainsWeaponsForTheRegularLoadout [
	| catalog pool |
	catalog := ThatGameCatalog buildCatalog.
	pool := catalog progressionWeaponPool.
	self
		assert: (pool members
				allSatisfy: [ :item | item isWeapon and: [ (item isKindOf: CGSignatureWeapon) not ] ]).
	self assert: (pool members anySatisfy: [ :item | item type label = 'Pistol' ]).
	self
		assert: (pool members anySatisfy: [ :item | item type label = 'Assault Rifle' ])
]
