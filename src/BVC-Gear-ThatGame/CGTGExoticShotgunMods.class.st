Class {
	#name : 'CGTGExoticShotgunMods',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Weapons'
}

{ #category : 'definitions' }
CGTGExoticShotgunMods >> lullabyFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Lullaby Factory Magazine';
		addFixed: #reloadSpeed magnitude: 0.15;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotgunMods >> overlordFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Overlord Factory Magazine';
		addFixed: #reloadSpeed magnitude: 0.15;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotgunMods >> overlordFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Overlord Factory Optic';
		addFixed: #criticalHitDamage magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotgunMods >> overlordFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Overlord Factory Underbarrel';
		addFixed: #stability magnitude: 0.2;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotgunMods >> sandmanFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Sandman Factory Optic';
		addFixed: #accuracy magnitude: 0.15;
		addGameplayRule: #attachmentAccuracyRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotgunMods >> sandmanFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Sandman Factory Underbarrel';
		addFixed: #optimalRangeBonus magnitude: 0.25;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotgunMods >> scorpioFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Scorpio Factory Magazine';
		addFixed: #reloadSpeed magnitude: 0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotgunMods >> scorpioFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Scorpio Factory Muzzle';
		addFixed: #stability magnitude: 0.1;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotgunMods >> scorpioFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Scorpio Factory Optic';
		addFixed: #criticalHitChance magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotgunMods >> scorpioFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Scorpio Factory Underbarrel';
		addFixed: #weaponHandling magnitude: 0.1;
		addGameplayRule: #attachmentWeaponHandlingRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotgunMods >> sweetDreamsFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Sweet Dreams Factory Muzzle';
		addFixed: #reloadSpeed magnitude: 0.15;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]
