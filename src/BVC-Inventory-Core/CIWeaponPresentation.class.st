Class {
	#name : 'CIWeaponPresentation',
	#superclass : 'Object',
	#instVars : [
		'draft',
		'icon',
		'logo',
		'mesh',
		'materials',
		'handSocket',
		'muzzleSocket',
		'aimAnimation',
		'reloadAnimation',
		'reticle',
		'fireAudio',
		'reloadAudio',
		'muzzleEffect',
		'acfItemClass',
		'ammoClass',
		'fireActionTag',
		'reloadActionTag'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'accessing' }
CIWeaponPresentation >> acfItemClass [
	^ acfItemClass ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> acfItemClass: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	acfItemClass := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> acfItemClassDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #acfItemClass;
			label: 'ACF item class';
			priority: 130;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'accessing' }
CIWeaponPresentation >> aimAnimation [
	^ aimAnimation ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> aimAnimation: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	aimAnimation := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> aimAnimationDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #aimAnimation;
			label: 'Aim animation or stance';
			priority: 70;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'accessing' }
CIWeaponPresentation >> ammoClass [
	^ ammoClass ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> ammoClass: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	ammoClass := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> ammoClassDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #ammoClass;
			label: 'ACF ammunition class';
			priority: 140;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'gt' }
CIWeaponPresentation >> asGtMagritteViewModel [
	| model |
	model := super asGtMagritteViewModel.
	draft
		ifTrue: [ model addAction: (Smalltalk at: #GtMagritteBuilderUtility) newSaveButton ].
	^ model
]

{ #category : 'accessing' }
CIWeaponPresentation >> bindingStatus [
	| missing |
	missing := self missingBindings size.
	^ missing = 0
		ifTrue: [ 'Bindings entered' ]
		ifFalse: [ missing asString , ' required bindings missing' ]
]

{ #category : 'descriptions' }
CIWeaponPresentation >> bindingStatusDescription [
	^ MAStringDescription new
		accessor: #bindingStatus;
		label: 'Binding status';
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponPresentation >> descriptionContainerCompactIdentity: container [
	<magritteContainer>
	(container respondsTo: #compactIdentityReference:)
		ifTrue: [ container compactIdentityReference: self bindingStatusDescription asContainer ].
	^ container
]

{ #category : 'private' }
CIWeaponPresentation >> editCopy [
	draft := true.
	^ self
]

{ #category : 'copying' }
CIWeaponPresentation >> editableCopy [
	^ self copy editCopy
]

{ #category : 'accessing' }
CIWeaponPresentation >> fireActionTag [
	^ fireActionTag ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> fireActionTag: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	fireActionTag := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> fireActionTagDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #fireActionTag;
			label: 'Fire action tag';
			priority: 150;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'accessing' }
CIWeaponPresentation >> fireAudio [
	^ fireAudio ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> fireAudio: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	fireAudio := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> fireAudioDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #fireAudio;
			label: 'Fire audio';
			priority: 100;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'private' }
CIWeaponPresentation >> freezeCopy [
	draft := false.
	^ self
]

{ #category : 'accessing' }
CIWeaponPresentation >> handSocket [
	^ handSocket ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> handSocket: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	handSocket := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> handSocketDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #handSocket;
			label: 'Hand socket';
			priority: 50;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'gt' }
CIWeaponPresentation >> hasMagritteDescription [
	^ true
]

{ #category : 'accessing' }
CIWeaponPresentation >> icon [
	^ icon ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> icon: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	icon := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> iconDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #icon;
			label: 'Inventory icon';
			priority: 10;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'copying' }
CIWeaponPresentation >> immutableCopy [
	^ self copy freezeCopy
]

{ #category : 'initialization' }
CIWeaponPresentation >> initialize [
	super initialize.
	draft := true
]

{ #category : 'accessing' }
CIWeaponPresentation >> logo [
	^ logo ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> logo: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	logo := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> logoDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #logo;
			label: 'Manufacturer logo';
			priority: 20;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'accessing' }
CIWeaponPresentation >> materials [
	^ materials ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> materials: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	materials := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> materialsDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #materials;
			label: 'Material asset or preset';
			priority: 40;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'accessing' }
CIWeaponPresentation >> mesh [
	^ mesh ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> mesh: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	mesh := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> meshDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #mesh;
			label: 'Weapon mesh';
			priority: 30;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'validation' }
CIWeaponPresentation >> missingBindings [
	^ (self magritteDescription children
		select: [ :field | 
			| value |
			value := self perform: field accessor selector.
			value isNil or: [ value isString not or: [ value trimBoth isEmpty ] ] ])
		collect: #label
]

{ #category : 'accessing' }
CIWeaponPresentation >> muzzleEffect [
	^ muzzleEffect ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> muzzleEffect: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	muzzleEffect := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> muzzleEffectDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #muzzleEffect;
			label: 'Muzzle effect';
			priority: 120;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'accessing' }
CIWeaponPresentation >> muzzleSocket [
	^ muzzleSocket ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> muzzleSocket: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	muzzleSocket := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> muzzleSocketDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #muzzleSocket;
			label: 'Muzzle socket';
			priority: 60;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'accessing' }
CIWeaponPresentation >> reloadActionTag [
	^ reloadActionTag ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> reloadActionTag: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	reloadActionTag := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> reloadActionTagDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #reloadActionTag;
			label: 'Reload action tag';
			priority: 160;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'accessing' }
CIWeaponPresentation >> reloadAnimation [
	^ reloadAnimation ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> reloadAnimation: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	reloadAnimation := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> reloadAnimationDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #reloadAnimation;
			label: 'Reload animation';
			priority: 80;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'accessing' }
CIWeaponPresentation >> reloadAudio [
	^ reloadAudio ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> reloadAudio: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	reloadAudio := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> reloadAudioDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #reloadAudio;
			label: 'Reload audio';
			priority: 110;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]

{ #category : 'accessing' }
CIWeaponPresentation >> reticle [
	^ reticle ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponPresentation >> reticle: value [
	draft ifFalse: [ self error: 'Open a draft before editing UE bindings' ].
	reticle := value ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponPresentation >> reticleDescription [
	<magritteDescription>
	| description |
	description := MAStringDescription new
			accessor: #reticle;
			label: 'Reticle';
			priority: 90;
			yourself.
	draft ifFalse: [ description beReadOnly ].
	^ description
]
