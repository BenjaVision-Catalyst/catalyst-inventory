"
The fixed, major, and minor attribute layout of an item definition.
"
Class {
	#name : 'CGAttributeLayout',
	#superclass : 'CFObject',
	#instVars : [
		'fixedValues',
		'majorSlots',
		'minorSlots'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGAttributeLayout class >> fixed: someValues major: someMajorSlots minor: someMinorSlots [
	^ self new
		initializeFixed: someValues
		major: someMajorSlots
		minor: someMinorSlots
]

{ #category : 'testing' }
CGAttributeLayout >> canSatisfyRequest: aRequest [
	(aRequest isKindOf: CGAttributeRollRequest)
		ifFalse: [ self error: 'Expected an attribute roll request' ].
	^ (self includesSlot: aRequest slot)
		and: [ aRequest slot canRollFor: aRequest ]
]

{ #category : 'testing' }
CGAttributeLayout >> canSatisfyRequests: someRequests [
	^ someRequests allSatisfy: [ :request | self canSatisfyRequest: request ]
]

{ #category : 'testing' }
CGAttributeLayout >> canSatisfyRequests: someRequests atNormalizedLevel: aLevel [
	| slots |
	slots := IdentitySet new.
	^ someRequests
		allSatisfy: [ :request |
			(request isKindOf: CGAttributeRollRequest)
				and: [ (self includesSlot: request slot)
						and: [ (slots includes: request slot) not
								and: [ slots add: request slot.
									request slot canRollFor: request atNormalizedLevel: aLevel ] ] ] ]
]

{ #category : 'publishing' }
CGAttributeLayout >> catalogDependencies [
	^ self fixedValues , self majorSlots , self minorSlots
]

{ #category : 'accessing' }
CGAttributeLayout >> fixedValues [
	^ fixedValues copy
]

{ #category : 'descriptions' }
CGAttributeLayout >> fixedValuesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #fixedValues;
		label: 'Fixed values';
		classes: {CGAttributeValue};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'testing' }
CGAttributeLayout >> includesSlot: aSlot [
	^ (majorSlots anySatisfy: [ :each | each == aSlot ])
		or: [ minorSlots anySatisfy: [ :each | each == aSlot ] ]
]

{ #category : 'rolling' }
CGAttributeLayout >> indexRequests: someRequests [
	| requests |
	requests := IdentityDictionary new.
	someRequests do: [ :request | self recordRequest: request in: requests ].
	^ requests
]

{ #category : 'initialization' }
CGAttributeLayout >> initialize [
	super initialize.
	fixedValues := #().
	majorSlots := #().
	minorSlots := #()
]

{ #category : 'initialization' }
CGAttributeLayout >> initializeFixed: someValues major: someMajorSlots minor: someMinorSlots [
	| allSlots |
	(someValues allSatisfy: [ :value | value isKindOf: CGAttributeValue ])
		ifFalse: [ self error: 'Expected fixed attribute values' ].
	allSlots := someMajorSlots asArray , someMinorSlots asArray.
	(allSlots allSatisfy: [ :slot | slot isKindOf: CGAttributeSlot ])
		ifFalse: [ self error: 'Expected major and minor attribute slots' ].
	(IdentitySet withAll: allSlots) size = allSlots size
		ifFalse: [ self error: 'Each attribute slot may appear only once in a layout' ].
	fixedValues := someValues asArray copy.
	majorSlots := someMajorSlots asArray copy.
	minorSlots := someMinorSlots asArray copy.
	^ self
]

{ #category : 'accessing' }
CGAttributeLayout >> majorSlots [
	^ majorSlots copy
]

{ #category : 'descriptions' }
CGAttributeLayout >> majorSlotsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #majorSlots;
		label: 'Major slots';
		classes: {CGAttributeSlot};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGAttributeLayout >> minorSlots [
	^ minorSlots copy
]

{ #category : 'descriptions' }
CGAttributeLayout >> minorSlotsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #minorSlots;
		label: 'Minor slots';
		classes: {CGAttributeSlot};
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'rolling' }
CGAttributeLayout >> recordRequest: aRequest in: requests [
	| slot |
	(aRequest isKindOf: CGAttributeRollRequest)
		ifFalse: [ self error: 'Expected an attribute roll request' ].
	slot := aRequest slot.
	(self includesSlot: slot)
		ifFalse: [ self error: 'The request refers to a slot outside this item layout' ].
	(requests includesKey: slot)
		ifTrue: [ self error: 'There can be only one request per attribute slot' ].
	requests at: slot put: aRequest
]
