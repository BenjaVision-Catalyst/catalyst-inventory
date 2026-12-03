Class {
	#name : 'CGTGExoticMarksmanRifleMods',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-MarksmanRifles',
	#package : 'BVC-Gear-ThatGame-MarksmanRifles'
}

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> dreadEdictFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Dread Edict Factory Magazine';
		addFixed: #weaponHandling magnitude: 0.15;
		addGameplayRule: #attachmentWeaponHandlingRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> dreadEdictFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Dread Edict Factory Muzzle';
		addFixed: #criticalHitChance magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> dreadEdictFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Dread Edict Factory Optic';
		addFixed: #headshotDamage magnitude: 0.4;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> dreadEdictFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Dread Edict Factory Underbarrel';
		addFixed: #stability magnitude: 0.1;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> mantisFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Mantis Factory Magazine';
		addFixed: #reloadSpeed magnitude: 0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> mantisFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Mantis Factory Muzzle';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> mantisFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Mantis Factory Optic';
		addFixed: #headshotDamage magnitude: 0.4;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> mantisFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Mantis Factory Underbarrel';
		addFixed: #stability magnitude: 0.1;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> nemesisFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Nemesis Factory Magazine';
		addFixed: #reloadSpeed magnitude: 0.1;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> nemesisFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Nemesis Factory Muzzle';
		addFixed: #criticalHitDamage magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> nemesisFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Nemesis Factory Optic';
		addFixed: #headshotDamage magnitude: 0.45;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> nemesisFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Nemesis Factory Underbarrel';
		addFixed: #weaponHandling magnitude: 0.05;
		addGameplayRule: #attachmentWeaponHandlingRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> sacrumImperiumFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Sacrum Imperium Factory Magazine';
		addFixed: #headshotDamage magnitude: 0.1;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> sacrumImperiumFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Sacrum Imperium Factory Muzzle';
		addFixed: #optimalRangeBonus magnitude: 0.2;
		addGameplayRule: #attachmentRangeRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> sacrumImperiumFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Sacrum Imperium Factory Optic';
		addFixed: #headshotDamage magnitude: 0.2;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> sacrumImperiumFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Sacrum Imperium Factory Underbarrel';
		addFixed: #stability magnitude: 0.2;
		addGameplayRule: #attachmentStabilityRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> shroudFactoryMagazine [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMagazineType)
		label: 'Shroud Factory Magazine';
		addFixed: #reloadSpeed magnitude: 0.25;
		addGameplayRule: #attachmentReloadSpeedRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> shroudFactoryMuzzle [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedMuzzleType)
		label: 'Shroud Factory Muzzle';
		addFixed: #headshotDamage magnitude: 0.2;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> shroudFactoryOptic [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedOpticType)
		label: 'Shroud Factory Optic';
		addFixed: #headshotDamage magnitude: 0.25;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleMods >> shroudFactoryUnderbarrel [
	<modDefinition>
	^ (self factoryAttachmentOfType: #fixedUnderbarrelType)
		label: 'Shroud Factory Underbarrel';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]
