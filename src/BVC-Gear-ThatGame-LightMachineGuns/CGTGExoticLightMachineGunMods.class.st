"
Authors the locked factory attachments for Exotic Light Machine Guns.
"
Class {
	#name : 'CGTGExoticLightMachineGunMods',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-LightMachineGuns',
	#package : 'BVC-Gear-ThatGame-LightMachineGuns'
}

{ #category : 'definitions' }
CGTGExoticLightMachineGunMods >> bluescreenFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Bluescreen Factory Magazine';
		addFixed: #weaponHandling magnitude: 0.15;
		addGameplayRule: #attachmentWeaponHandlingRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticLightMachineGunMods >> bluescreenFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Bluescreen Factory Muzzle';
		addFixed: #rateOfFireBonus magnitude: 0.2;
		addGameplayRule: #attachmentRateOfFireRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticLightMachineGunMods >> bluescreenFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Bluescreen Factory Optic';
		addFixed: #reloadSpeed magnitude: 0.2;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticLightMachineGunMods >> bluescreenFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Bluescreen Factory Underbarrel';
		addFixed: #stability magnitude: 0.1;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticLightMachineGunMods >> bulletKingFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Mag of Holding';
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticLightMachineGunMods >> bulletKingFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Bullet King Factory Muzzle';
		addFixed: #criticalHitChance magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticLightMachineGunMods >> bulletKingFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Bullet King Factory Underbarrel';
		addFixed: #stability magnitude: 0.2;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticLightMachineGunMods >> ironLungFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Iron Lung Factory Magazine';
		addFixed: #magazineCapacity magnitude: 35;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticLightMachineGunMods >> ironLungFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Iron Lung Factory Optic';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticLightMachineGunMods >> ironLungFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Iron Lung Factory Underbarrel';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticLightMachineGunMods >> pakhanFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Pakhan Factory Magazine';
		addFixed: #magazineCapacity magnitude: 20;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticLightMachineGunMods >> pakhanFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Pakhan Factory Muzzle';
		addFixed: #criticalHitChance magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticLightMachineGunMods >> pakhanFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Pakhan Factory Optic';
		addFixed: #weaponDamageBonus magnitude: 0.15;
		addGameplayRule: #weaponDamageBonusRule;
		yourself
]

{ #category : 'factory attachments' }
CGTGExoticLightMachineGunMods >> pakhanFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Pakhan Factory Underbarrel';
		addFixed: #reloadSpeed magnitude: 0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticLightMachineGunMods >> pestilenceFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Pestilence Factory Magazine';
		addFixed: #rateOfFireBonus magnitude: 0.1;
		addGameplayRule: #attachmentRateOfFireRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticLightMachineGunMods >> pestilenceFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Pestilence Factory Muzzle';
		addFixed: #accuracy magnitude: 0.1;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticLightMachineGunMods >> pestilenceFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Pestilence Factory Underbarrel';
		addFixed: #stability magnitude: 0.1;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]
