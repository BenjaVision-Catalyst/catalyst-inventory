Class {
	#name : 'CGTGYaahlGear',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named gear' }
CGTGYaahlGear >> theHollowMan [
	<itemDefinition>
	| piece |
	piece := self
			named: 'The Hollow Man'
			type: #mask
			brand: #yaahlGear.
	self addArmourCoreTo: piece.
	piece addPresetMinor: #healthDamage magnitude: 0.14.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableHealthDamageRule.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'brand sets' }
CGTGYaahlGear >> yaahlGear [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Yaahl Gear'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.1 to: #hazardProtection}
			pvp: {CGSetStatSpec flat: 0.2 to: #hazardProtection};
		bonusAt: 2
			pve: {CGSetStatSpec
						groupBonus: 0.1
						to: #weaponDamage
						group: #weaponDamageGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.08
						to: #weaponDamage
						group: #weaponDamageGroup};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.4 to: #pulseResistance}
			pvp: {CGSetStatSpec flat: 0.5 to: #pulseResistance};
		yourself
]
