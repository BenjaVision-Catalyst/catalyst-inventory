Class {
	#name : 'CIWeaponFalloffPoint',
	#superclass : 'Object',
	#instVars : [
		'distanceMetres',
		'damageFraction'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIWeaponFalloffPoint class >> distanceMetres: metres damageFraction: fraction [
	^ self new initializeDistanceMetres: metres damageFraction: fraction
]

{ #category : 'accessing' }
CIWeaponFalloffPoint >> damageFraction [
	^ damageFraction
]

{ #category : 'accessing' }
CIWeaponFalloffPoint >> distanceMetres [
	^ distanceMetres
]

{ #category : 'gt' }
CIWeaponFalloffPoint >> hasMagritteDescription [
	^ true
]

{ #category : 'initialization' }
CIWeaponFalloffPoint >> initializeDistanceMetres: metres damageFraction: fraction [
	(metres isInteger
		and: [ metres > 0 and: [ fraction isNumber and: [ fraction between: 0 and: 1 ] ] ])
		ifFalse: [ self error: 'Invalid weapon falloff point' ].
	distanceMetres := metres.
	damageFraction := fraction.
	^ self
]

{ #category : 'descriptions' }
CIWeaponFalloffPoint >> magritteDescription [
	^ MAContainer
		withAll: {MANumberDescription new
					accessor: #distanceMetres;
					label: 'Distance (m)';
					beReadOnly;
					yourself.
				MANumberDescription new
					accessor: #damageFraction;
					label: 'Damage fraction';
					beReadOnly;
					yourself}
]
