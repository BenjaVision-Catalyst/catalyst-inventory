Class {
	#name : 'CGTGSignatureWeapons',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'catalog definitions' }
CGTGSignatureWeapons >> crossbow [
	<itemDefinition>
	^ self signatureWeaponNamed: 'Crossbow' requires: #survivalist
]

{ #category : 'catalog definitions' }
CGTGSignatureWeapons >> k8JetStreamFlamethrower [
	<itemDefinition>
	^ self signatureWeaponNamed: 'K8-JetStream Flamethrower' requires: #firewall
]

{ #category : 'catalog definitions' }
CGTGSignatureWeapons >> m32a1GrenadeLauncher [
	<itemDefinition>
	^ self
		signatureWeaponNamed: 'M32A1 Multi-shot Grenade Launcher'
		requires: #demolitionist
]

{ #category : 'catalog definitions' }
CGTGSignatureWeapons >> minigun [
	<itemDefinition>
	^ self signatureWeaponNamed: 'Minigun' requires: #gunner
]

{ #category : 'catalog definitions' }
CGTGSignatureWeapons >> p017Launcher [
	<itemDefinition>
	^ self signatureWeaponNamed: 'P-017 Launcher' requires: #technician
]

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

{ #category : 'catalog definitions' }
CGTGSignatureWeapons >> tac50Rifle [
	<itemDefinition>
	^ self signatureWeaponNamed: 'TAC-50 C Rifle' requires: #sharpshooter
]
