"
Authors the locked factory attachments for Exotic Assault Rifles.
"
Class {
	#name : 'CGTGExoticAssaultRifleMods',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> caduceusFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Caduceus (PTS) Factory Magazine';
		addFixed: #magazineCapacity magnitude: 20;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> caduceusFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Caduceus (PTS) Factory Muzzle';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> caduceusFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Caduceus (PTS) Factory Optic';
		addFixed: #criticalHitChance magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> caduceusFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Caduceus (PTS) Factory Underbarrel';
		addFixed: #criticalHitDamage magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> capacitorFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Capacitor Factory Magazine';
		addFixed: #magazineCapacity magnitude: 11;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> capacitorFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Capacitor Factory Muzzle';
		addFixed: #criticalHitDamage magnitude: 0.2;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> capacitorFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Capacitor Factory Optic';
		addFixed: #criticalHitChance magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> capacitorFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Capacitor Factory Underbarrel';
		addFixed: #weaponHandling magnitude: 0.1;
		addGameplayRule: #attachmentWeaponHandlingRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> chameleonFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Chameleon Factory Magazine';
		addFixed: #magazineCapacity magnitude: 20;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> chameleonFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Chameleon Factory Muzzle';
		addFixed: #accuracy magnitude: 0.2;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> chameleonFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Chameleon Factory Optic';
		addFixed: #criticalHitChance magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> chameleonFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Chameleon Factory Underbarrel';
		addFixed: #stability magnitude: 0.1;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'authoring' }
CGTGExoticAssaultRifleMods >> factoryAttachmentOfType: aTypeName [
	^ CGItemSpec new
		itemClass: CGMod;
		type: aTypeName;
		configure: [ :attachment | attachment reusable: false ];
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> stElmosEngineFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'St. Elmo''s Engine Factory Magazine';
		addFixed: #magazineCapacity magnitude: 30;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> stElmosEngineFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'St. Elmo''s Engine Factory Muzzle';
		addFixed: #criticalHitChance magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> stElmosEngineFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'St. Elmo''s Engine Factory Optic';
		addFixed: #criticalHitDamage magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticAssaultRifleMods >> stElmosEngineFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'St. Elmo''s Engine Factory Underbarrel';
		addFixed: #weaponHandling magnitude: 0.1;
		addGameplayRule: #attachmentWeaponHandlingRule;
		yourself
]
