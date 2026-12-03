"
Authors ThatGame weapon-gadget modifications.
"
Class {
	#name : 'CGTGWeaponGadgetMods',
	#superclass : 'CGTGWeaponMods',
	#category : 'BVC-Gear-ThatGame-Modifications',
	#package : 'BVC-Gear-ThatGame-Modifications'
}

{ #category : 'weapon mods' }
CGTGWeaponGadgetMods >> compactCoupledLaserPointer [
	<modDefinition>
	^ self weaponMod
		type: #weaponGadgetMod;
		label: 'Compact Coupled Laser Pointer';
		addFixed: #headshotDamage magnitude: 0.1;
		addGameplayRule: #attachmentHeadshotDamageRule;
		lootFrom: #(lootWeaponModBlueprintPool);
		yourself
]

{ #category : 'weapon mods' }
CGTGWeaponGadgetMods >> compactCoupledSmallLaserPointer [
	<modDefinition>
	^ self weaponMod
		type: #weaponGadgetMod;
		label: 'Compact Coupled Small  / Laser Pointer';
		addFixed: #criticalHitChance magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		lootFrom: #(lootWhiteHouseStoryProgression);
		yourself
]

{ #category : 'weapon mods' }
CGTGWeaponGadgetMods >> pistolFlashlight [
	<modDefinition>
	^ self weaponMod
		type: #weaponGadgetMod;
		label: 'Pistol Flashlight';
		lootFrom: #(lootUndergroundTank);
		yourself
]
