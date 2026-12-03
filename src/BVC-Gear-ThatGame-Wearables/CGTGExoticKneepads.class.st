Class {
	#name : 'CGTGExoticKneepads',
	#superclass : 'CGTGExoticWearableGear',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'catalog building' }
CGTGExoticKneepads >> acostaKneepads [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Acosta Kneepads' type: #kneepads.
	self addArmourCoreTo: piece.
	self
		addMinorFrom: #gearOffensiveMinorAttributes
		allowing: self gearOffensiveMinorAttributeNames
		to: piece.
	self
		addMinorFrom: #gearDefensiveMinorAttributes
		allowing: self gearDefensiveMinorAttributeNames
		to: piece.
	piece addTalent: #escapePlan.
	^ piece
		lootFrom: #(lootTargetedLoot lootExoticCaches lootYear6Season1RewardTrack);
		yourself
]

{ #category : 'catalog building' }
CGTGExoticKneepads >> blacklisters [
	<itemDefinition>
	^ (self offensiveKneepadsNamed: 'Blacklisters' talent: #ostracize)
		lootFrom: #(lootYear7Season2ClimaxBoss);
		lootFrom: #lootYear7Season2MasterClimaxFirstCompletion
			requiringBlueprint: false
			chance: 1;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticKneepads >> ninjaBikeMessengerKneepads [
	<itemDefinition>
	^ (self offensiveKneepadsNamed: 'NinjaBike Messenger Kneepads' talent: #parkour)
		lootFrom: #(lootTargetedLoot lootExoticCaches);
		lootFrom: #lootDarkZoneAirdrops
			requiringBlueprint: false
			chance: 0.03;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticKneepads >> nursesKneepads [
	<itemDefinition>
	^ self offensiveKneepadsNamed: 'Nurse''s Kneepads' talent: #impervious
]

{ #category : 'catalog building' }
CGTGExoticKneepads >> offensiveKneepadsNamed: aLabel talent: aTalent [
	| piece |
	piece := self exoticNamed: aLabel type: #kneepads.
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
CGTGExoticKneepads >> sawyersKneepads [
	<itemDefinition>
	| piece |
	piece := self exoticNamed: 'Sawyer''s Kneepads' type: #kneepads.
	self addArmourCoreTo: piece.
	piece
		addMinor: #explosiveResistance
		minimum: 0.01
		maximum: 0.10.
	piece
		addMinor: #health
		minimum: 8405
		maximum: 18935.
	piece addTalent: #standYourGround.
	^ piece
		lootFrom: #(lootTargetedLoot lootExoticCaches lootHyenaBosses);
		yourself
]
