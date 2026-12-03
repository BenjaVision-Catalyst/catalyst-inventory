Class {
	#name : 'CGTGExoticChests',
	#superclass : 'CGTGExoticWearableGear',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'catalog building' }
CGTGExoticChests >> armoredChestNamed: aLabel talent: aTalent [
	| piece |
	piece := self exoticNamed: aLabel type: #chest.
	self addArmourCoreTo: piece.
	piece
		addMinor: #armourRegeneration
		minimum: 1689
		maximum: 4925.
	piece addTalent: aTalent.
	^ piece
]

{ #category : 'catalog building' }
CGTGExoticChests >> beacon [
	<itemDefinition>
	^ self offensiveChestNamed: 'Beacon' talent: #bond
]

{ #category : 'catalog building' }
CGTGExoticChests >> collector [
	<itemDefinition>
	^ (self offensiveChestNamed: 'Collector' talent: #hoarder)
		lootFrom: #(lootTargetedLoot lootExoticCaches lootYear5Season2RewardTrack);
		yourself
]

{ #category : 'catalog building' }
CGTGExoticChests >> offensiveChestNamed: aLabel talent: aTalent [
	| piece |
	piece := self exoticNamed: aLabel type: #chest.
	self addWeaponDamageCoreTo: piece.
	piece
		addMinor: #criticalHitChance
		minimum: 0.012
		maximum: 0.06.
	piece
		addMinor: #criticalHitDamage
		minimum: 0.06
		maximum: 0.12.
	piece addTalent: aTalent.
	^ piece
]

{ #category : 'catalog building' }
CGTGExoticChests >> provocator [
	<itemDefinition>
	| piece |
	piece := self armoredChestNamed: 'Provocator' talent: #challenger.
	piece
		addMinor: #hazardProtection
		minimum: 0.05
		maximum: 0.10.
	^ piece
		lootFrom: #(lootYear6Season2ClimaxBoss);
		lootFrom: #lootYear6Season2MasterClimaxFirstCompletion
			requiringBlueprint: false
			chance: 1;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticChests >> ridgewaysPride [
	<itemDefinition>
	^ (self offensiveChestNamed: 'Ridgeway''s Pride' talent: #bleedingEdge)
		lootFrom: #(lootTheSummitProject);
		lootFrom: #lootTargetedLoot
			requiringBlueprint: true
			chance: nil;
		lootFrom: #lootExoticCaches
			requiringBlueprint: true
			chance: nil;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticChests >> tardigradeArmorSystem [
	<itemDefinition>
	| piece |
	piece := self
			armoredChestNamed: 'Tardigrade Armor System'
			talent: #ablativeNanoPlating.
	piece
		addMinor: #explosiveResistance
		minimum: 0.01
		maximum: 0.10.
	^ piece
		lootFrom: #(lootTargetedLoot lootExoticCaches lootTrueSonsBosses);
		yourself
]
