Class {
	#name : 'CIGearAttributeSlot',
	#superclass : 'Object',
	#instVars : [
		'id',
		'role',
		'choices',
		'fixedValue',
		'minimum',
		'maximum'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIGearAttributeSlot class >> id: identifier role: slotRole choices: definitions fixed: amount minimum: minimumValue maximum: maximumValue [
	^ self new
		initializeId: identifier
		role: slotRole
		choices: definitions
		fixed: amount
		minimum: minimumValue
		maximum: maximumValue
]

{ #category : 'accessing' }
CIGearAttributeSlot >> eligibleAttributeIds [
	^ choices keys sorted
]

{ #category : 'accessing' }
CIGearAttributeSlot >> eligibleAttributes [
	^ self eligibleAttributeIds collect: [ :identifier | choices at: identifier ]
]

{ #category : 'descriptions' }
CIGearAttributeSlot >> eligibleAttributesDescription [
	<magritteDescription>
	^ (MAToManyRelationDescription new
		accessor: #eligibleAttributes;
		label: 'Eligible attributes';
		classes: {CIAttributeDefinition};
		beOrdered;
		reference: (MAStringDescription new
				accessor: #label;
				yourself) asContainer;
		yourself)
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIGearAttributeSlot >> fixedValue [
	^ fixedValue
]

{ #category : 'descriptions' }
CIGearAttributeSlot >> fixedValueDescription [
	<magritteDescription>
	^ (MANumberDescription new
		accessor: #fixedValue;
		label: 'Fixed value';
		yourself)
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIGearAttributeSlot >> id [
	^ id copy
]

{ #category : 'descriptions' }
CIGearAttributeSlot >> idDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #id;
		label: 'Slot ID';
		yourself)
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIGearAttributeSlot >> initializeId: identifier role: slotRole choices: definitions fixed: amount minimum: minimumValue maximum: maximumValue [
	id := identifier copy.
	role := slotRole.
	choices := Dictionary new.
	definitions do: [ :each | choices at: each id put: each ].
	choices ifEmpty: [ self error: 'Gear slot has no eligible attributes' ].
	(amount notNil and: [ choices size ~= 1 ])
		ifTrue: [ self error: 'Fixed slot must identify one attribute' ].
	fixedValue := amount.
	minimum := minimumValue.
	maximum := maximumValue.
	^ self
]

{ #category : 'accessing' }
CIGearAttributeSlot >> maximum [
	^ maximum
]

{ #category : 'descriptions' }
CIGearAttributeSlot >> maximumDescription [
	<magritteDescription>
	^ (MANumberDescription new
		accessor: #maximum;
		label: 'Slot maximum';
		yourself)
		priority: 60;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIGearAttributeSlot >> maximumFor: definition [
	| documented |
	fixedValue ifNotNil: [ ^ fixedValue ].
	maximum ifNotNil: [ ^ maximum ].
	documented := definition valueFor: #standardMaximum.
	^ documented ifNotNil: #magnitude
]

{ #category : 'accessing' }
CIGearAttributeSlot >> minimum [
	^ minimum
]

{ #category : 'descriptions' }
CIGearAttributeSlot >> minimumDescription [
	<magritteDescription>
	^ (MANumberDescription new
		accessor: #minimum;
		label: 'Slot minimum';
		yourself)
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'generating' }
CIGearAttributeSlot >> resolve: supplied [
	| roll definition limit |
	roll := supplied.
	roll
		ifNil: [ fixedValue
				ifNil: [ self error: 'Missing generation rule or supplied roll for: ' , id ].
			roll := fixedValue ].
	(roll isNumber and: [ choices size = 1 ])
		ifTrue: [ roll := CIGearAttributeRoll attribute: choices keys anyOne value: roll ].
	(roll isKindOf: CIGearAttributeRoll)
		ifFalse: [ self error: 'An attribute ID and value are required for: ' , id ].
	definition := choices
			at: roll attributeIdentifier
			ifAbsent: [ self error: 'Attribute is ineligible for: ' , id ].
	limit := self maximumFor: definition.
	((fixedValue isNil or: [ roll value = fixedValue ])
		and: [ (minimum isNil or: [ roll value >= minimum ])
				and: [ limit isNil or: [ roll value <= limit ] ] ])
		ifFalse: [ self error: 'Value violates the documented constraints for: ' , id ].
	^ roll
]

{ #category : 'accessing' }
CIGearAttributeSlot >> role [
	^ role
]

{ #category : 'descriptions' }
CIGearAttributeSlot >> roleDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: (MAPluggableAccessor
				read: [ :attributeSlot | attributeSlot role asString ]
				write: nil);
		label: 'Role';
		yourself)
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'generating' }
CIGearAttributeSlot >> summaryFor: roll [
	| definition unit category summary |
	definition := choices at: roll attributeIdentifier.
	unit := (definition valueFor: #standardMaximum) unit.
	category := (definition group includesSubstring: 'Offensive')
			ifTrue: [ 'offensive' ]
			ifFalse: [ (definition group includesSubstring: 'Skill')
					ifTrue: [ 'utility' ]
					ifFalse: [ (role = #core and: [ unit = #fraction ])
							ifTrue: [ 'offensive' ]
							ifFalse: [ 'defensive' ] ] ].
	unit = #skillTier ifTrue: [ category := 'utility' ].
	summary := CIInventoryGearAttributeSummary
			identifier: (definition id findTokens: '.') last
			label: definition label
			type: category
			value: roll value
			format: (unit = #fraction
					ifTrue: [ 'signedPercent' ]
					ifFalse: [ 'signedNumber' ])
			hasMaximum: roll value = (self maximumFor: definition).
	summary generationSlotIdentifier: id.
	^ summary
]
