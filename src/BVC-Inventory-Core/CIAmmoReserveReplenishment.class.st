"
An encounter event requesting ammo-reserve replenishment for the weapon owner and allies. The documented round count applies to the source weapon.
"
Class {
	#name : 'CIAmmoReserveReplenishment',
	#superclass : 'CFObject',
	#instVars : [
		'sourceWeaponIdentifier',
		'sourceWeaponRounds'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIAmmoReserveReplenishment class >> sourceWeaponIdentifier: itemId sourceWeaponRounds: rounds [
	^ self new initializeSourceWeaponIdentifier: itemId sourceWeaponRounds: rounds
]

{ #category : 'accessing' }
CIAmmoReserveReplenishment >> includesAllies [
	^ true
]

{ #category : 'descriptions' }
CIAmmoReserveReplenishment >> includesAlliesDescription [
	<magritteDescription>
	^ MABooleanDescription new
		accessor: #includesAllies;
		label: 'Includes allies';
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIAmmoReserveReplenishment >> initializeSourceWeaponIdentifier: itemId sourceWeaponRounds: rounds [
	sourceWeaponIdentifier := itemId copy.
	sourceWeaponRounds := rounds.
	^ self
]

{ #category : 'accessing' }
CIAmmoReserveReplenishment >> sourceWeaponIdentifier [
	^ sourceWeaponIdentifier copy
]

{ #category : 'descriptions' }
CIAmmoReserveReplenishment >> sourceWeaponIdentifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #sourceWeaponIdentifier;
		label: 'Source weapon identifier';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIAmmoReserveReplenishment >> sourceWeaponRounds [
	^ sourceWeaponRounds
]

{ #category : 'descriptions' }
CIAmmoReserveReplenishment >> sourceWeaponRoundsDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #sourceWeaponRounds;
		label: 'Rounds for source weapon';
		priority: 20;
		beReadOnly;
		yourself
]
