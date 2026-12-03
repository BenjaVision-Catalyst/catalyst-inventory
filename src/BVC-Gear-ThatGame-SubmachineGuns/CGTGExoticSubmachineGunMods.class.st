Class {
	#name : 'CGTGExoticSubmachineGunMods',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-SubmachineGuns',
	#package : 'BVC-Gear-ThatGame-SubmachineGuns'
}

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> backfireFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Backfire Factory Magazine';
		addFixed: #magazineCapacity magnitude: 20;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> backfireFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Backfire Factory Muzzle';
		addFixed: #criticalHitDamage magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> backfireFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Backfire Factory Optic';
		addFixed: #criticalHitChance magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> backfireFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Backfire Factory Underbarrel';
		addFixed: #stability magnitude: 0.1;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> chatterboxFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'The Chatterbox Factory Magazine';
		addFixed: #magazineCapacity magnitude: 10;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> chatterboxFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'The Chatterbox Factory Muzzle';
		addFixed: #criticalHitDamage magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> chatterboxFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'The Chatterbox Factory Optic';
		addFixed: #criticalHitChance magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> chatterboxFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'The Chatterbox Factory Underbarrel';
		addFixed: #weaponHandling magnitude: 0.1;
		addGameplayRule: #attachmentWeaponHandlingRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> ladyDeathFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Lady Death Factory Magazine';
		addFixed: #reloadSpeed magnitude: 0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> ladyDeathFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Lady Death Factory Muzzle';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> ladyDeathFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Lady Death Factory Optic';
		addFixed: #criticalHitChance magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> ladyDeathFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Lady Death Factory Underbarrel';
		addFixed: #meleeDamageBonus magnitude: 5;
		addGameplayRule: #attachmentMeleeDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> ouroborosFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Ouroboros Factory Magazine';
		addFixed: #reloadSpeed magnitude: 0.25;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> ouroborosFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Ouroboros Factory Muzzle';
		addFixed: #rateOfFireBonus magnitude: 0.1;
		addGameplayRule: #attachmentRateOfFireRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> ouroborosFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Ouroboros Factory Optic';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> ouroborosFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Ouroboros Factory Underbarrel';
		addFixed: #criticalHitChance magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> oxpeckerFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Oxpecker Factory Muzzle';
		addFixed: #magazineCapacity magnitude: 10;
		addGameplayRule: #attachmentMagazineCapacityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> oxpeckerFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Oxpecker Factory Optic';
		addFixed: #optimalRangeBonus magnitude: 0.5;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunMods >> oxpeckerFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Oxpecker Factory Underbarrel';
		addFixed: #criticalHitChance magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]
