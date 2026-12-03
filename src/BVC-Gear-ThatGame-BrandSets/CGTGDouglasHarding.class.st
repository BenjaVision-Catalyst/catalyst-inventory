Class {
	#name : 'CGTGDouglasHarding',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'brand sets' }
CGTGDouglasHarding >> douglasHarding [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Douglas & Harding'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 1 with: (self weaponDamage: 0.24 for: #pistol);
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 0.2
						to: #gadgetHealth
						group: #gadgetDurabilityGroup};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.5 to: #accuracy};
		yourself
]

{ #category : 'named gear' }
CGTGDouglasHarding >> punchDrunk [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Punch Drunk'
			type: #mask
			brand: #douglasHarding.
	self addWeaponDamageCoreTo: piece.
	piece addPresetMinor: #headshotDamage magnitude: 0.2.
	self addBasicMinorTo: piece excluding: #headshotDamage.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]
