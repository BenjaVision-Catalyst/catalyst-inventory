"
Declares the item type, its attributes, and the defaults that apply to items of this type.
"
Class {
	#name : 'CGItemTypeSpec',
	#superclass : 'CGEquipmentSpec',
	#instVars : [
		'typeClass',
		'socketInterfaces',
		'itemRules',
		'expertiseFractionPerLevel',
		'expertiseCap',
		'proficiencyUse'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'rules' }
CGItemTypeSpec >> addItemRule: aRuleName [
	itemRules add: aRuleName
]

{ #category : 'sockets' }
CGItemTypeSpec >> addSocketInterface: anInterfaceName [
	socketInterfaces add: anInterfaceName
]

{ #category : 'building' }
CGItemTypeSpec >> configureDefinition: anItemType [
	super configureDefinition: anItemType.
	expertiseFractionPerLevel
		ifNotNil: [ anItemType expertisePerLevel: expertiseFractionPerLevel cap: expertiseCap ].
	proficiencyUse ifNotNil: [ anItemType proficiencyTarget: proficiencyUse ]
]

{ #category : 'authoring' }
CGItemTypeSpec >> expertisePerLevel: aFraction cap: aLevel requiringUse: anAmount [
	expertiseFractionPerLevel := aFraction.
	expertiseCap := aLevel.
	proficiencyUse := anAmount
]

{ #category : 'initialization' }
CGItemTypeSpec >> initialize [
	super initialize.
	socketInterfaces := OrderedCollection new.
	itemRules := OrderedCollection new
]

{ #category : 'accessing' }
CGItemTypeSpec >> itemRules [
	^ itemRules copy
]

{ #category : 'accessing' }
CGItemTypeSpec >> socketInterfaces [
	^ socketInterfaces copy
]

{ #category : 'accessing' }
CGItemTypeSpec >> typeClass [
	^ typeClass
]

{ #category : 'accessing' }
CGItemTypeSpec >> typeClass: aValue [
	typeClass := aValue
]
