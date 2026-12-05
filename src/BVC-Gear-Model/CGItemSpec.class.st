"
Declares an item and the shared definitions it uses by their source names.
"
Class {
	#name : 'CGItemSpec',
	#superclass : 'CGEquipmentSpec',
	#instVars : [
		'itemClass',
		'type',
		'sockets',
		'gameplayRules',
		'requiredSpecialization',
		'allowedTiers',
		'explicitTalentSlots',
		'majorPresets',
		'minorPreset',
		'usesOwnAttributeSlots',
		'setMembership',
		'lootSources'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'sockets' }
CGItemSpec >> addFactorySocket: aLabel interface: anInterfaceName mod: aModName [
	sockets
		add: (CGSocketSpec
				label: aLabel
				interface: anInterfaceName
				fixedMod: aModName)
]

{ #category : 'rules' }
CGItemSpec >> addGameplayRule: aRuleName [
	gameplayRules add: aRuleName
]

{ #category : 'sockets' }
CGItemSpec >> addSocket: aSocketSpec [
	sockets add: aSocketSpec
]

{ #category : 'sockets' }
CGItemSpec >> addSocket: aLabel interface: anInterfaceName [
	self addSocket: (CGSocketSpec label: aLabel interface: anInterfaceName)
]

{ #category : 'tiers' }
CGItemSpec >> allowedTiers [
	^ allowedTiers ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'tiers' }
CGItemSpec >> allowedTiers: someTiers [
	allowedTiers := someTiers asArray copy
]

{ #category : 'building' }
CGItemSpec >> configureDefinition: anItem resolvingWith: aResolver [
	self configureDefinition: anItem
]

{ #category : 'accessing' }
CGItemSpec >> gameplayRules [
	^ gameplayRules copy
]

{ #category : 'initialization' }
CGItemSpec >> initialize [
	super initialize.
	sockets := OrderedCollection new.
	gameplayRules := OrderedCollection new
]

{ #category : 'accessing' }
CGItemSpec >> itemClass [
	^ itemClass
]

{ #category : 'accessing' }
CGItemSpec >> itemClass: aValue [
	itemClass := aValue
]

{ #category : 'authoring' }
CGItemSpec >> lootFrom: someSourceNames [
	someSourceNames
		do: [ :name |
			self
				lootFrom: name
				requiringBlueprint: false
				weight: 1 ]
]

{ #category : 'authoring' }
CGItemSpec >> lootFrom: aSourceName requiringBlueprint: aBoolean weight: aWeight [
	CGItemPool validateWeight: aWeight.
	lootSources ifNil: [ lootSources := OrderedCollection new ].
	lootSources
		add: {aSourceName.
				aBoolean.
				aWeight}
]

{ #category : 'accessing' }
CGItemSpec >> lootSources [
	^ lootSources ifNil: [ #() ] ifNotNil: [ :sources | sources asArray ]
]

{ #category : 'attributes' }
CGItemSpec >> majorPresets [
	^ majorPresets
		ifNil: [ Dictionary new ]
		ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'attributes' }
CGItemSpec >> minorPreset [
	^ minorPreset ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'talents' }
CGItemSpec >> overridesTypeTalentSlots [
	^ explicitTalentSlots == true or: [ talentSlots notEmpty ]
]

{ #category : 'attributes' }
CGItemSpec >> replaceMajorSlotFor: anAttributeName withPreset: aMagnitude [
	majorPresets ifNil: [ majorPresets := Dictionary new ].
	majorPresets at: anAttributeName put: aMagnitude
]

{ #category : 'attributes' }
CGItemSpec >> replaceMinorSlotWith: anAttributeName magnitude: aMagnitude [
	minorPreset := anAttributeName -> aMagnitude
]

{ #category : 'accessing' }
CGItemSpec >> requiredSpecialization [
	^ requiredSpecialization
]

{ #category : 'accessing' }
CGItemSpec >> requiredSpecialization: aName [
	requiredSpecialization := aName
]

{ #category : 'accessing' }
CGItemSpec >> setMembership [
	^ setMembership
]

{ #category : 'accessing' }
CGItemSpec >> setMembership: aSetName [
	setMembership := aSetName
]

{ #category : 'accessing' }
CGItemSpec >> sockets [
	^ sockets copy
]

{ #category : 'accessing' }
CGItemSpec >> type [
	^ type
]

{ #category : 'accessing' }
CGItemSpec >> type: aValue [
	type := aValue
]

{ #category : 'attributes' }
CGItemSpec >> useOwnAttributeSlots [
	usesOwnAttributeSlots := true
]

{ #category : 'attributes' }
CGItemSpec >> usesOwnAttributeSlots [
	^ usesOwnAttributeSlots == true
]

{ #category : 'talents' }
CGItemSpec >> withoutTalents [
	talentSlots removeAll.
	explicitTalentSlots := true
]
