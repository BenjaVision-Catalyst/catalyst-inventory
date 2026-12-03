Class {
	#name : 'CGTGMeasuredAssembly',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-MeasuredAssembly',
	#package : 'BVC-Gear-ThatGame-Classified-MeasuredAssembly'
}

{ #category : 'catalog building' }
CGTGMeasuredAssembly >> gadgetRepairBonus [
	^ CGSetStatSpec
		groupBonus: 0.60
		to: #gadgetRepair
		group: #gadgetBonusGroup
]

{ #category : 'catalog building' }
CGTGMeasuredAssembly >> hivemind [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Hivemind';
		comment: 'Reduces the Huddle Overcharge cooldown from 40 seconds to 25 seconds in PvE.';
		scope: 'Measured Assembly chest';
		yourself
]

{ #category : 'catalog building' }
CGTGMeasuredAssembly >> huddle [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Huddle';
		comment: 'Gain one Gadget Tier per distinct ally in range of your deployed Hive or Smart Cover. In PvE, staying at tier six with at least one ally in range for four seconds grants 15 seconds of Overcharge, with a 40-second cooldown. Your Hive and Smart Cover intercept mortars and hostile gadgets entering their ranges. Interception has a ten-second base cooldown and recovers 20% faster per ally in range.';
		scope: 'Four Measured Assembly pieces';
		addGameplayRule: #huddleRule;
		yourself
]

{ #category : 'catalog building' }
CGTGMeasuredAssembly >> huddleRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(gadgetTier)
		build: [ :tier | 
			CGTGHuddleRule new
				gadgetTier: tier;
				yourself ])
		linking: #(hive smartCover hivemind smartCooperation)
			configure: [ :rule :hive :cover :chest :backpack | 
				rule
					hive: hive
					smartCover: cover
					hivemind: chest
					smartCooperation: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGMeasuredAssembly >> measuredAssembly [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Measured Assembly'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.15 to: #gadgetHaste}
			pvp: {CGSetStatSpec flat: 0.10 to: #gadgetHaste};
		bonusAt: 3
			pve: {self gadgetRepairBonus.
					CGSetStatSpec flat: 0.40 to: #explosiveResistance}
			pvp: {self gadgetRepairBonus.
					CGSetStatSpec flat: 0.50 to: #explosiveResistance};
		bonusAt: 4 talents: #(huddle);
		upgrade: #hivemind
			forType: #chest
			atPieces: 4;
		upgrade: #smartCooperation
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGMeasuredAssembly >> smartCooperation [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Smart Cooperation';
		comment: 'Reduces the Huddle base interception cooldown from ten seconds to one second in PvE or five seconds in PvP.';
		scope: 'Measured Assembly backpack';
		yourself
]
