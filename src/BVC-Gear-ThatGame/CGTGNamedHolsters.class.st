"
Declares the named holsters and their individual equipment layouts.
"
Class {
	#name : 'CGTGNamedHolsters',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'named holsters' }
CGTGNamedHolsters >> ammoDump [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Ammo Dump'
			type: #holster
			brand: #badgerTuff.
	self addArmourCoreTo: piece.
	piece addPresetMinor: #ammoCapacityBonus magnitude: 0.1.
	self addBasicMinorTo: piece excluding: nil.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableAmmoCapacityRule.
	^ piece
]

{ #category : 'named holsters' }
CGTGNamedHolsters >> clawsOut [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Claws Out'
			type: #holster
			brand: #wyvernWear.
	self addUtilityCoreTo: piece.
	piece addPresetMinor: #meleeDamageBonus magnitude: 5.
	self addBasicMinorTo: piece excluding: nil.
	piece addPresetMinor: #pistolDamageBonus magnitude: 0.11.
	piece addGameplayRule: #wearableMeleeDamageRule.
	piece addGameplayRule: #wearablePistolDamageRule.
	^ piece
]

{ #category : 'named holsters' }
CGTGNamedHolsters >> forge [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Forge'
			type: #holster
			brand: #richterKaiser.
	self addUtilityCoreTo: piece.
	piece addPresetMinor: #shieldHealthBonus magnitude: 0.5.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableShieldHealthRule.
	^ piece
]

{ #category : 'named holsters' }
CGTGNamedHolsters >> picarosHolster [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Picaros Holster'
			type: #holster
			brand: #brazosDeArcabuz.
	self addArmourCoreTo: piece.
	piece addPresetMinor: #weaponDamageBonus magnitude: 0.1.
	self addBasicMinorTo: piece excluding: nil.
	^ piece
]

{ #category : 'named holsters' }
CGTGNamedHolsters >> salvo [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Salvo'
			type: #holster
			brand: #unitAlloys.
	self addWeaponDamageCoreTo: piece.
	piece addPresetMinor: #rateOfFireBonus magnitude: 0.05.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableRateOfFireRule.
	^ piece
]

{ #category : 'named holsters' }
CGTGNamedHolsters >> spotOn [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Spot-On'
			type: #holster
			brand: #urbanLookout.
	self addWeaponDamageCoreTo: piece.
	piece addPresetMinor: #accuracy magnitude: 0.38.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableAccuracyRule.
	^ piece
]
