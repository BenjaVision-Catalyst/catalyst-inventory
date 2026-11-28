Class {
	#name : 'CIWeaponDefinitionRevision',
	#superclass : 'Object',
	#instVars : [
		'definitionIdentifier',
		'revision',
		'state',
		'displayName',
		'manufacturer',
		'ammunitionName',
		'weaponDamage',
		'roundsPerMinute',
		'magazineCapacity',
		'optimalRangeMetres',
		'reloadSeconds',
		'accuracy',
		'stability',
		'falloffPoints',
		'sockets',
		'talentDefinitions',
		'presentation',
		'provenance',
		'talentChoices',
		'socketChoices'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIWeaponDefinitionRevision class >> id: identifier revision: number [
	^ self new initializeId: identifier revision: number
]

{ #category : 'editing' }
CIWeaponDefinitionRevision class >> readDraftFrom: aFile [
	| draft |
	draft := STON fromString: aFile asFileReference contents.
	((draft isKindOf: self) and: [ draft isDraft ])
		ifFalse: [ self error: 'The file does not contain a weapon draft' ].
	^ draft
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> accuracy [
	^ accuracy
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> accuracy: value [
	self requireDraft.
	accuracy := value
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> accuracyDescription [
	<magritteDescription>
	^ self
		draftField: (MANumberDescription new
				accessor: #accuracy;
				label: 'Accuracy (0–100)';
				priority: 100;
				beRequired;
				min: 0;
				max: 100;
				yourself)
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> ammunitionName [
	^ ammunitionName copy
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> ammunitionName: value [
	self requireDraft.
	ammunitionName := value copy
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> ammunitionNameDescription [
	<magritteDescription>
	^ self
		draftField: (MAStringDescription new
				accessor: #ammunitionName;
				label: 'Ammunition name';
				priority: 70;
				beRequired;
				yourself)
]

{ #category : 'publishing' }
CIWeaponDefinitionRevision >> asBaseline [
	^ self snapshotAs: #baseline
]

{ #category : 'gt' }
CIWeaponDefinitionRevision >> asGtMagritteViewModel [
	| model |
	model := CIInventoryMagritte
			for: self
			otherwise: [ super asGtMagritteViewModel ].
	self isDraft
		ifTrue: [ model addAction: (Smalltalk at: #GtMagritteBuilderUtility) newSaveButton ].
	^ model
]

{ #category : 'publishing' }
CIWeaponDefinitionRevision >> asRelease [
	^ self snapshotAs: #released
]

{ #category : 'integration' }
CIWeaponDefinitionRevision >> asWeaponType [
	| type |
	type := CIWeaponType
			id: self definitionIdentifier
			name: self displayName
			slot: self slotIdentifier
			core: {{'Damage per hit'.
						weaponDamage}.
					{'Fire rate'.
						roundsPerMinute asString , ' RPM'}.
					{'Magazine'.
						magazineCapacity asString , ' rounds'}.
					{'Optimal range'.
						optimalRangeMetres}.
					{'Reload time'.
						reloadSeconds asString , ' s'}}
			handling: {{'Accuracy'.
						accuracy}.
					{'Stability'.
						stability}}
			sockets: (self sockets collect: #id).
	type
		inspectorIdentity: {'inspectorManufacturer' -> self manufacturer.
				'inspectorCategory' -> 'Carbine'.
				'inspectorConsumable' -> self ammunitionName.
				'inspectorConsumableIcon' -> 'cartridge'} asDictionary.
	self falloffPoints
		ifNotEmpty: [ :points | 
			type
				damageFalloff: (points
						collect: [ :point | 
							{point distanceMetres.
								(point damageFraction * 100) rounded} ]) ].
	^ type
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> definitionIdentifier [
	^ definitionIdentifier copy
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> definitionIdentifierDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #definitionIdentifier;
		label: 'Definition ID';
		beReadOnly;
		yourself)
		priority: 10;
		yourself
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> descriptionContainerCompactIdentity: container [
	<magritteContainer>
	(container respondsTo: #compactIdentityReference:)
		ifTrue: [ container compactIdentityReference: self displayNameDescription asContainer ].
	^ container
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> descriptionContainerDetailPresentation: container [
	<magritteContainer>
	(container respondsTo: #blocPresentationStencil:)
		ifTrue: [ Smalltalk
				at: #CFMaDetailPresentation
				ifPresent: [ :presentation | container blocPresentationStencil: [ :memento | presentation new ] ] ].
	^ container
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> descriptionContainerDraftChoices: container [
	<magritteContainer>
	self isDraft
		ifTrue: [ container
				add: (self socketPickerDescription
						priority: 195;
						yourself).
			container
				add: (self talentPickerDescription
						priority: 205;
						yourself) ].
	^ container
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> displayName [
	^ displayName copy
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> displayName: value [
	self requireDraft.
	displayName := value copy
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> displayNameDescription [
	<magritteDescription>
	^ self
		draftField: (MAStringDescription new
				accessor: #displayName;
				label: 'Name';
				priority: 50;
				beRequired;
				yourself)
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> draftField: description [
	self isDraft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'editing' }
CIWeaponDefinitionRevision >> draftForNextRevision [
	^ self copy initializeNextDraft
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> falloffDescription [
	<magritteDescription>
	^ (MAToManyRelationDescription new
		accessor: #falloffPoints;
		label: 'Damage falloff';
		classes: {CIWeaponFalloffPoint};
		beOrdered;
		beReadOnly;
		yourself)
		priority: 170;
		yourself
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> falloffPoints [
	falloffPoints ifNil: [ ^ #() ].
	(falloffPoints anySatisfy: #isArray)
		ifTrue: [ falloffPoints := falloffPoints
					collect: [ :point | 
						CIWeaponFalloffPoint
							distanceMetres: point first
							damageFraction: point second / 100.0 ] ].
	^ falloffPoints copy
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> falloffPoints: points [
	self requireDraft.
	(points allSatisfy: [ :point | point isKindOf: CIWeaponFalloffPoint ])
		ifFalse: [ self error: 'A weapon revision requires damage falloff point objects' ].
	falloffPoints := points asArray copy
]

{ #category : 'private' }
CIWeaponDefinitionRevision >> freezeAs: aState talents: talents [
	self requireDraft.
	presentation := presentation immutableCopy.
	talentDefinitions := talents collect: #copy.
	talentChoices := nil.
	socketChoices := nil.
	state := aState.
	^ self
]

{ #category : 'serialization' }
CIWeaponDefinitionRevision >> fromSton: reader [
	"Read the first Pathfinder snapshot format as well as object definitions."

	| oldTalentIds |
	reader
		parseMapDo: [ :key :value | 
			key asString
				caseOf: {[ 'talentIdentifiers' ] -> [ oldTalentIds := value ].
						[ 'socketIdentifiers' ] -> [ sockets := value ]}
				otherwise: [ self instVarNamed: key asString put: value ] ].
	(oldTalentIds notNil
		and: [ self isDraft and: [ oldTalentIds ~= (self talents collect: #id) ] ])
		ifTrue: [ self error: 'Open a new Pathfinder draft to resolve the old talent IDs' ]
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> generationFields [
	^ self asWeaponType inventoryItemDescription children
		collect: [ :field | CIWeaponGenerationField fromDescription: field ]
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> generationFieldsDescription [
	<magritteDescription>
	^ (MAToManyRelationDescription new
		accessor: #generationFields;
		label: 'Generation fields';
		classes: {CIWeaponGenerationField};
		beOrdered;
		beReadOnly;
		yourself)
		priority: 180;
		yourself
]

{ #category : 'gt' }
CIWeaponDefinitionRevision >> gtOpenDraftFor: anAction [
	<gtAction>
	self isDraft ifTrue: [ ^ anAction noAction ].
	^ anAction button
		label: 'Open next revision draft';
		action: [ :button | button phlow spawnObject: self draftForNextRevision ]
]

{ #category : 'gt' }
CIWeaponDefinitionRevision >> hasMagritteDescription [
	^ true
]

{ #category : 'initialization' }
CIWeaponDefinitionRevision >> initializeId: identifier revision: number [
	(identifier isString
		and: [ identifier notEmpty and: [ number isInteger and: [ number > 0 ] ] ])
		ifFalse: [ self error: 'Invalid weapon revision identity' ].
	definitionIdentifier := identifier copy.
	revision := number.
	state := #draft.
	presentation := CIWeaponPresentation new.
	^ self
]

{ #category : 'private' }
CIWeaponDefinitionRevision >> initializeNextDraft [
	self isDraft ifTrue: [ self error: 'This weapon revision is already a draft' ].
	revision := revision + 1.
	state := #draft.
	talentDefinitions := self talents collect: #copy.
	talentChoices := talentDefinitions copy.
	socketChoices := self sockets.
	presentation := presentation editableCopy.
	^ self
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> isDraft [
	^ state = #draft
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> magazineCapacity [
	^ magazineCapacity
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> magazineCapacity: value [
	self requireDraft.
	magazineCapacity := value
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> magazineCapacityDescription [
	<magritteDescription>
	^ self
		draftField: (MANumberDescription new
				accessor: #magazineCapacity;
				label: 'Magazine capacity (rounds)';
				priority: 80;
				beRequired;
				min: 1;
				beInteger;
				yourself)
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> manufacturer [
	^ manufacturer copy
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> manufacturer: value [
	self requireDraft.
	manufacturer := value copy
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> manufacturerDescription [
	<magritteDescription>
	^ self
		draftField: (MAStringDescription new
				accessor: #manufacturer;
				label: 'Manufacturer';
				priority: 60;
				beRequired;
				yourself)
]

{ #category : 'editing' }
CIWeaponDefinitionRevision >> offerTalentChoices: candidates [
	| selected ids |
	self requireDraft.
	selected := self talents.
	ids := (selected collect: #id) asSet.
	talentChoices := selected
			, (candidates reject: [ :talent | ids includes: talent id ]) asArray
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> optimalRangeMetres [
	^ optimalRangeMetres
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> optimalRangeMetres: value [
	self requireDraft.
	optimalRangeMetres := value
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> optimalRangeMetresDescription [
	<magritteDescription>
	^ self
		draftField: (MANumberDescription new
				accessor: #optimalRangeMetres;
				label: 'Optimal range (m)';
				priority: 90;
				beRequired;
				min: 1;
				beInteger;
				yourself)
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> positiveNumberDescriptionFor: selector label: aLabel [
	^ MANumberDescription new
		accessor: selector;
		label: aLabel;
		beRequired;
		addCondition: [ :value | value > 0 ] labelled: 'Must be greater than zero';
		yourself
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> presentation [
	^ presentation
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> presentationDescription [
	<magritteDescription>
	^ (MAToOneRelationDescription new
		accessor: #presentation;
		label: 'UE presentation';
		classes: {CIWeaponPresentation};
		beReadOnly;
		yourself)
		priority: 160;
		yourself
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> provenance [
	^ provenance ifNil: [ #() ] ifNotNil: [ provenance collect: #copy as: Array ]
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> provenance: values [
	self requireDraft.
	provenance := values collect: #copy as: Array
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> provenanceText [
	^ String cr join: self provenance
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> provenanceText: text [
	self provenance: (text lines reject: [ :line | line trimBoth isEmpty ])
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> provenanceTextDescription [
	<magritteDescription>
	^ self
		draftField: (MAMemoDescription new
				accessor: #provenanceText;
				label: 'Balance sources';
				priority: 120;
				yourself)
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> reloadSeconds [
	^ reloadSeconds
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> reloadSeconds: value [
	self requireDraft.
	reloadSeconds := value
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> reloadSecondsDescription [
	<magritteDescription>
	^ self
		draftField: ((self positiveNumberDescriptionFor: #reloadSeconds label: 'Reload time (s)')
				priority: 96;
				yourself)
]

{ #category : 'private' }
CIWeaponDefinitionRevision >> requireDraft [
	self isDraft
		ifFalse: [ self error: 'Open a new draft to edit this weapon revision' ]
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> revision [
	^ revision
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> revisionDescription [
	<magritteDescription>
	^ (MANumberDescription new
		accessor: #revision;
		label: 'Revision';
		beReadOnly;
		yourself)
		priority: 20;
		yourself
]

{ #category : 'generation' }
CIWeaponDefinitionRevision >> rollTalentUsing: randomSample [
	| pool |
	pool := self talents.
	pool isEmpty ifTrue: [ ^ nil ].
	pool size = 1 ifTrue: [ ^ pool first ].
	^ pool at: (randomSample value * pool size) floor + 1
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> roundsPerMinute [
	^ roundsPerMinute
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> roundsPerMinute: value [
	self requireDraft.
	roundsPerMinute := value
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> roundsPerMinuteDescription [
	<magritteDescription>
	^ self
		draftField: ((self
				positiveNumberDescriptionFor: #roundsPerMinute
				label: 'Fire rate (rounds/min)')
				priority: 78;
				yourself)
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> slotIdentifier [
	^ 'RangedWeapon'
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> slotIdentifierDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #slotIdentifier;
		label: 'Slot';
		beReadOnly;
		yourself)
		priority: 30;
		yourself
]

{ #category : 'publishing' }
CIWeaponDefinitionRevision >> snapshotAs: aState [
	| snapshot |
	self requireDraft.
	self validateBalance.
	aState = #released
		ifTrue: [ presentation missingBindings
				ifNotEmpty: [ :missing | self error: 'Missing required UE bindings: ' , (', ' join: missing) ] ].
	snapshot := self copy.
	^ snapshot freezeAs: aState talents: self talents
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> socketChoices [
	^ socketChoices ifNil: [ self sockets ] ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> socketPickerDescription [
	^ MAMultipleOptionDescription new
		accessor: #sockets;
		label: 'Sockets';
		options: self socketChoices;
		beOrdered;
		yourself
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> sockets [
	sockets ifNil: [ ^ #() ].
	(sockets anySatisfy: #isString)
		ifTrue: [ sockets := sockets
					collect: [ :id | 
						CIWeaponSocket
							id: id
							mountKind: (id = 'optic' ifTrue: [ #optics ] ifFalse: [ id asSymbol ]) ] ].
	^ sockets copy
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> sockets: definitions [
	self requireDraft.
	(definitions allSatisfy: [ :socket | socket isKindOf: CIWeaponSocket ])
		ifFalse: [ self error: 'A weapon revision requires weapon socket objects' ].
	(definitions collect: #id) asSet size = definitions size
		ifFalse: [ self error: 'Duplicate weapon socket' ].
	sockets := definitions asArray copy
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> socketsDescription [
	<magritteDescription>
	^ (MAToManyRelationDescription new
		accessor: #sockets;
		label: (self isDraft ifTrue: [ 'Socket definitions' ] ifFalse: [ 'Sockets' ]);
		classes: {CIWeaponSocket};
		beOrdered;
		beReadOnly;
		yourself)
		priority: 190;
		yourself
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> stability [
	^ stability
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> stability: value [
	self requireDraft.
	stability := value
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> stabilityDescription [
	<magritteDescription>
	^ self
		draftField: (MANumberDescription new
				accessor: #stability;
				label: 'Stability (0–100)';
				priority: 110;
				beRequired;
				min: 0;
				max: 100;
				yourself)
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> state [
	^ state
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> stateLabel [
	^ state asString
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> stateLabelDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: #stateLabel;
		label: 'State';
		beReadOnly;
		yourself)
		priority: 40;
		yourself
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> talentAt: identifier [
	^ self talents detect: [ :talent | talent id = identifier ] ifNone: [ nil ]
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> talentChoices [
	^ talentChoices ifNil: [ self talents ] ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> talentPickerDescription [
	^ MAMultipleOptionDescription new
		accessor: #talents;
		label: 'Talent pool';
		options: self talentChoices;
		beOrdered;
		yourself
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> talents [
	^ talentDefinitions
		ifNil: [ #() ]
		ifNotNil: [ self isDraft
				ifTrue: [ talentDefinitions copy ]
				ifFalse: [ talentDefinitions collect: #copy ] ]
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> talents: definitions [
	self requireDraft.
	(definitions
		allSatisfy: [ :talent | (talent isKindOf: CIItemTalent) and: [ talent eligibility = #weapon ] ])
		ifFalse: [ self error: 'A weapon talent pool requires weapon talent objects' ].
	(definitions collect: #id) asSet size = definitions size
		ifFalse: [ self error: 'Duplicate weapon talent' ].
	talentDefinitions := definitions asArray copy
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> talentsDescription [
	<magritteDescription>
	^ (MAToManyRelationDescription new
		accessor: #talents;
		label: (self isDraft ifTrue: [ 'Talent definitions' ] ifFalse: [ 'Talent pool' ]);
		classes: {CIItemTalent};
		beOrdered;
		beReadOnly;
		yourself)
		priority: 200;
		yourself
]

{ #category : 'validation' }
CIWeaponDefinitionRevision >> validateBalance [
	({displayName.
		manufacturer.
		ammunitionName}
		allSatisfy: [ :value | value isString and: [ value notEmpty ] ])
		ifFalse: [ self error: 'Weapon name, manufacturer and ammunition name are required' ].
	({weaponDamage.
		roundsPerMinute.
		reloadSeconds} allSatisfy: [ :value | value isNumber and: [ value > 0 ] ])
		ifFalse: [ self error: 'Weapon damage, fire rate and reload time must be positive' ].
	({magazineCapacity.
		optimalRangeMetres}
		allSatisfy: [ :value | value isInteger and: [ value > 0 ] ])
		ifFalse: [ self error: 'Magazine and range must be positive integers' ].
	({accuracy.
		stability}
		allSatisfy: [ :value | value isNumber and: [ value between: 0 and: 100 ] ])
		ifFalse: [ self error: 'Handling values must be between zero and 100' ].
	self provenance ifEmpty: [ self error: 'Weapon balance requires provenance' ].
	self asWeaponType
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> weaponDamage [
	^ weaponDamage
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> weaponDamage: value [
	self requireDraft.
	weaponDamage := value
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> weaponDamageDescription [
	<magritteDescription>
	^ self
		draftField: ((self positiveNumberDescriptionFor: #weaponDamage label: 'Base damage per hit')
				priority: 77;
				yourself)
]

{ #category : 'editing' }
CIWeaponDefinitionRevision >> writeDraftTo: aFile [
	| path temporary |
	self requireDraft.
	path := aFile asFileReference.
	temporary := path parent / (path basename , '.' , UUID new asString , '.tmp').
	[ temporary writeStreamDo: [ :stream | STON put: self onStream: stream ].
	File
		rename: (File encodePathString: temporary pathString)
		to: (File encodePathString: path pathString) ]
		ensure: [ temporary ensureDelete ]
]
