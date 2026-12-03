Class {
	#name : 'CGTGEmpressInternational',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named backpacks' }
CGTGEmpressInternational >> batteryPack [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Battery Pack'
			brand: #empressInternational
			talent: #perfectlyCalculated.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGEmpressInternational >> caesarsGuard [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Caesar''s Guard'
			brand: #empressInternational
			talent: #perfectlySkilled.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'brand sets' }
CGTGEmpressInternational >> empressInternational [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Empress International'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.1
						to: #gadgetHealth
						group: #gadgetDurabilityGroup};
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 0.13
						to: #gadgetDamage
						group: #gadgetBonusGroup};
		bonusAt: 3 with: (self gadgetEfficiency: 0.08);
		yourself
]

{ #category : 'talents' }
CGTGEmpressInternational >> perfectlyCalculated [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Calculated';
		comment: 'Defeating an enemy from cover reduces each active Gadget cooldown by 15% of its remaining time.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectlyCalculatedRule;
		relatedTo: #calculated;
		yourself
]

{ #category : 'talent rules' }
CGTGEmpressInternational >> perfectlyCalculatedRule [
	<gameplayRuleSpec>
	^ CGTGBackpackSupportTalents new calculatedFraction: 0.15
]

{ #category : 'talents' }
CGTGEmpressInternational >> perfectlySkilled [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Skilled';
		comment: 'Gadget defeats have a 30% chance in PvE or 25% in PvP to reset gadget cooldowns. With none cooling, the successful roll is saved for the next cooldown.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectlySkilledRule;
		relatedTo: #skilled;
		yourself
]

{ #category : 'talent rules' }
CGTGEmpressInternational >> perfectlySkilledRule [
	<gameplayRuleDefinition>
	^ CGTGSkilledRule new
		pveChance: 0.30 pvpChance: 0.25;
		yourself
]
