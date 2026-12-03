Class {
	#name : 'CGTGElectrique',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'brand sets' }
CGTGElectrique >> electrique [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Electrique'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.1 to: #statusEffects}
			pvp: {CGSetStatSpec flat: 0.06 to: #statusEffects};
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.2 to: #hazardProtection}
			pvp: {CGSetStatSpec flat: 0.3 to: #hazardProtection};
		bonusAt: 3
			pve: (self gadgetEfficiency: 0.08)
			pvp: (self gadgetEfficiency: 0.06);
		yourself
]

{ #category : 'talents' }
CGTGElectrique >> flurry [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Flurry';
		comment: 'Applying a status effect to an enemy also applies Snowfall to that enemy.';
		scope: 'Equipped kneepads';
		addGameplayRule: #flurryRule;
		yourself
]

{ #category : 'talent rules' }
CGTGElectrique >> flurryRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGFlurryRule new ]
]

{ #category : 'named vests' }
CGTGElectrique >> henri [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Henri'
			brand: #electrique
			talent: #perfectCompanion.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGElectrique >> lavoisier [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Lavoisier'
			brand: #electrique
			talent: #perfectGalvanize.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGElectrique >> perfectCompanion [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Companion';
		comment: 'Increases Total Weapon Damage by 20% while within 10 metres of an eligible ally or gadget.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectCompanionRule;
		relatedTo: #companion;
		yourself
]

{ #category : 'talent rules' }
CGTGElectrique >> perfectCompanionRule [
	<gameplayRuleSpec>
	^ CGTGBackpackCombatTalents new companionBonus: 0.20 within: 10
]

{ #category : 'talents' }
CGTGElectrique >> perfectGalvanize [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Galvanize';
		comment: 'Applying Blind, Ensnare, Confuse, or Shock to an enemy grants you and allies within 30 metres of that enemy bonus armor equal to 50% of your maximum armor for 10 seconds in PvE. In PvP, the grant is 30% within 14 metres for 3 seconds, with a 3-second cooldown.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectGalvanizeRule;
		relatedTo: #galvanize;
		yourself
]

{ #category : 'talent rules' }
CGTGElectrique >> perfectGalvanizeRule [
	<gameplayRuleSpec>
	^ CGTGBackpackArmorTalents new
		armorRule: CGTGGalvanizeRule
		pve: #(0.50 10 0 30)
		pvp: #(0.30 3 3 14)
]

{ #category : 'named gear' }
CGTGElectrique >> snowMachine [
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
