Class {
	#name : 'CIWeaponGeneration',
	#superclass : 'CFObject',
	#instVars : [
		'damageRoll',
		'talent'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIWeaponGeneration class >> damageRoll: fraction talent: talentDefinition [
	^ self new initializeDamageRoll: fraction talent: talentDefinition
]

{ #category : 'accessing' }
CIWeaponGeneration >> damageRoll [
	^ damageRoll
]

{ #category : 'descriptions' }
CIWeaponGeneration >> damageRollDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #damageRoll;
		label: 'Weapon damage fraction';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIWeaponGeneration >> initializeDamageRoll: fraction talent: talentDefinition [
	damageRoll := fraction.
	talent := talentDefinition.
	^ self
]

{ #category : 'accessing' }
CIWeaponGeneration >> talent [
	^ talent ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponGeneration >> talentDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #talent;
		label: 'Rolled talent';
		classes: {CIItemTalent};
		reference: (MAStringDescription new
				accessor: #displayName;
				yourself) asContainer;
		priority: 20;
		beReadOnly;
		yourself
]
