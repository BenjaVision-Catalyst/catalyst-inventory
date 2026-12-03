"
Authors ThatGame underbarrel and side-mount modifications.
"
Class {
	#name : 'CGTGUnderbarrelMods',
	#superclass : 'CGTGWeaponMods',
	#category : 'BVC-Gear-ThatGame-Modifications',
	#package : 'BVC-Gear-ThatGame-Modifications'
}

{ #category : 'weapon mods' }
CGTGUnderbarrelMods >> angledGrip [
	<modDefinition>
	^ self weaponMod
		type: #longOrShortUnderbarrelMod;
		label: 'Angled Grip';
		addFixed: #stability magnitude: 0.3;
		addGameplayRule: #attachmentStabilityRule;
		lootFrom: #(lootEastMallSideMissionWaterSourceBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGUnderbarrelMods >> handstop [
	<modDefinition>
	^ self weaponMod
		type: #longUnderbarrelRailMod;
		label: 'Handstop';
		addFixed: #reloadSpeed magnitude: 0.14;
		addGameplayRule: #attachmentReloadSpeedRule;
		lootFrom: #(lootDowntownEastSideMissionOdeaRetailStoreBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGUnderbarrelMods >> laserPointer [
	<modDefinition>
	^ self weaponMod
		type: #underbarrelOrSideMountMod;
		label: 'Laser Pointer';
		addFixed: #criticalHitChance magnitude: 0.05;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		lootFrom: #(lootConstitutionHallSideMissionTrueSonsBroadcastOutpostBlueprint);
		yourself
]

{ #category : 'weapon mods' }
CGTGUnderbarrelMods >> shortGrip [
	<modDefinition>
	^ self weaponMod
		type: #longUnderbarrelRailMod;
		label: 'Short Grip';
		addFixed: #criticalHitDamage magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		lootFrom: #(lootWhiteHouseStoryProgression);
		yourself
]

{ #category : 'weapon mods' }
CGTGUnderbarrelMods >> verticalGrip [
	<modDefinition>
	^ self weaponMod
		type: #longOrShortUnderbarrelMod;
		label: 'Vertical Grip';
		addFixed: #accuracy magnitude: 0.3;
		addGameplayRule: #attachmentAccuracyRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]
