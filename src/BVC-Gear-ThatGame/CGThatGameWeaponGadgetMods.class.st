"
Authors ThatGame weapon-gadget modifications.
"
Class {
	#name : 'CGThatGameWeaponGadgetMods',
	#superclass : 'CGThatGameWeaponMods',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapon mods' }
CGThatGameWeaponGadgetMods >> compactCoupledLaserPointer [
	<modDefinition>
	^ self weaponMod
		type: #weaponGadgetMod;
		label: 'Compact Coupled Laser Pointer';
		addFixed: #headshotDamage magnitude: 0.1;
		addGameplayRule: #attachmentHeadshotDamageRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameWeaponGadgetMods >> compactCoupledSmallLaserPointer [
	<modDefinition>
	^ self weaponMod
		type: #weaponGadgetMod;
		label: 'Compact Coupled Small  / Laser Pointer';
		addFixed: #criticalHitChance magnitude: 0.1;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		yourself
]

{ #category : 'weapon mods' }
CGThatGameWeaponGadgetMods >> pistolFlashlight [
	<modDefinition>
	^ self weaponMod
		type: #weaponGadgetMod;
		label: 'Pistol Flashlight';
		yourself
]
