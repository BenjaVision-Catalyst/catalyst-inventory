"
The fixed combat and ammunition values for a signature weapon. Damage is per ammunition unit, including each fuel tick or missile. Rate of fire counts those units per minute. Direct and detonation damage are kept separate for the host, and their sum describes an ammo unit whose components all hit the same target.
"
Class {
	#name : 'CGSignatureWeaponProfile',
	#superclass : 'CGCatalogDefinition',
	#instVars : [
		'directDamage',
		'detonationDamage',
		'rateOfFire',
		'reloadTime',
		'magazineCapacity',
		'reserveCapacity',
		'ammoPerGrant',
		'ammoUnit',
		'unitsPerSalvo'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGSignatureWeaponProfile >> ammoPerGrant [
	^ ammoPerGrant
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> ammoPerGrant: aCount [
	self requireCatalogDraft.
	ammoPerGrant := aCount
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> ammoUnit [
	^ ammoUnit
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> ammoUnit: aUnit [
	self requireCatalogDraft.
	ammoUnit := aUnit
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> damagePerAmmoUnit [
	^ directDamage + detonationDamage
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> damagePerGrant [
	^ self damagePerAmmoUnit * ammoPerGrant
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> detonationDamage [
	^ detonationDamage
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> detonationDamage: aMagnitude [
	self requireCatalogDraft.
	detonationDamage := aMagnitude
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> directDamage [
	^ directDamage
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> directDamage: aMagnitude [
	self requireCatalogDraft.
	directDamage := aMagnitude
]

{ #category : 'initialization' }
CGSignatureWeaponProfile >> initialize [
	super initialize.
	directDamage := 0.
	detonationDamage := 0.
	unitsPerSalvo := 1
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> magazineCapacity [
	^ magazineCapacity
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> magazineCapacity: aCount [
	self requireCatalogDraft.
	magazineCapacity := aCount
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> rateOfFire [
	^ rateOfFire
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> rateOfFire: roundsPerMinute [
	self requireCatalogDraft.
	rateOfFire := roundsPerMinute
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> reloadTime [
	^ reloadTime
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> reloadTime: seconds [
	self requireCatalogDraft.
	reloadTime := seconds
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> reserveCapacity [
	^ reserveCapacity
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> reserveCapacity: aCount [
	self requireCatalogDraft.
	reserveCapacity := aCount
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> unitsPerSalvo [
	^ unitsPerSalvo
]

{ #category : 'accessing' }
CGSignatureWeaponProfile >> unitsPerSalvo: aCount [
	self requireCatalogDraft.
	unitsPerSalvo := aCount
]

{ #category : 'validation' }
CGSignatureWeaponProfile >> validate [
	{directDamage.
		detonationDamage.
		rateOfFire.
		reloadTime} do: [ :magnitude | CGAttributeValue validateMagnitude: magnitude ].
	(directDamage >= 0
		and: [ detonationDamage >= 0 and: [ self damagePerAmmoUnit > 0 ] ])
		ifFalse: [ self error: 'A signature weapon needs positive damage per ammo unit' ].
	(rateOfFire > 0 and: [ reloadTime > 0 ])
		ifFalse: [ self error: 'A signature weapon needs a positive firing rate and reload time' ].
	{magazineCapacity.
		reserveCapacity.
		ammoPerGrant.
		unitsPerSalvo}
		do: [ :count | 
			(count isInteger and: [ count > 0 ])
				ifFalse: [ self error: 'Signature ammunition counts must be positive integers' ] ].
	(ammoPerGrant <= reserveCapacity and: [ unitsPerSalvo <= magazineCapacity ])
		ifFalse: [ self error: 'Signature ammo grants and salvos must fit their capacities' ].
	(ammoUnit isSymbol and: [ ammoUnit notEmpty ])
		ifFalse: [ self error: 'A signature weapon needs an ammunition unit' ]
]
