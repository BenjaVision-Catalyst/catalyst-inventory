Class {
	#name : 'CGSignatureWeaponType',
	#superclass : 'CGWeaponType',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'testing' }
CGSignatureWeaponType >> acceptsEquipmentRole: aRole [
	^ aRole == #signature
]

{ #category : 'testing' }
CGSignatureWeaponType >> isSignatureWeaponType [
	^ true
]
