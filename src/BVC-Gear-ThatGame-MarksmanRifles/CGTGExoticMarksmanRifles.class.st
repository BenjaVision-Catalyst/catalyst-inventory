Class {
	#name : 'CGTGExoticMarksmanRifles',
	#superclass : 'CGTGExoticWeapons',
	#category : 'BVC-Gear-ThatGame-MarksmanRifles',
	#package : 'BVC-Gear-ThatGame-MarksmanRifles'
}

{ #category : 'definitions' }
CGTGExoticMarksmanRifles >> dreadEdict [
	<itemDefinition>
	^ (self exoticWeaponOfType: #marksmanRifle)
		label: 'Dread Edict';
		comment: 'An Exotic marksman rifle that builds damage with hits and converts its stacks to temporary armor on reload.';
		addFixed: #weaponDamage magnitude: 156662.5;
		addFixed: #rateOfFire magnitude: 260;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.48;
		addFixed: #optimalRange magnitude: 50;
		addTalent: #fullStop;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #dreadEdictFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #dreadEdictFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #dreadEdictFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #dreadEdictFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches lootSeason9RewardTrack);
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifles >> mantis [
	<itemDefinition>
	^ (self exoticWeaponOfType: #marksmanRifle)
		label: 'Mantis';
		comment: 'An Exotic marksman rifle that shows enemy attention while scoped and rewards precision hits against enemies focused elsewhere.';
		addFixed: #weaponDamage magnitude: 409357;
		addFixed: #rateOfFire magnitude: 60;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 3.9;
		addFixed: #optimalRange magnitude: 60;
		addTalent: #inPlainSight;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #mantisFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #mantisFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #mantisFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #mantisFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches lootSeason2RewardTrack);
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifles >> nemesis [
	<itemDefinition>
	^ (self exoticWeaponOfType: #marksmanRifle)
		label: 'Nemesis';
		comment: 'An Exotic marksman rifle whose shot damage depends on its charge when the trigger is released.';
		addFixed: #weaponDamage magnitude: 940240;
		addFixed: #rateOfFire magnitude: 50;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 2.78;
		addFixed: #optimalRange magnitude: 60;
		addTalent: #electromagneticAccelerator;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #nemesisFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #nemesisFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #nemesisFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #nemesisFactoryUnderbarrel;
		lootFrom: #(lootInvadedStrongholdsQuestline);
		lootFrom: #lootTargetedLoot
			requiringBlueprint: true
			chance: nil;
		lootFrom: #lootExoticCaches
			requiringBlueprint: true
			chance: nil;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifles >> sacrumImperium [
	<itemDefinition>
	^ (self exoticWeaponOfType: #marksmanRifle)
		label: 'Sacrum Imperium';
		comment: 'An Exotic marksman rifle that tags enemies while scoped and spreads Burn and slow on a marked headshot defeat.';
		addFixed: #weaponDamage magnitude: 206425;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 3.6;
		addFixed: #optimalRange magnitude: 50;
		addTalent: #theTrap;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #sacrumImperiumFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #sacrumImperiumFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #sacrumImperiumFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #sacrumImperiumFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches lootSeason11RewardTrack);
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifles >> shroud [
	<itemDefinition>
	^ (self exoticWeaponOfType: #marksmanRifle)
		label: 'Shroud';
		comment: 'An Exotic marksman rifle that amplifies damage against the highest-priority enemies currently in combat.';
		addFixed: #weaponDamage magnitude: 412516;
		addFixed: #rateOfFire magnitude: 55;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 3.316666667;
		addFixed: #optimalRange magnitude: 50;
		addTalent: #highPriorityTarget;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #shroudFactoryOptic;
		addFactorySocket: 'Fixed Magazine'
			interface: #fixedMagazine
			mod: #shroudFactoryMagazine;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #shroudFactoryMuzzle;
		addFactorySocket: 'Fixed Underbarrel'
			interface: #fixedUnderbarrel
			mod: #shroudFactoryUnderbarrel;
		lootFrom: #(lootTargetedLoot lootExoticCaches lootYear7Season2RewardTrack);
		yourself
]
