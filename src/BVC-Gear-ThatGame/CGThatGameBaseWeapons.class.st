"
Declares the common attributes and gameplay defaults shared by ThatGame base weapon types.
"
Class {
	#name : 'CGThatGameBaseWeapons',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapon type' }
CGThatGameBaseWeapons >> baseWeaponType [
	^ CGItemTypeSpec new
		typeClass: CGWeaponType;
		addMajor: #weaponDamageBonus maximum: 0.15;
		addMinorPool: #weaponMinorAttributes
			maximums: CGThatGameAttributes weaponMinorMaximums
			excludingMajor: true;
		addItemRule: #weaponDamageBonusRule;
		yourself
]
