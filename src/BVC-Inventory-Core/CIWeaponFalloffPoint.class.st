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

{ #category : 'descriptions' }
CIWeaponFalloffPoint >> damageFractionDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #damageFraction;
		label: 'Damage fraction';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponFalloffPoint >> descriptionContainerCompactIdentity: container [
	<magritteContainer>
	(container respondsTo: #compactIdentityReference:)
		ifTrue: [ container compactIdentityReference: self falloffLabelDescription asContainer ].
	^ container
]

{ #category : 'accessing' }
CIWeaponFalloffPoint >> distanceMetres [
	^ distanceMetres
]

{ #category : 'descriptions' }
CIWeaponFalloffPoint >> distanceMetresDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #distanceMetres;
		label: 'Distance (m)';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponFalloffPoint >> falloffLabel [
	^ self distanceMetres asString , ' m · '
		, (self damageFraction * 100) rounded asString , '%'
]

{ #category : 'descriptions' }
CIWeaponFalloffPoint >> falloffLabelDescription [
	^ MAStringDescription new
		accessor: #falloffLabel;
		label: 'Falloff point';
		beReadOnly;
		yourself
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
