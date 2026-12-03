Class {
	#name : 'CGTGSignatureWeapons',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'catalog definitions' }
CGTGSignatureWeapons >> signatureWeapon [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGSignatureWeaponType;
		label: 'Signature Weapon';
		expertisePerLevel: 0.01
			cap: 30
			requiringUse: 10;
		addItemRule: #weaponExpertiseRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSignatureWeapons >> signatureWeaponNamed: aLabel requires: aName [
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: aLabel;
		comment: 'A signature weapon supplied by its specialization.';
		type: #signatureWeapon;
		requiredSpecialization: aName;
		withoutTalents;
		yourself
]
