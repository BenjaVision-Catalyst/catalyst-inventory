"
Declares named gloves and their distinctive attribute layouts.
"
Class {
	#name : 'CGTGNamedGloves',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'named gear' }
CGTGNamedGloves >> contractorsGloves [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Contractor’s Gloves'
			type: #gloves
			brand: #petrovDefense.
	self addWeaponDamageCoreTo: piece.
	piece addPresetMinor: #damageToArmour magnitude: 0.08.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableDamageToArmourRule.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named gear' }
CGTGNamedGloves >> deathgrips [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Deathgrips'
			type: #gloves
			brand: #tactical511.
	self addArmourCoreTo: piece.
	piece addPresetMinor: #armourOnKill magnitude: 0.1.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableArmourOnKillRule.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'named gear' }
CGTGNamedGloves >> eaglesGrasp [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Eagles Grasp'
			type: #gloves
			brand: #zwiadowka.
	self addWeaponDamageCoreTo: piece.
	piece addPresetMinor: #weaponHandling magnitude: 0.15.
	self addBasicMinorTo: piece excluding: #weaponHandling.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named gear' }
CGTGNamedGloves >> firmHandshake [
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

{ #category : 'named gear' }
CGTGNamedGloves >> motherlyLove [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Motherly Love'
			type: #gloves
			brand: #alpsSummit.
	self addUtilityCoreTo: piece.
	piece addPresetMinor: #gadgetHealthBonus magnitude: 0.25.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableGadgetHealthRule.
	^ piece
		lootFrom: #(lootCraftingRewards);
		yourself
]
