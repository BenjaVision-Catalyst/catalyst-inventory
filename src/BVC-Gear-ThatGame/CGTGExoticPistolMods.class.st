Class {
	#name : 'CGTGExoticPistolMods',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Weapons'
}

{ #category : 'definitions' }
CGTGExoticPistolMods >> busyLittleBeeFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Busy Little Bee Factory Magazine';
		addFixed: #reloadSpeed magnitude: 0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> busyLittleBeeFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Busy Little Bee Factory Muzzle';
		addFixed: #stability magnitude: 0.1;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> busyLittleBeeFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Busy Little Bee Factory Optic';
		addFixed: #optimalRangeBonus magnitude: 0.25;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> busyLittleBeeFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Busy Little Bee Factory Underbarrel';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> libertyFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Liberty Factory Magazine';
		addFixed: #weaponHandling magnitude: 0.15;
		addGameplayRule: #attachmentWeaponHandlingRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> libertyFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Liberty Factory Muzzle';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> libertyFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Liberty Factory Optic';
		addFixed: #headshotDamage magnitude: 0.05;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> libertyFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Liberty Factory Underbarrel';
		addFixed: #rateOfFireBonus magnitude: 0.15;
		addGameplayRule: #attachmentRateOfFireRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> mosquitoFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Mosquito Factory Magazine';
		addFixed: #reloadSpeed magnitude: 0.15;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> mosquitoFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Mosquito Factory Muzzle';
		addFixed: #accuracy magnitude: 0.15;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> regulusFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Regulus Factory Magazine';
		addFixed: #reloadSpeed magnitude: 0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> regulusFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Regulus Factory Muzzle';
		addFixed: #accuracy magnitude: 0.2;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> tempestFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Tempest Factory Magazine';
		addFixed: #stability magnitude: 0.5;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> tempestFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Tempest Factory Muzzle';
		addFixed: #criticalHitChance magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> whiplashFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Whiplash Factory Magazine';
		addFixed: #criticalHitChance magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> whiplashFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Whiplash Factory Optic';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolMods >> whiplashFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Whiplash Factory Underbarrel';
		addFixed: #swapSpeed magnitude: 0.5;
		addGameplayRule: #attachmentSwapSpeedRule;
		yourself
]
