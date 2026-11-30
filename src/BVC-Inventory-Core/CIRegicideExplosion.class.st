"
Explosion request and Bleed applications from a Regulus headshot kill.
"
Class {
	#name : 'CIRegicideExplosion',
	#superclass : 'CFObject',
	#instVars : [
		'defeatedIdentifier',
		'radiusMetres',
		'weaponDamageMultiplier',
		'bleedApplications'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIRegicideExplosion class >> defeated: enemyId radiusMetres: radius weaponDamageMultiplier: multiplier bleedApplications: applications [
	^ self new
		initializeDefeated: enemyId
		radiusMetres: radius
		weaponDamageMultiplier: multiplier
		bleedApplications: applications
]

{ #category : 'accessing' }
CIRegicideExplosion >> bleedApplications [
	^ bleedApplications copy
]

{ #category : 'descriptions' }
CIRegicideExplosion >> bleedApplicationsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #bleedApplications;
		label: 'Bleed applications';
		classes: {CICombatStatusApplication};
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIRegicideExplosion >> defeatedIdentifier [
	^ defeatedIdentifier copy
]

{ #category : 'descriptions' }
CIRegicideExplosion >> defeatedIdentifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #defeatedIdentifier;
		label: 'Defeated enemy identifier';
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIRegicideExplosion >> initializeDefeated: enemyId radiusMetres: radius weaponDamageMultiplier: multiplier bleedApplications: applications [
	defeatedIdentifier := enemyId copy.
	radiusMetres := radius.
	weaponDamageMultiplier := multiplier.
	bleedApplications := applications asArray copy.
	^ self
]

{ #category : 'accessing' }
CIRegicideExplosion >> radiusMetres [
	^ radiusMetres
]

{ #category : 'descriptions' }
CIRegicideExplosion >> radiusMetresDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #radiusMetres;
		label: 'Explosion radius (metres)';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIRegicideExplosion >> weaponDamageMultiplier [
	^ weaponDamageMultiplier
]

{ #category : 'descriptions' }
CIRegicideExplosion >> weaponDamageMultiplierDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #weaponDamageMultiplier;
		label: 'Explosion Weapon Damage multiplier';
		beReadOnly;
		yourself
]
