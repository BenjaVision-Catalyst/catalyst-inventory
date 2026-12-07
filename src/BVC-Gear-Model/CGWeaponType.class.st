"
An item type for weapons and their weapon-specific configuration.
"
Class {
	#name : 'CGWeaponType',
	#superclass : 'CGToolType',
	#instVars : [
		'defaultHandling',
		'handlingRules',
		'aimProfile',
		'defaultModelAssetPath'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGWeaponType >> aimProfile [
	^ aimProfile
]

{ #category : 'authoring' }
CGWeaponType >> aimProfile: aProfile [
	self requireCatalogDraft.
	(aProfile isKindOf: CGWeaponAimProfile)
		ifFalse: [ self error: 'Expected a weapon aim profile' ].
	aimProfile := aProfile
]

{ #category : 'publishing' }
CGWeaponType >> catalogDependencies [
	^ super catalogDependencies , (handlingRules ifNil: [ #() ])
]

{ #category : 'accessing' }
CGWeaponType >> defaultHandling [
	^ defaultHandling
]

{ #category : 'authoring' }
CGWeaponType >> defaultHandling: aHandling rules: someRules [
	self requireCatalogDraft.
	((aHandling isKindOf: CGWeaponHandling)
		and: [ someRules size = 3
				and: [ someRules allSatisfy: [ :each | each isKindOf: CGStatRule ] ] ])
		ifFalse: [ self
				error: 'Expected default handling and the Accuracy, Stability and Weapon Handling stat rules' ].
	defaultHandling := aHandling.
	handlingRules := someRules asArray copy
]

{ #category : 'accessing' }
CGWeaponType >> defaultModelAssetPath [
	^ defaultModelAssetPath
]

{ #category : 'authoring' }
CGWeaponType >> defaultModelAssetPath: aPath [
	self requireCatalogDraft.
	defaultModelAssetPath := aPath
]

{ #category : 'magritte' }
CGWeaponType >> defaultModelAssetPathDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #defaultModelAssetPath;
		label: 'Default model asset';
		beReadonly;
		yourself
]

{ #category : 'accessing' }
CGWeaponType >> handlingRules [
	^ handlingRules ifNotNil: #copy
]
