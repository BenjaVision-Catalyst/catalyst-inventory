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
		'socketChoices',
		'weaponDamageRollRule'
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
	^ MANumberDescription new
		accessor: #accuracy;
		label: 'Accuracy (0–100)';
		priority: 100;
		beRequired;
		min: 0;
		max: 100;
		readOnly: self isDraft not;
		yourself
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
	^ MAStringDescription new
		accessor: #ammunitionName;
		label: 'Ammunition name';
		priority: 70;
		beRequired;
		readOnly: self isDraft not;
		yourself
]

{ #category : 'publishing' }
CIWeaponDefinitionRevision >> asBaseline [
	^ self snapshotAs: #baseline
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
	type weaponDamageRollRule: self weaponDamageRollRule.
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
	^ MAStringDescription new
		accessor: #displayName;
		label: 'Name';
		priority: 50;
		beRequired;
		readOnly: self isDraft not;
		yourself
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
		reference: (MAStringDescription new
				accessor: #distanceMetres;
				yourself) asContainer;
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
CIWeaponDefinitionRevision >> generationPolicy [
	^ CIWeaponGenerationPolicy
		damage: self weaponDamageRollRule
		talents: self talents
		sockets: self sockets
]

{ #category : 'descriptions' }
CIWeaponDefinitionRevision >> generationPolicyDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #generationPolicy;
		label: 'Generation policy';
		classes: {CIWeaponGenerationPolicy};
		priority: 180;
		beReadOnly;
		yourself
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
	^ MANumberDescription new
		accessor: #magazineCapacity;
		label: 'Magazine capacity (rounds)';
		priority: 80;
		beRequired;
		min: 1;
		beInteger;
		readOnly: self isDraft not;
		yourself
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
	^ MAStringDescription new
		accessor: #manufacturer;
		label: 'Manufacturer';
		priority: 60;
		beRequired;
		readOnly: self isDraft not;
		yourself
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
	^ MANumberDescription new
		accessor: #optimalRangeMetres;
		label: 'Optimal range (m)';
		priority: 90;
		beRequired;
		min: 1;
		beInteger;
		readOnly: self isDraft not;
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
	^ MAMemoDescription new
		accessor: #provenanceText;
		label: 'Balance sources';
		priority: 120;
		readOnly: self isDraft not;
		yourself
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
	^ MANumberDescription new
		accessor: #reloadSeconds;
		label: 'Reload time (s)';
		beRequired;
		addCondition: [ :value | value > 0 ] labelled: 'Must be greater than zero';
		readOnly: self isDraft not;
		priority: 96;
		yourself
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
	^ self generationPolicy rollTalentUsing: randomSample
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
	^ MANumberDescription new
		accessor: #roundsPerMinute;
		label: 'Fire rate (rounds/min)';
		beRequired;
		addCondition: [ :value | value > 0 ] labelled: 'Must be greater than zero';
		readOnly: self isDraft not;
		priority: 78;
		yourself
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
	<magritteDescription>
	self isDraft ifFalse: [ ^ nil ].
	^ MAMultipleOptionDescription new
		accessor: #sockets;
		label: 'Sockets';
		options: self socketChoices;
		beOrdered;
		priority: 195;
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
		reference: (MAStringDescription new
				accessor: #mountKindName;
				yourself) asContainer;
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
	^ MANumberDescription new
		accessor: #stability;
		label: 'Stability (0–100)';
		priority: 110;
		beRequired;
		min: 0;
		max: 100;
		readOnly: self isDraft not;
		yourself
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
	<magritteDescription>
	self isDraft ifFalse: [ ^ nil ].
	^ MAMultipleOptionDescription new
		accessor: #talents;
		label: 'Talent pool';
		options: self talentChoices;
		beOrdered;
		priority: 205;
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
		reference: (MAStringDescription new
				accessor: #displayName;
				yourself) asContainer;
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
	self generationPolicy.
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
	^ MANumberDescription new
		accessor: #weaponDamage;
		label: 'Base damage per hit';
		beRequired;
		addCondition: [ :value | value > 0 ] labelled: 'Must be greater than zero';
		readOnly: self isDraft not;
		priority: 77;
		yourself
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> weaponDamageRollRule [
	"Older Pathfinder revisions used these same bounds through CIWeaponType."

	^ weaponDamageRollRule
		ifNil: [ definitionIdentifier = 'weapon.ranged.pathfinder'
				ifTrue: [ CIWeaponDamageRollRule pathfinderBaseline ] ]
]

{ #category : 'accessing' }
CIWeaponDefinitionRevision >> weaponDamageRollRule: rule [
	self requireDraft.
	(rule isKindOf: CIWeaponDamageRollRule)
		ifFalse: [ self error: 'Expected a weapon damage roll rule' ].
	weaponDamageRollRule := rule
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
