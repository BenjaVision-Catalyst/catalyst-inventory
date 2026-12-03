Class {
	#name : 'CGTGOverlordArmaments',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named gear' }
CGTGOverlordArmaments >> foxsPrayer [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Fox’s Prayer'
			type: #kneepads
			brand: #overlordArmaments.
	self addWeaponDamageCoreTo: piece.
	piece addPresetMinor: #damageToTargetsOutOfCover magnitude: 0.08.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableOutOfCoverDamageRule.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'brand sets' }
CGTGOverlordArmaments >> overlordArmaments [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Overlord Armaments'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 1
			pve: (self weaponDamage: 0.12 for: #rifle)
			pvp: (self weaponDamage: 0.08 for: #rifle);
		bonusAt: 2 with: {CGSetStatSpec flat: 0.3 to: #accuracy};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.3 to: #weaponHandling};
		yourself
]
