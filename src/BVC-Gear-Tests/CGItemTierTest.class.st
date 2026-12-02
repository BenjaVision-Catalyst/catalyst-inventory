"
Exercises item level and tier through definition, generation, and loot pools.
"
Class {
	#name : 'CGItemTierTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'helpers' }
CGItemTierTest >> gearWithSlot: aSlot [
	^ CGGear new
		type: CGGearType new;
		attributeLayout: (CGAttributeLayout
				fixed: #()
				major: #()
				minor: {aSlot});
		yourself
]

{ #category : 'tests' }
CGItemTierTest >> testCatalogExposesEightNamedTiersInOrder [
	| tiers |
	tiers := CGCatalog new itemTiers.
	self assert: (tiers collect: #number) equals: #(1 2 3 4 5 6 7 8).
	self
		assert: (tiers collect: #label)
		equals: #('Standard' 'Specialized' 'Superior' 'High-End' 'Gear Set' 'Exotic' 'Prototype' 'Artisan').
	self assert: tiers first identicalTo: CGItemTier standard.
	self assert: tiers last identicalTo: CGItemTier artisan
]

{ #category : 'tests' }
CGItemTierTest >> testInstancesKeepTheirGeneratedLevelTierAndRoll [
	| attribute slot item request early late |
	attribute := CGAttribute new.
	slot := CGAttributeSlot
			rules: {CGAttributeRollRule attribute: attribute maximum: 8}.
	item := self gearWithSlot: slot.
	request := CGAttributeRollRequest
			slot: slot
			minimum: 4
			maximum: 4.
	early := item
			newInstanceAtLevel: 1
			tier: CGItemTier standard
			using: (Random seed: 2)
			requests: {request}.
	late := item
			newInstanceAtLevel: 100
			tier: CGItemTier highEnd
			using: (Random seed: 3)
			requests: {request}.
	self assert: early item identicalTo: late item.
	self assert: early itemLevel equals: 1.
	self assert: early tier identicalTo: CGItemTier standard.
	self assert: late itemLevel equals: 100.
	self assert: late tier identicalTo: CGItemTier highEnd.
	self assert: late minorAttributeRolls first value magnitude equals: 4.
	self
		should: [ item newInstanceAtLevel: 101 tier: CGItemTier highEnd ]
		raise: Error.
	self
		should: [ item newInstanceAtLevel: 0 tier: CGItemTier standard ]
		raise: Error.
	self should: [ item newInstanceAtLevel: 50 tier: 4 ] raise: Error
]

{ #category : 'tests' }
CGItemTierTest >> testPoolSelectsEligibleTiersAndStillHonorsRollRequests [
	| attribute slot alternate ordinary exotic incompatible pool request result |
	attribute := CGAttribute new.
	slot := CGAttributeSlot
			rules: {CGAttributeRollRule attribute: attribute maximum: 6}.
	alternate := CGAttributeSlot
			rules: {CGAttributeRollRule attribute: attribute maximum: 3}.
	ordinary := self gearWithSlot: slot.
	exotic := (self gearWithSlot: slot)
			allowedTiers: {CGItemTier exotic};
			yourself.
	incompatible := (self gearWithSlot: alternate)
			allowedTiers: {CGItemTier exotic};
			yourself.
	pool := CGItemPool new
			add: ordinary;
			add: exotic;
			add: incompatible;
			yourself.
	request := CGAttributeRollRequest
			slot: slot
			minimum: 4
			maximum: 5.
	result := pool
			drawAtLevel: 100
			tier: CGItemTier exotic
			using: (Random seed: 4)
			requests: {request}.
	self assert: result item identicalTo: exotic.
	self assert: result itemLevel equals: 100.
	self assert: result tier identicalTo: CGItemTier exotic.
	self
		assert: (result minorAttributeRolls first value magnitude between: 4 and: 5).
	self
		assert: (pool
				draw: ordinary
				atLevel: 20
				tier: CGItemTier specialized
				using: (Random seed: 2)
				requests: {request}) item
		identicalTo: ordinary.
	self
		should: [ pool
				drawAtLevel: 100
				tier: CGItemTier prototype
				using: (Random seed: 3)
				requests: #() ]
		raise: Error
]

{ #category : 'tests' }
CGItemTierTest >> testTierLimitsFollowSetMembership [
	| brand classified other |
	brand := CGGear new
			type: CGGearType new;
			setMembership: CGBrandSet new;
			yourself.
	classified := CGGear new
			type: CGGearType new;
			setMembership: CGClassifiedSet new;
			yourself.
	other := CGGear new
			type: CGGearType new;
			yourself.
	self assert: brand allowedTiers equals: CGItemTier progressionTiers.
	self assert: classified allowedTiers equals: {CGItemTier gearSet}.
	self should: [ brand allowedTiers: {CGItemTier prototype} ] raise: Error.
	self should: [ classified allowedTiers: {CGItemTier exotic} ] raise: Error.
	self should: [ other allowedTiers: {CGItemTier gearSet} ] raise: Error.
	other
		allowedTiers: {CGItemTier exotic.
				CGItemTier prototype.
				CGItemTier artisan}.
	self assert: (other allowsTier: CGItemTier artisan).
	self should: [ other setMembership: CGBrandSet new ] raise: Error.
	self assert: other setMembership isNil.
	self
		assert: (brand newInstanceAtLevel: 1 tier: CGItemTier standard) tier
		identicalTo: CGItemTier standard.
	self
		assert: (classified newInstanceAtLevel: 100 tier: CGItemTier gearSet) tier
		identicalTo: CGItemTier gearSet.
	self
		should: [ classified newInstanceAtLevel: 50 tier: CGItemTier highEnd ]
		raise: Error
]
