Class {
	#name : 'CGReserveAmmoGrant',
	#superclass : 'CFObject',
	#instVars : [
		'rounds',
		'weaponType',
		'weapon',
		'capacityFraction'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGReserveAmmoGrant class >> capacityFraction: aFraction [
	^ self new initializeCapacityFraction: aFraction
]

{ #category : 'instance creation' }
CGReserveAmmoGrant class >> rounds: aCount forType: aType [
	^ self new
		initializeRounds: aCount
		type: aType
		weapon: nil
]

{ #category : 'instance creation' }
CGReserveAmmoGrant class >> rounds: aCount forWeapon: aWeapon [
	^ self new
		initializeRounds: aCount
		type: nil
		weapon: aWeapon
]

{ #category : 'accessing' }
CGReserveAmmoGrant >> capacityFraction [
	^ capacityFraction
]

{ #category : 'initialization' }
CGReserveAmmoGrant >> initializeCapacityFraction: aFraction [
	capacityFraction := aFraction.
	^ self
]

{ #category : 'initialization' }
CGReserveAmmoGrant >> initializeRounds: aCount type: aType weapon: aWeapon [
	rounds := aCount.
	weaponType := aType.
	weapon := aWeapon.
	^ self
]

{ #category : 'accessing' }
CGReserveAmmoGrant >> rounds [
	^ rounds
]

{ #category : 'accessing' }
CGReserveAmmoGrant >> weapon [
	^ weapon
]

{ #category : 'accessing' }
CGReserveAmmoGrant >> weaponType [
	^ weaponType
]
