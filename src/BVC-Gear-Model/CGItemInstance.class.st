"
A realized copy that references its authored item definition.
"
Class {
	#name : 'CGItemInstance',
	#superclass : 'CFObject',
	#instVars : [
		'item',
		'majorAttributeRolls',
		'minorAttributeRolls',
		'talents',
		'fittings',
		'fittedTo',
		'itemLevel',
		'tier'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGItemInstance class >> for: anItem [
	^ self new initializeFor: anItem
]

{ #category : 'instance creation' }
CGItemInstance class >> for: anItem atLevel: aLevel tier: aTier using: aRandom requests: someRequests [
	self validateItemLevel: aLevel.
	(anItem allowsTier: aTier)
		ifFalse: [ self error: 'The item definition does not allow that tier' ].
	^ (self
		for: anItem
		using: aRandom
		requests: someRequests) initializeItemLevel: aLevel tier: aTier
]

{ #category : 'instance creation' }
CGItemInstance class >> for: anItem using: aRandom requests: someRequests [
	^ self new
		initializeFor: anItem
		using: aRandom
		requests: someRequests
]

{ #category : 'validation' }
CGItemInstance class >> validateItemLevel: aLevel [
	(aLevel isInteger and: [ aLevel between: 1 and: 100 ])
		ifFalse: [ self error: 'Item level must be an integer between 1 and 100' ]
]

{ #category : 'accessing' }
CGItemInstance >> attributeValues [
	^ self fixedAttributes , (self majorAttributeRolls collect: #value)
		, (self minorAttributeRolls collect: #value)
]

{ #category : 'private - fittings' }
CGItemInstance >> factoryFittingAt: aSocket [
	^ CGFittedMod
		host: self
		socket: aSocket
		modification: aSocket fixedMod
]

{ #category : 'private - fittings' }
CGItemInstance >> factoryFittings [
	^ (self sockets select: #isLocked)
		collect: [ :socket | self factoryFittingAt: socket ]
]

{ #category : 'fittings' }
CGItemInstance >> fit: aModification in: aSocket [
	| current replacement |
	current := self replaceableFittingAt: aSocket.
	(current notNil and: [ current modification == aModification ])
		ifTrue: [ ^ current ].
	replacement := CGFittedMod
			host: self
			socket: aSocket
			modification: aModification.
	self validateReplaceableFitting: replacement.
	current ifNotNil: [ self releaseFitting: current ].
	self installedFittings add: replacement.
	replacement modInstance
		ifNotNil: [ :instance | instance fittedTo: replacement ].
	^ replacement
]

{ #category : 'accessing' }
CGItemInstance >> fittedTo [
	^ fittedTo
]

{ #category : 'private - fittings' }
CGItemInstance >> fittedTo: aFitting [
	fittedTo := aFitting
]

{ #category : 'descriptions' }
CGItemInstance >> fittedToDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #fittedTo;
		label: 'Fitted to';
		classes: {CGFittedMod};
		priority: 80;
		beReadOnly;
		yourself
]

{ #category : 'fittings' }
CGItemInstance >> fittingAt: aSocket [
	self requireSocket: aSocket.
	^ self installedFittings
		detect: [ :each | each socket == aSocket ]
		ifNone: [ nil ]
]

{ #category : 'accessing' }
CGItemInstance >> fittings [
	^ self installedFittings copy
]

{ #category : 'descriptions' }
CGItemInstance >> fittingsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #fittings;
		label: 'Fitted mods';
		classes: {CGFittedMod};
		priority: 70;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> fixedAttributes [
	^ self item attributeLayout fixedValues
]

{ #category : 'descriptions' }
CGItemInstance >> fixedAttributesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #fixedAttributes;
		label: 'Fixed attributes';
		classes: {CGAttributeValue};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CGItemInstance >> initializeFor: anItem [
	^ self
		initializeFor: anItem
		using: Random new
		requests: #()
]

{ #category : 'initialization' }
CGItemInstance >> initializeFor: anItem using: aRandom requests: someRequests [
	| layout requests attributeRequests talentRequests |
	(anItem isKindOf: CGItem)
		ifFalse: [ self error: 'Expected a Gear item definition' ].
	anItem type
		ifNil: [ self error: 'An item definition needs a type before it can be realized' ].
	layout := anItem attributeLayout.
	requests := anItem partitionGenerationRequests: someRequests.
	attributeRequests := layout indexRequests: requests first.
	talentRequests := anItem indexTalentRequests: requests second.
	majorAttributeRolls := layout majorSlots
			collect: [ :slot | slot rollFor: (attributeRequests at: slot ifAbsent: [ nil ]) using: aRandom ].
	minorAttributeRolls := layout minorSlots
			collect: [ :slot | slot rollFor: (attributeRequests at: slot ifAbsent: [ nil ]) using: aRandom ].
	talents := anItem selectTalentsUsing: aRandom indexedRequests: talentRequests.
	item := anItem.
	^ self
]

{ #category : 'initialization' }
CGItemInstance >> initializeItemLevel: aLevel tier: aTier [
	itemLevel := aLevel.
	tier := aTier.
	^ self
]

{ #category : 'private - fittings' }
CGItemInstance >> installedFittings [
	^ fittings ifNil: [ fittings := self factoryFittings asOrderedCollection ]
]

{ #category : 'private - fittings' }
CGItemInstance >> isFittedAtOrUnder: anItem [
	self == anItem ifTrue: [ ^ true ].
	^ self fittedTo
		ifNil: [ false ]
		ifNotNil: [ :fitting | fitting host isFittedAtOrUnder: anItem ]
]

{ #category : 'accessing' }
CGItemInstance >> item [
	^ item
]

{ #category : 'descriptions' }
CGItemInstance >> itemDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #item;
		label: 'Item definition';
		classes: {CGItem};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> itemLevel [
	^ itemLevel
]

{ #category : 'descriptions' }
CGItemInstance >> itemLevelDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #itemLevel;
		label: 'Item level';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> majorAttributeRolls [
	^ majorAttributeRolls ifNil: [ #() ] ifNotNil: [ majorAttributeRolls copy ]
]

{ #category : 'descriptions' }
CGItemInstance >> majorAttributeRollsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #majorAttributeRolls;
		label: 'Major attributes';
		classes: {CGAttributeRoll};
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> minorAttributeRolls [
	^ minorAttributeRolls ifNil: [ #() ] ifNotNil: [ minorAttributeRolls copy ]
]

{ #category : 'descriptions' }
CGItemInstance >> minorAttributeRollsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #minorAttributeRolls;
		label: 'Minor attributes';
		classes: {CGAttributeRoll};
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'private - fittings' }
CGItemInstance >> releaseFitting: aFitting [
	self installedFittings remove: aFitting.
	aFitting modInstance ifNotNil: [ :instance | instance fittedTo: nil ]
]

{ #category : 'fittings' }
CGItemInstance >> removeFittingAt: aSocket [
	| current |
	current := self replaceableFittingAt: aSocket.
	current ifNil: [ ^ nil ].
	self releaseFitting: current.
	^ current modification
]

{ #category : 'private - fittings' }
CGItemInstance >> replaceableFittingAt: aSocket [
	| current |
	current := self fittingAt: aSocket.
	aSocket isLocked ifTrue: [ self error: 'A factory fitting is locked' ].
	^ current
]

{ #category : 'fittings' }
CGItemInstance >> requireSocket: aSocket [
	(self sockets anySatisfy: [ :each | each == aSocket ])
		ifFalse: [ self error: 'The socket does not belong to this item' ]
]

{ #category : 'accessing' }
CGItemInstance >> setMembership [
	^ self item setMembership
]

{ #category : 'descriptions' }
CGItemInstance >> setMembershipDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #setMembership;
		label: 'Set membership';
		classes: {CGBrandSet.
				CGClassifiedSet};
		priority: 90;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> sockets [
	^ self item sockets
]

{ #category : 'descriptions' }
CGItemInstance >> socketsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #sockets;
		label: 'Sockets';
		classes: {CGItemSocket};
		priority: 60;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> talents [
	^ talents ifNil: [ #() ] ifNotNil: [ talents copy ]
]

{ #category : 'descriptions' }
CGItemInstance >> talentsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #talents;
		label: 'Talents';
		classes: {CGTalent};
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> tier [
	^ tier
]

{ #category : 'descriptions' }
CGItemInstance >> tierDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #tier;
		label: 'Item tier';
		classes: {CGItemTier};
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> type [
	^ self item type
]

{ #category : 'private - fittings' }
CGItemInstance >> validateReplaceableFitting: aFitting [
	| modInstance |
	modInstance := aFitting modInstance.
	aFitting modDefinition reusable
		ifTrue: [ modInstance
				ifNotNil: [ self error: 'Fit a reusable modification by its definition' ].
			^ self ].
	modInstance
		ifNil: [ self error: 'Fit the actual carried modification instance' ].
	modInstance fittedTo
		ifNotNil: [ self error: 'This modification instance is already fitted' ].
	(self isFittedAtOrUnder: modInstance)
		ifTrue: [ self error: 'A modification cannot contain itself' ]
]
