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
		'explicitTalentSlots'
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
CGItemSpec >> addSocket: aLabel interface: anInterfaceName [
	sockets
		add: (CGSocketSpec
				label: aLabel
				interface: anInterfaceName
				fixedMod: nil)
]

{ #category : 'tiers' }
CGItemSpec >> allowedTiers [
	^ allowedTiers ifNotNil: #copy
]

{ #category : 'tiers' }
CGItemSpec >> allowedTiers: someTiers [
	allowedTiers := someTiers asArray copy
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

{ #category : 'talents' }
CGItemSpec >> overridesTypeTalentSlots [
	^ explicitTalentSlots == true or: [ talentSlots notEmpty ]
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

{ #category : 'talents' }
CGItemSpec >> withoutTalents [
	talentSlots removeAll.
	explicitTalentSlots := true
]
