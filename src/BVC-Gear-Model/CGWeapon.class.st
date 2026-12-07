"
An authored weapon definition.
"
Class {
	#name : 'CGWeapon',
	#superclass : 'CGTool',
	#instVars : [
		'accuracyOverride',
		'stabilityOverride',
		'modelAssetPathOverride'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGWeapon class >> itemTypeClass [
	^ CGWeaponType
]

{ #category : 'authoring' }
CGWeapon >> baseAccuracy: aRating [
	self requireCatalogDraft.
	CGWeaponHandling validateRating: aRating.
	accuracyOverride := aRating
]

{ #category : 'accessing' }
CGWeapon >> baseHandling [
	| defaults |
	defaults := self type defaultHandling.
	defaults ifNil: [ ^ nil ].
	^ CGWeaponHandling
		accuracy: (accuracyOverride ifNil: [ defaults accuracy ])
		stability: (stabilityOverride ifNil: [ defaults stability ])
]

{ #category : 'authoring' }
CGWeapon >> baseStability: aRating [
	self requireCatalogDraft.
	CGWeaponHandling validateRating: aRating.
	stabilityOverride := aRating
]

{ #category : 'testing' }
CGWeapon >> canShareTalents [
	^ (self allowsTier: CGItemTier exotic) not
		and: [ self talentSlots anySatisfy: [ :slot | slot talentPool notNil ] ]
]

{ #category : 'gameplay' }
CGWeapon >> damage: anAmount afterFalloff: aMultiplier [
	CGAttributeValue validateMagnitude: anAmount.
	CGAttributeValue validateMagnitude: aMultiplier.
	(anAmount >= 0 and: [ aMultiplier between: 0 and: 1 ])
		ifFalse: [ self
				error: 'Expected nonnegative damage and a falloff factor from zero to one' ].
	^ self hasDamageFalloff
		ifTrue: [ anAmount * aMultiplier ]
		ifFalse: [ anAmount ]
]

{ #category : 'gameplay' }
CGWeapon >> fireMode [
	^ nil
]

{ #category : 'gameplay' }
CGWeapon >> hasDamageFalloff [
	^ true
]

{ #category : 'testing' }
CGWeapon >> isWeapon [
	^ true
]

{ #category : 'accessing' }
CGWeapon >> modelAssetPath [
	^ modelAssetPathOverride ifNil: [ self type ifNotNil: #defaultModelAssetPath ]
]

{ #category : 'authoring' }
CGWeapon >> modelAssetPath: aPath [
	self requireCatalogDraft.
	modelAssetPathOverride := aPath
]

{ #category : 'magritte' }
CGWeapon >> modelAssetPathDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #modelAssetPath;
		label: 'Model asset';
		beReadonly;
		yourself
]

{ #category : 'gameplay' }
CGWeapon >> roundsPerTrigger [
	^ 1
]
