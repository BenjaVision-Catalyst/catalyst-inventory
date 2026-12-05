"
The shared item type for wielded tools and weapons. Auxiliary types are restricted to the Auxiliary equipment slot.
"
Class {
	#name : 'CGToolType',
	#superclass : 'CGItemType',
	#instVars : [
		'auxiliary',
		'defaultDamageFalloff',
		'ammunitionDamageFalloffs',
		'falloffRangeRule'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'testing' }
CGToolType >> acceptsEquipmentRole: aRole [
	^ aRole ~~ #signature and: [ self auxiliary = (aRole == #auxiliary) ]
]

{ #category : 'accessing' }
CGToolType >> auxiliary [
	^ auxiliary == true
]

{ #category : 'accessing' }
CGToolType >> auxiliary: aBoolean [
	self requireCatalogDraft.
	(aBoolean == true or: [ aBoolean == false ])
		ifFalse: [ self error: 'Auxiliary must be a Boolean' ].
	auxiliary := aBoolean
]

{ #category : 'descriptions' }
CGToolType >> auxiliaryDescription [
	<magritteDescription>
	^ MABooleanDescription new
		accessor: #auxiliary;
		label: 'Auxiliary';
		priority: 30;
		yourself
]

{ #category : 'testing' }
CGToolType >> canPairWith: anotherType [
	^ self auxiliary not
		and: [ (anotherType isKindOf: CGToolType) and: [ anotherType auxiliary not ] ]
]

{ #category : 'accessing' }
CGToolType >> catalogDependencies [
	^ super catalogDependencies , {falloffRangeRule}
]

{ #category : 'authoring' }
CGToolType >> damageFalloff: aCurve forAmmunitionProfile: aProfile [
	self requireCatalogDraft.
	(aProfile isSymbol and: [ aCurve isKindOf: CGDamageFalloffCurve ])
		ifFalse: [ self error: 'Expected an ammunition profile identifier and a falloff curve' ].
	(aCurve isRelative and: [ falloffRangeRule isNil ])
		ifTrue: [ self error: 'Relative falloff needs an optimal range stat rule' ].
	ammunitionDamageFalloffs ifNil: [ ammunitionDamageFalloffs := Dictionary new ].
	ammunitionDamageFalloffs at: aProfile put: aCurve
]

{ #category : 'authoring' }
CGToolType >> damageFalloff: aCurve optimalRangeRule: aRule [
	self requireCatalogDraft.
	(aCurve isKindOf: CGDamageFalloffCurve)
		ifFalse: [ self error: 'Expected a damage falloff curve' ].
	(aCurve isRelative and: [ (aRule isKindOf: CGStatRule) not ])
		ifTrue: [ self error: 'Relative falloff needs an optimal range stat rule' ].
	defaultDamageFalloff := aCurve.
	falloffRangeRule := aRule
]

{ #category : 'accessing' }
CGToolType >> damageFalloffForAmmunitionProfile: aProfile [
	(aProfile notNil and: [ ammunitionDamageFalloffs notNil ])
		ifTrue: [ ammunitionDamageFalloffs at: aProfile ifPresent: [ :curve | ^ curve ] ].
	^ defaultDamageFalloff
]

{ #category : 'accessing' }
CGToolType >> falloffRangeRule [
	^ falloffRangeRule
]

{ #category : 'copying' }
CGToolType >> postCopy [
	super postCopy.
	ammunitionDamageFalloffs := ammunitionDamageFalloffs ifNotNil: #copy
]
