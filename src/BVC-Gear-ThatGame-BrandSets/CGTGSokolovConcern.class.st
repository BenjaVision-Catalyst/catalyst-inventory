Class {
	#name : 'CGTGSokolovConcern',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named gear' }
CGTGSokolovConcern >> firmHandshake [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Firm Handshake'
			type: #gloves
			brand: #sokolovConcern.
	self addWeaponDamageCoreTo: piece.
	piece addPresetMinor: #statusEffects magnitude: 0.16.
	self addBasicMinorTo: piece excluding: #statusEffects.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'brand sets' }
CGTGSokolovConcern >> sokolovConcern [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Sokolov Concern'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 1 with: (self weaponDamage: 0.12 for: #submachineGun);
		bonusAt: 2 with: {CGSetStatSpec flat: 0.13 to: #criticalHitDamage};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.08 to: #criticalHitChance};
		yourself
]
