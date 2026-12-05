"
An authored major or minor slot with allowed attributes and their hard maxima.
"
Class {
	#name : 'CGAttributeSlot',
	#superclass : 'CFObject',
	#instVars : [
		'attributePool',
		'rules',
		'presetValue'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGAttributeSlot class >> attribute: anAttribute maximum: aMaximum [
	^ self rules: {CGAttributeRollRule attribute: anAttribute maximum: aMaximum}
]

{ #category : 'instance creation' }
CGAttributeSlot class >> attribute: anAttribute minimum: aMinimum maximum: aMaximum [
	^ self
		rules: {CGAttributeRollRule
					attribute: anAttribute
					minimum: aMinimum
					maximum: aMaximum}
]

{ #category : 'instance creation' }
CGAttributeSlot class >> pool: anAttributePool maximums: attributeMaximums [
	"Each association holds a catalog attribute and its hard maximum in this slot."

	^ self
		pool: anAttributePool
		minimum: nil
		maximums: attributeMaximums
]

{ #category : 'instance creation' }
CGAttributeSlot class >> pool: anAttributePool minimum: aMinimum maximums: attributeMaximums [
	^ self
		pool: anAttributePool
		rules: (attributeMaximums
				collect: [ :entry | 
					CGAttributeRollRule
						attribute: entry key
						minimum: aMinimum
						maximum: entry value ])
]

{ #category : 'instance creation' }
CGAttributeSlot class >> pool: anAttributePool rules: someRules [
	^ self new initializePool: anAttributePool rules: someRules
]

{ #category : 'instance creation' }
CGAttributeSlot class >> preset: anAttributeValue [
	^ self new initializePreset: anAttributeValue
]

{ #category : 'instance creation' }
CGAttributeSlot class >> rules: someRules [
	^ self pool: nil rules: someRules
]

{ #category : 'accessing' }
CGAttributeSlot >> attributePool [
	^ attributePool
]

{ #category : 'descriptions' }
CGAttributeSlot >> attributePoolDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #attributePool;
		label: 'Attribute pool';
		classes: {CGAttributePool};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'testing' }
CGAttributeSlot >> canRollFor: aRequest [
	(self rulesFor: aRequest) isEmpty ifTrue: [ ^ false ].
	^ presetValue isNil
		or: [ aRequest isNil or: [ aRequest acceptsValue: presetValue ] ]
]

{ #category : 'testing' }
CGAttributeSlot >> canRollFor: aRequest atNormalizedLevel: aLevel [
	presetValue ifNotNil: [ ^ self canRollFor: aRequest ].
	^ (self rulesFor: aRequest atNormalizedLevel: aLevel) notEmpty
]

{ #category : 'publishing' }
CGAttributeSlot >> catalogDependencies [
	^ {attributePool.
		presetValue} , self rules
]

{ #category : 'accessing' }
CGAttributeSlot >> eligibleRules [
	^ attributePool
		ifNil: [ rules copy ]
		ifNotNil: [ rules select: [ :rule | attributePool includes: rule attribute ] ]
]

{ #category : 'accessing' }
CGAttributeSlot >> hardMaximumFor: anAttribute [
	^ (self eligibleRules
		detect: [ :rule | rule attribute == anAttribute ]
		ifNone: [ self error: 'The attribute is unavailable in this slot' ]) maximum
]

{ #category : 'initialization' }
CGAttributeSlot >> initializePool: aPool rules: someRules [
	| distinctAttributes |
	(aPool isNil or: [ aPool isKindOf: CGAttributePool ])
		ifFalse: [ self error: 'Expected an attribute pool' ].
	(someRules isEmpty
		or: [ (someRules allSatisfy: [ :rule | rule isKindOf: CGAttributeRollRule ]) not ])
		ifTrue: [ self error: 'An attribute slot needs one or more maximum rules' ].
	distinctAttributes := IdentitySet withAll: (someRules collect: #attribute).
	distinctAttributes size = someRules size
		ifFalse: [ self error: 'An attribute can have only one maximum per slot' ].
	attributePool := aPool.
	rules := someRules asArray copy.
	^ self
]

{ #category : 'initialization' }
CGAttributeSlot >> initializePreset: anAttributeValue [
	(anAttributeValue isKindOf: CGAttributeValue)
		ifFalse: [ self error: 'Expected an attribute value' ].
	self
		initializePool: nil
		rules: {CGAttributeRollRule
					attribute: anAttributeValue attribute
					maximum: anAttributeValue magnitude}.
	presetValue := anAttributeValue.
	^ self
]

{ #category : 'rolling' }
CGAttributeSlot >> presetRollFor: aRequest [
	(self canRollFor: aRequest)
		ifFalse: [ self error: 'The preset value does not satisfy the requested roll' ].
	^ CGAttributeRoll slot: self value: presetValue
]

{ #category : 'accessing' }
CGAttributeSlot >> presetValue [
	^ presetValue
]

{ #category : 'descriptions' }
CGAttributeSlot >> presetValueDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #presetValue;
		label: 'Preset value';
		classes: {CGAttributeValue};
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'rolling' }
CGAttributeSlot >> rollFor: aRequest atNormalizedLevel: aLevel using: aRandom [
	| candidates selected roll |
	(aRequest notNil and: [ aRequest slot ~~ self ])
		ifTrue: [ self error: 'The roll request belongs to a different slot' ].
	presetValue ifNotNil: [ ^ self presetRollFor: aRequest ].
	candidates := self rulesFor: aRequest atNormalizedLevel: aLevel.
	candidates
		ifEmpty: [ self
				error: 'No attribute in the slot satisfies the requested roll at this level' ].
	selected := candidates
			at: (candidates size = 1
					ifTrue: [ 1 ]
					ifFalse: [ CGPool randomIndexFor: candidates size using: aRandom ]).
	roll := CGAttributeRoll
			slot: self
			value: (selected
					rollIn: (selected boundsFor: aRequest atNormalizedLevel: aLevel)
					using: aRandom).
	aLevel
		ifNotNil: [ roll generationBounds: (selected generationBoundsAt: aLevel) ].
	^ roll
]

{ #category : 'rolling' }
CGAttributeSlot >> rollFor: aRequest using: aRandom [
	^ self
		rollFor: aRequest
		atNormalizedLevel: nil
		using: aRandom
]

{ #category : 'accessing' }
CGAttributeSlot >> rules [
	^ rules copy
]

{ #category : 'descriptions' }
CGAttributeSlot >> rulesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #rules;
		label: 'Attribute maxima';
		classes: {CGAttributeRollRule};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'rolling' }
CGAttributeSlot >> rulesFor: aRequest [
	| matching |
	matching := self eligibleRules
			select: [ :rule | aRequest isNil or: [ aRequest acceptsAttribute: rule attribute ] ].
	^ matching select: [ :rule | (rule boundsFor: aRequest) notNil ]
]

{ #category : 'rolling' }
CGAttributeSlot >> rulesFor: aRequest atNormalizedLevel: aLevel [
	aLevel ifNil: [ ^ self rulesFor: aRequest ].
	^ self eligibleRules
		select: [ :rule |
			(aRequest isNil or: [ aRequest acceptsAttribute: rule attribute ])
				and: [ (rule boundsFor: aRequest atNormalizedLevel: aLevel) notNil ] ]
]
