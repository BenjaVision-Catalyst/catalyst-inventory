"
Declares the common attributes and gameplay defaults shared by ThatGame base weapon types.
"
Class {
	#name : 'CGTGBaseWeapons',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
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
		yourself
]
