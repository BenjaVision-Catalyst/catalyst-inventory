Class {
	#name : 'CIGearGenerationLayout',
	#superclass : 'Object',
	#instVars : [
		'slots',
		'evidence',
		'modSockets'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIGearGenerationLayout class >> slots: statSlots evidence: reference [
	^ self new initializeSlots: statSlots evidence: reference
]

{ #category : 'instance creation' }
CIGearGenerationLayout class >> slots: statSlots modSockets: socketDefinitions evidence: reference [
	^ (self slots: statSlots evidence: reference)
		initializeModSockets: socketDefinitions
]

{ #category : 'generating' }
CIGearGenerationLayout >> attributesFor: supplied [
	| completed |
	completed := self completeValues: supplied.
	^ slots collect: [ :slot | slot summaryFor: (completed at: slot id) ]
]

{ #category : 'generating' }
CIGearGenerationLayout >> completeValues: supplied [
	| result allowed |
	(supplied isKindOf: Dictionary)
		ifFalse: [ self error: 'Inventory item values must be a dictionary' ].
	allowed := slots collect: #id.
	(supplied keys allSatisfy: [ :key | allowed includes: key ])
		ifFalse: [ self error: 'Unexpected generation slot' ].
	result := Dictionary new.
	slots
		do: [ :slot | result at: slot id put: (slot resolve: (supplied at: slot id ifAbsent: [ nil ])) ].
	^ result
]

{ #category : 'accessing' }
CIGearGenerationLayout >> evidence [
	^ evidence copy
]

{ #category : 'descriptions' }
CIGearGenerationLayout >> evidenceDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #evidence;
		label: 'Source';
		yourself)
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'testing' }
CIGearGenerationLayout >> hasModSocketLayout [
	"An explicit empty socket layout is a documented layout."

	^ modSockets notNil
]

{ #category : 'initialization' }
CIGearGenerationLayout >> initializeModSockets: socketDefinitions [
	(socketDefinitions
		allSatisfy: [ :socket | (socket isKindOf: CIItemSocket) and: [ socket interface = #gearMod ] ])
		ifFalse: [ self error: 'Expected gear mod sockets' ].
	(socketDefinitions collect: #id) asSet size = socketDefinitions size
		ifFalse: [ self error: 'Duplicate gear mod socket' ].
	modSockets := socketDefinitions asArray copy.
	^ self
]

{ #category : 'initialization' }
CIGearGenerationLayout >> initializeSlots: statSlots evidence: reference [
	(statSlots notEmpty and: [ statSlots first role = #core ])
		ifFalse: [ self error: 'Gear layout requires a core slot' ].
	(statSlots collect: #id) asSet size = statSlots size
		ifFalse: [ self error: 'Duplicate generation slot' ].
	slots := statSlots asArray copy.
	evidence := reference copy.
	^ self
]

{ #category : 'accessing' }
CIGearGenerationLayout >> modSockets [
	^ modSockets ifNil: [ #() ] ifNotNil: #copy
]

{ #category : 'descriptions' }
CIGearGenerationLayout >> modSocketsDescription [
	<magritteDescription>
	^ (MAToManyRelationDescription new
		accessor: #modSockets;
		label: 'Gear mod sockets';
		classes: {CIItemSocket};
		beOrdered;
		reference: (MAStringDescription new
				accessor: #id;
				yourself) asContainer;
		yourself)
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIGearGenerationLayout >> slots [
	^ slots copy
]

{ #category : 'descriptions' }
CIGearGenerationLayout >> slotsDescription [
	<magritteDescription>
	^ (MAToManyRelationDescription new
		accessor: #slots;
		label: 'Attribute slots';
		classes: {CIGearAttributeSlot};
		beOrdered;
		reference: (MAStringDescription new
				accessor: #id;
				yourself) asContainer;
		yourself)
		priority: 10;
		beReadOnly;
		yourself
]
