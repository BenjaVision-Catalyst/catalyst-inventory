"
Declares named kneepads and their distinctive attribute and talent layouts.
"
Class {
	#name : 'CGTGNamedKneepads',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'named gear' }
CGTGNamedKneepads >> cloak [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Cloak'
			type: #kneepads
			brand: #imminenceArmaments.
	self addPresetWeaponDamageCoreTo: piece.
	piece addPresetMinor: #reducedThreat magnitude: 0.5.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableReducedThreatRule.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named gear' }
CGTGNamedKneepads >> emperorsGuard [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Emperor’s Guard'
			type: #kneepads
			brand: #murakamiIndustries.
	self addUtilityCoreTo: piece.
	piece addPresetMinor: #armourRegenerationRate magnitude: 0.01.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableArmourRegenerationRateRule.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'named gear' }
CGTGNamedKneepads >> foxsPrayer [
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

{ #category : 'named gear' }
CGTGNamedKneepads >> grease [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Grease'
			type: #kneepads
			brand: #shinyMonkey.
	self addUtilityCoreTo: piece.
	piece addPresetMinor: #statusEffects magnitude: 0.16.
	self addBasicMinorTo: piece excluding: nil.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named gear' }
CGTGNamedKneepads >> snowMachine [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Snow Machine'
			type: #kneepads
			brand: #electrique.
	self addUtilityCoreTo: piece.
	3 timesRepeat: [ self addBasicMinorTo: piece excluding: nil ].
	piece addTalent: #flurry.
	^ piece
		lootFrom: #(lootSpecialEventHoarder);
		yourself
]

{ #category : 'named gear' }
CGTGNamedKneepads >> turmoil [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Turmoil'
			type: #kneepads
			brand: #ceskaVyroba.
	self addPresetWeaponDamageCoreTo: piece.
	piece
		addPresetMinor: #criticalHitDamage magnitude: 0.12;
		addPresetMinor: #criticalHitChance magnitude: 0.06;
		addTalent: #bewildered.
	^ piece
		lootFrom: #(lootAprilFoolsEvent);
		yourself
]
