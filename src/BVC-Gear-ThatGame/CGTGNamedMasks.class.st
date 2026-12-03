"
Declares named masks and their distinctive attribute and socket layouts.
"
Class {
	#name : 'CGTGNamedMasks',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'named gear' }
CGTGNamedMasks >> chillOut [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Chill Out'
			type: #mask
			brand: #gilaGuard.
	self addArmourCoreTo: piece.
	self addBasicMinorTo: piece excluding: nil.
	piece addSocket: CGTGGearMods socket.
	^ piece
		lootFrom: #(lootSpecialEventHoarder);
		yourself
]

{ #category : 'named gear' }
CGTGNamedMasks >> nightwatcher [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Nightwatcher'
			type: #mask
			brand: #gilaGuard.
	self addArmourCoreTo: piece.
	piece addPresetMinor: #scannerPulseHaste magnitude: 1.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableScannerHasteRule.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named gear' }
CGTGNamedMasks >> punchDrunk [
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

{ #category : 'named gear' }
CGTGNamedMasks >> theHollowMan [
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

{ #category : 'named gear' }
CGTGNamedMasks >> visionario [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Visionario'
			type: #mask
			brand: #legatus.
	self addWeaponDamageCoreTo: piece.
	piece addPresetMinor: #optimalRangeBonus magnitude: 0.5.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableOptimalRangeRule.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]
