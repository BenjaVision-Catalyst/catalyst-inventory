"
An authored wielded tool definition. Weapons specialize this common tool model.
"
Class {
	#name : 'CGTool',
	#superclass : 'CGItem',
	#instVars : [
		'damageFalloffOverride'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGTool class >> itemTypeClass [
	^ CGToolType
]

{ #category : 'accessing' }
CGTool >> damageFalloffOverride [
	^ damageFalloffOverride
]

{ #category : 'authoring' }
CGTool >> damageFalloffOverride: aCurve [
	self requireCatalogDraft.
	(aCurve isNil or: [ aCurve isKindOf: CGDamageFalloffCurve ])
		ifFalse: [ self error: 'Expected an authored damage falloff curve' ].
	damageFalloffOverride := aCurve
]

{ #category : 'testing' }
CGTool >> isAuxiliary [
	^ self type
		ifNil: [ false ]
		ifNotNil: [ :presentValue | presentValue auxiliary ]
]
