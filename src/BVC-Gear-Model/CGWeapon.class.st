"
An authored weapon definition.
"
Class {
	#name : 'CGWeapon',
	#superclass : 'CGTool',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGWeapon class >> itemTypeClass [
	^ CGWeaponType
]

{ #category : 'testing' }
CGWeapon >> isWeapon [
	^ true
]
