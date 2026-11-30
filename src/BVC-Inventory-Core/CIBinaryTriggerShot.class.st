"
Outcome of a fired Binary Trigger round, with explosion values when it consumes the stacked bonus.
"
Class {
	#name : 'CIBinaryTriggerShot',
	#superclass : 'CFObject',
	#instVars : [
		'damageMultiplier',
		'explosionRadiusMetres',
		'explosionWeaponDamageMultiplier'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIBinaryTriggerShot class >> damageMultiplier: multiplier explosionRadiusMetres: radius explosionWeaponDamageMultiplier: explosionMultiplier [
	^ self new
		initializeDamageMultiplier: multiplier
		explosionRadiusMetres: radius
		explosionWeaponDamageMultiplier: explosionMultiplier
]

{ #category : 'accessing' }
CIBinaryTriggerShot >> damageMultiplier [
	^ damageMultiplier
]

{ #category : 'descriptions' }
CIBinaryTriggerShot >> damageMultiplierDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #damageMultiplier;
		label: 'Shot damage multiplier';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIBinaryTriggerShot >> explosionRadiusMetres [
	^ explosionRadiusMetres
]

{ #category : 'descriptions' }
CIBinaryTriggerShot >> explosionRadiusMetresDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #explosionRadiusMetres;
		label: 'Explosion radius (metres)';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIBinaryTriggerShot >> explosionWeaponDamageMultiplier [
	^ explosionWeaponDamageMultiplier
]

{ #category : 'descriptions' }
CIBinaryTriggerShot >> explosionWeaponDamageMultiplierDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #explosionWeaponDamageMultiplier;
		label: 'Explosion Weapon Damage multiplier';
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIBinaryTriggerShot >> initializeDamageMultiplier: multiplier explosionRadiusMetres: radius explosionWeaponDamageMultiplier: explosionMultiplier [
	damageMultiplier := multiplier.
	explosionRadiusMetres := radius.
	explosionWeaponDamageMultiplier := explosionMultiplier.
	^ self
]
