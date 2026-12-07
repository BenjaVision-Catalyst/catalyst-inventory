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

{ #category : 'catalog building' }
CGTGSignatureWeapons >> signatureWeaponNamed: aLabel requires: aName profile: aProfile modelAsset: aPath [
	^ CGItemSpec new
		itemClass: CGSignatureWeapon;
		label: aLabel;
		comment: 'A signature weapon supplied by its specialization.';
		type: #signatureWeapon;
		requiredSpecialization: aName;
		withoutTalents;
		addFixed: #weaponDamage magnitude: aProfile damagePerAmmoUnit;
		addFixed: #rateOfFire magnitude: aProfile rateOfFire;
		addFixed: #reloadTime magnitude: aProfile reloadTime;
		addFixed: #magazineCapacity magnitude: aProfile magazineCapacity;
		configure: [ :weapon | 
			weapon
				profile: aProfile;
				modelAssetPath: aPath ];
		yourself
]
