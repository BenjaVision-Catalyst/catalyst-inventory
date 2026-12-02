"
Checks the type relationships and shared tool behavior of Catalyst Gear items.
"
Class {
	#name : 'CGItemHierarchyTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'asserting' }
CGItemHierarchyTest >> assertItem: anItemClass acceptsType: anItemTypeClass [
	| itemType firstItem secondItem description |
	itemType := anItemTypeClass new.
	firstItem := anItemClass new
			type: itemType;
			yourself.
	secondItem := anItemClass new
			type: itemType;
			yourself.
	description := firstItem magritteDescription children
			detect: [ :field | field label = 'Item type' ].
	self assert: firstItem type identicalTo: itemType.
	self assert: secondItem type identicalTo: itemType.
	self assert: (description read: firstItem) identicalTo: itemType.
	self assert: (description classes includes: anItemTypeClass)
]

{ #category : 'tests' }
CGItemHierarchyTest >> testItemsReferenceTheirTypeObjects [
	self assertItem: CGItem acceptsType: CGItemType.
	self assertItem: CGGear acceptsType: CGGearType.
	self assertItem: CGTool acceptsType: CGToolType.
	self assertItem: CGWeapon acceptsType: CGWeaponType.
	self assertItem: CGGadget acceptsType: CGGadgetType.
	self assertItem: CGMod acceptsType: CGModificationType
]

{ #category : 'tests' }
CGItemHierarchyTest >> testWeaponRejectsAnIncompatibleType [
	| weapon weaponType |
	weaponType := CGWeaponType new.
	weapon := CGWeapon new
			type: weaponType;
			yourself.
	self should: [ weapon type: CGToolType new ] raise: Error.
	self should: [ weapon type: 'sidearm' ] raise: Error.
	self assert: weapon type identicalTo: weaponType
]

{ #category : 'tests' }
CGItemHierarchyTest >> testWeaponsAndToolsShareAuxiliaryClassification [
	| toolType weaponType tool weapon |
	self assert: CGWeapon superclass identicalTo: CGTool.
	self assert: CGWeaponType superclass identicalTo: CGToolType.
	toolType := CGToolType new.
	weaponType := CGWeaponType new.
	tool := CGTool new
			type: toolType;
			yourself.
	weapon := CGWeapon new
			type: weaponType;
			yourself.
	self deny: tool isAuxiliary.
	self deny: weapon isAuxiliary.
	toolType auxiliary: true.
	weaponType auxiliary: true.
	self assert: tool isAuxiliary.
	self assert: weapon isAuxiliary
]
