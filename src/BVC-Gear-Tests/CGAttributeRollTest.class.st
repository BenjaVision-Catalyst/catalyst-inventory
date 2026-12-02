"
Checks item generation, slot ceilings, optional bounds, and authored fixed attributes.
"
Class {
	#name : 'CGAttributeRollTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGAttributeRollTest >> gearWithMinorSlot: aSlot [
	| itemType |
	itemType := CGGearType new
			attributeLayout: (CGAttributeLayout
					fixed: #()
					major: #()
					minor: {aSlot});
			yourself.
	^ CGGear new
		type: itemType;
		yourself
]

{ #category : 'fixtures' }
CGAttributeRollTest >> rollFrom: anItem slot: aSlot minimum: aMinimum maximum: aMaximum [
	| request |
	request := CGAttributeRollRequest
			slot: aSlot
			minimum: aMinimum
			maximum: aMaximum.
	^ (anItem newInstanceUsing: (Random seed: 42) requests: {request})
		minorAttributeRolls first
]

{ #category : 'fixtures' }
CGAttributeRollTest >> slotFor: anAttribute maximum: aMaximum [
	^ CGAttributeSlot
		rules: {CGAttributeRollRule attribute: anAttribute maximum: aMaximum}
]

{ #category : 'tests' }
CGAttributeRollTest >> testConcreteItemCanOverrideASlotWithAPreset [
	| attribute ordinary preset item value instance |
	attribute := CGAttribute new
			label: 'Utility';
			yourself.
	ordinary := self slotFor: attribute maximum: 2.
	item := self gearWithMinorSlot: ordinary.
	value := CGAttributeValue attribute: attribute magnitude: 1.
	preset := CGAttributeSlot preset: value.
	item
		attributeLayout: (CGAttributeLayout
				fixed: #()
				major: #()
				minor: {preset}).
	instance := item newInstance.
	self assert: instance minorAttributeRolls first slot identicalTo: preset.
	self assert: instance minorAttributeRolls first value identicalTo: value.
	self
		assert: (self
				rollFrom: item
				slot: preset
				minimum: 0
				maximum: 1) value
		identicalTo: value.
	self
		should: [ self
				rollFrom: item
				slot: preset
				minimum: 0
				maximum: 2 ]
		raise: Error.
	self
		should: [ self
				rollFrom: item
				slot: preset
				minimum: 2
				maximum: 3 ]
		raise: Error.
	self
		should: [ self
				rollFrom: item
				slot: ordinary
				minimum: nil
				maximum: 1 ]
		raise: Error
]

{ #category : 'tests' }
CGAttributeRollTest >> testItemInheritsFixedMajorAndMinorAttributesFromItsType [
	| armour criticalChance fixed major minor type item instance |
	armour := CGAttribute new
			label: 'Armour';
			unit: #points;
			yourself.
	criticalChance := CGAttribute new
			label: 'Critical hit chance';
			unit: #fraction;
			yourself.
	fixed := CGAttributeValue attribute: armour magnitude: 1000.
	major := self slotFor: armour maximum: 200.
	minor := self slotFor: criticalChance maximum: 0.06.
	type := CGGearType new
			attributeLayout: (CGAttributeLayout
					fixed: {fixed}
					major: {major}
					minor: {minor});
			yourself.
	item := CGGear new
			type: type;
			yourself.
	instance := item newInstanceUsing: (Random seed: 11) requests: #().
	self assert: instance fixedAttributes first identicalTo: fixed.
	self assert: instance majorAttributeRolls first slot identicalTo: major.
	self assert: instance minorAttributeRolls first slot identicalTo: minor.
	self
		assert: instance minorAttributeRolls first value attribute
		identicalTo: criticalChance.
	self assert: instance minorAttributeRolls first hardMaximum equals: 0.06.
	self
		assert: (instance minorAttributeRolls first value magnitude between: 0 and: 0.06)
]

{ #category : 'tests' }
CGAttributeRollTest >> testItemPoolDrawsEligibleItemsAndUsesTheSameSamplerForRolls [
	| attribute slot item unavailable pool request first second |
	attribute := CGAttribute new
			label: 'Critical hit chance';
			yourself.
	slot := self slotFor: attribute maximum: 6.
	item := self gearWithMinorSlot: slot.
	unavailable := self gearWithMinorSlot: (self slotFor: attribute maximum: 3).
	pool := CGItemPool new
			add: unavailable;
			add: item;
			yourself.
	request := CGAttributeRollRequest
			slot: slot
			minimum: 4
			maximum: 5.
	first := pool drawWith: (Random seed: 42) requests: {request}.
	second := pool drawWith: (Random seed: 42) requests: {request}.
	self assert: first item identicalTo: item.
	self
		assert: first minorAttributeRolls first value magnitude
		equals: second minorAttributeRolls first value magnitude.
	self
		assert: ((pool
				draw: item
				using: (Random seed: 2)
				requests: {request}) minorAttributeRolls first value magnitude
				between: 4
				and: 5)
]

{ #category : 'tests' }
CGAttributeRollTest >> testRequestedBoundsNarrowRollsAndRespectTheHardMaximum [
	| attribute slot item fraction |
	attribute := CGAttribute new
			label: 'Critical hit chance';
			yourself.
	slot := self slotFor: attribute maximum: 6.
	item := self gearWithMinorSlot: slot.
	self
		assert: ((self
				rollFrom: item
				slot: slot
				minimum: 4
				maximum: nil) value magnitude between: 4 and: 6).
	self
		assert: ((self
				rollFrom: item
				slot: slot
				minimum: nil
				maximum: 2) value magnitude between: 0 and: 2).
	self
		assert: ((self
				rollFrom: item
				slot: slot
				minimum: 4
				maximum: 5) value magnitude between: 4 and: 5).
	fraction := (Random seed: 42) next.
	self
		assert: (self
				rollFrom: item
				slot: slot
				minimum: 4
				maximum: 6) value magnitude
		closeTo: 4 + (2 * fraction).
	self
		assert: (self
				rollFrom: item
				slot: slot
				minimum: 6
				maximum: 6) value magnitude
		equals: 6.
	self
		assert: (self
				rollFrom: item
				slot: slot
				minimum: nil
				maximum: 0) value magnitude
		equals: 0.
	self
		should: [ self
				rollFrom: item
				slot: slot
				minimum: 4
				maximum: 8 ]
		raise: Error.
	self
		should: [ self
				rollFrom: item
				slot: slot
				minimum: nil
				maximum: 8 ]
		raise: Error.
	self
		should: [ self
				rollFrom: item
				slot: slot
				minimum: 7
				maximum: nil ]
		raise: Error.
	self
		should: [ self
				rollFrom: item
				slot: slot
				minimum: 3
				maximum: 2 ]
		raise: Error
]

{ #category : 'tests' }
CGAttributeRollTest >> testSharedAttributePoolUsesTheMaximumForTheSelectedAttribute [
	| criticalChance criticalDamage pool slot item roll request |
	criticalChance := CGAttribute new
			label: 'Critical hit chance';
			yourself.
	criticalDamage := CGAttribute new
			label: 'Critical hit damage';
			yourself.
	pool := CGAttributePool new
			add: criticalChance;
			add: criticalDamage;
			yourself.
	slot := CGAttributeSlot
			pool: pool
			rules: {CGAttributeRollRule attribute: criticalChance maximum: 6.
					CGAttributeRollRule attribute: criticalDamage maximum: 12}.
	item := self gearWithMinorSlot: slot.
	roll := self
			rollFrom: item
			slot: slot
			minimum: 8
			maximum: nil.
	self assert: roll value attribute identicalTo: criticalDamage.
	self assert: roll hardMaximum equals: 12.
	roll := self
			rollFrom: item
			slot: slot
			minimum: 4
			maximum: 8.
	self assert: roll value attribute identicalTo: criticalDamage.
	self assert: (roll value magnitude between: 4 and: 8).
	request := CGAttributeRollRequest
			slot: slot
			attribute: criticalChance
			minimum: nil
			maximum: 3.
	roll := (item newInstanceUsing: (Random seed: 7) requests: {request})
			minorAttributeRolls first.
	self assert: roll value attribute identicalTo: criticalChance.
	self assert: (roll value magnitude between: 0 and: 3).
	request := CGAttributeRollRequest
			slot: slot
			attribute: criticalChance
			minimum: 4
			maximum: 8.
	self
		should: [ item newInstanceUsing: (Random seed: 7) requests: {request} ]
		raise: Error
]

{ #category : 'tests' }
CGAttributeRollTest >> testSlotRejectsAnOutOfBoundsValue [
	| attribute slot value |
	attribute := CGAttribute new
			label: 'Critical hit chance';
			yourself.
	slot := self slotFor: attribute maximum: 6.
	value := CGAttributeValue attribute: attribute magnitude: 7.
	self should: [ CGAttributeRoll slot: slot value: value ] raise: Error
]
