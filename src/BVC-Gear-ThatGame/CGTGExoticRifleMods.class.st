Class {
	#name : 'CGTGExoticRifleMods',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Weapons'
}

{ #category : 'definitions' }
CGTGExoticRifleMods >> binaryFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Binary Trigger Factory Magazine';
		addFixed: #reloadSpeed magnitude: 0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> binaryFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Binary Trigger Factory Muzzle';
		addFixed: #stability magnitude: 0.15;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> binaryFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Binary Trigger Factory Optic';
		addFixed: #accuracy magnitude: 0.15;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> binaryFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Binary Trigger Factory Underbarrel';
		addFixed: #weaponHandling magnitude: 0.15;
		addGameplayRule: #attachmentWeaponHandlingRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> bittersweetFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Bittersweet Factory Magazine';
		addFixed: #magazineCapacity magnitude: 10;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> bittersweetFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Bittersweet Factory Optic';
		addFixed: #headshotDamage magnitude: 0.05;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> bittersweetFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Bittersweet Factory Underbarrel';
		addFixed: #headshotDamage magnitude: 0.05;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> diamondbackFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Diamondback Factory Magazine';
		addFixed: #reloadSpeed magnitude: 0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> diamondbackFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Diamondback Factory Muzzle';
		addFixed: #criticalHitDamage magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> diamondbackFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Diamondback Factory Optic';
		addFixed: #accuracy magnitude: 0.1;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> diamondbackFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Diamondback Factory Underbarrel';
		addFixed: #stability magnitude: 0.1;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> doctorHomeFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Doctor Home Factory Magazine';
		addFixed: #reloadSpeed magnitude: 0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> doctorHomeFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Doctor Home Factory Muzzle';
		addFixed: #stability magnitude: 0.1;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> doctorHomeFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Doctor Home Factory Optic';
		addFixed: #accuracy magnitude: 0.1;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> doctorHomeFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Doctor Home Factory Underbarrel';
		addFixed: #weaponHandling magnitude: 0.1;
		addGameplayRule: #attachmentWeaponHandlingRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> theRavenousFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'The Ravenous Factory Magazine';
		addFixed: #reloadSpeed magnitude: 0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> theRavenousFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'The Ravenous Factory Muzzle';
		addFixed: #stability magnitude: 0.1;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> theRavenousFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'The Ravenous Factory Optic';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> theRavenousFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'The Ravenous Factory Underbarrel';
		addFixed: #criticalHitDamage magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> vindicatorFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Vindicator Factory Magazine';
		addFixed: #magazineCapacity magnitude: 5;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> vindicatorFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Vindicator Factory Muzzle';
		addFixed: #optimalRangeBonus magnitude: 0.1;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> vindicatorFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Vindicator Factory Optic';
		addFixed: #accuracy magnitude: 0.15;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleMods >> vindicatorFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Vindicator Factory Underbarrel';
		addFixed: #stability magnitude: 0.15;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]
