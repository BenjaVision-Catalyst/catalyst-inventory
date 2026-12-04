"
Declares the common attributes and gameplay defaults shared by ThatGame base weapon types.
"
Class {
	#name : 'CGTGBaseWeapons',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'weapon type' }
CGTGBaseWeapons >> baseWeaponType [
	^ CGItemTypeSpec new
		typeClass: CGWeaponType;
		addMajor: #weaponDamageBonus maximum: 0.15;
		addMinorPool: #weaponMinorAttributes
			maximums: CGTGAttributes weaponMinorMaximums
			excludingMajor: true;
		expertisePerLevel: 0.01
			cap: 30
			requiringUse: 10;
		addItemRule: #weaponDamageBonusRule;
		addItemRule: #weaponExpertiseRule;
		addItemRule: #gearArmourRegenerationRule;
		addItemRule: #gearExplosiveResistanceRule;
		addItemRule: #gearHazardProtectionRule;
		addItemRule: #gearHealthRule;
		addItemRule: #gearGadgetRepairBonusRule;
		addItemRule: #gearGadgetDamageBonusRule;
		addItemRule: #gearGadgetHasteRule;
		addItemRule: #gearStatusEffectsRule;
		yourself
]
