Class {
	#name : 'CIWeaponFactoryAttachment',
	#superclass : 'CFObject',
	#instVars : [
		'socket',
		'effects',
		'evidence'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIWeaponFactoryAttachment class >> socket: aSocket effects: modifiers evidence: source [
	^ self new
		initializeSocket: aSocket
		effects: modifiers
		evidence: source
]

{ #category : 'accessing' }
CIWeaponFactoryAttachment >> displayName [
	^ socket mountKindName
]

{ #category : 'accessing' }
CIWeaponFactoryAttachment >> effects [
	^ effects copy
]

{ #category : 'descriptions' }
CIWeaponFactoryAttachment >> effectsDescription [
	<magritteDescription>
	^ (MAToManyRelationDescription new
		accessor: #effects;
		label: 'Effects';
		classes: {CIWeaponAttachmentEffect};
		beOrdered;
		yourself)
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponFactoryAttachment >> evidence [
	^ evidence copy
]

{ #category : 'descriptions' }
CIWeaponFactoryAttachment >> evidenceDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #evidence;
		label: 'Source';
		yourself)
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIWeaponFactoryAttachment >> initializeSocket: aSocket effects: modifiers evidence: source [
	((aSocket isKindOf: CIWeaponSocket) and: [ aSocket fixedModIdentifier notNil ])
		ifFalse: [ self error: 'A factory attachment requires a locked weapon socket' ].
	socket := aSocket.
	effects := modifiers asArray copy.
	evidence := source copy.
	^ self
]

{ #category : 'generation' }
CIWeaponFactoryAttachment >> installOn: item [
	item
		replaceModSocket: (CIInventoryModSlotSummary slot: socket id factoryMod: socket fixedModIdentifier)
]

{ #category : 'registration' }
CIWeaponFactoryAttachment >> registerIn: modCatalogue forWeapon: identifier [
	"Project the typed mount into the existing equipment adapter."

	modCatalogue
		register: (CIModDefinition
				id: socket fixedModIdentifier
				name: self displayName capitalized
				kind: #factoryAttachment
				interfaces: #()
				models: {identifier}
				effects: (effects
						collect: [ :effect | 
							{effect stat.
								effect unit.
								effect magnitude} ])
				maximum: nil
				tierCaps: Dictionary new
				evidence: evidence
				acquisition: nil).
	modCatalogue registerSocket: socket forItem: identifier
]

{ #category : 'accessing' }
CIWeaponFactoryAttachment >> socket [
	^ socket
]

{ #category : 'descriptions' }
CIWeaponFactoryAttachment >> socketDescription [
	<magritteDescription>
	^ (MAToOneRelationDescription new
		accessor: #socket;
		label: 'Locked socket';
		classes: {CIWeaponSocket};
		reference: (MAStringDescription new
				accessor: #mountKindName;
				yourself) asContainer;
		yourself)
		priority: 10;
		beReadOnly;
		yourself
]
