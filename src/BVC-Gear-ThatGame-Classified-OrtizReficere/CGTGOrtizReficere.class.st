Class {
	#name : 'CGTGOrtizReficere',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-OrtizReficere',
	#package : 'BVC-Gear-ThatGame-Classified-OrtizReficere'
}

{ #category : 'catalog building' }
CGTGOrtizReficere >> healingNanitesRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(gadgetDuration gadgetRange gadgetRepair hazardProtection)
		build: [ :duration :range :repair :protection | 
			CGTGHealingNanitesRule new
				gadgetDuration: duration
					gadgetRange: range
					gadgetRepair: repair
					hazardProtection: protection;
				yourself ])
		linking: #(hiveRestorer chemLauncherReinforcer seekerMender droneFixer trapHealing overchargedNanites improvedDampeners)
			configure: [ :rule :hive :launcher :seeker :drone :trap :chest :backpack | 
				rule
					healingGadgets: {hive.
							launcher.
							seeker.
							drone.
							trap}
					overchargedNanites: chest
					improvedDampeners: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGOrtizReficere >> improvedDampeners [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Improved Dampeners';
		comment: 'Reduces the prototype duration and range penalty from 75% to 25% in PvE and from 60% to 40% in PvP.';
		scope: 'Ortiz: Reficere backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGOrtizReficere >> ortizRapidApplicationNanitePrototype [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Ortiz Rapid Application Nanite Prototype';
		comment: 'Healing gadgets lose 75% of their duration and range and gain 100% healing in PvE. In PvP they lose 60% duration and range and gain 80% healing. Healing an ally gives 30% Hazard Protection for ten seconds in PvE or 20% for 18 seconds in PvP, with a cooldown of the same length for each ally.';
		scope: 'Four Ortiz: Reficere pieces';
		addGameplayRule: #healingNanitesRule;
		yourself
]

{ #category : 'catalog building' }
CGTGOrtizReficere >> ortizReficere [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Ortiz: Reficere'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 2 with: (self gadgetEfficiency: 0.08);
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.60
						to: #gadgetRepair
						group: #gadgetBonusGroup};
		bonusAt: 4 talents: #(ortizRapidApplicationNanitePrototype);
		upgrade: #overchargedNanites
			forType: #chest
			atPieces: 4;
		upgrade: #improvedDampeners
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGOrtizReficere >> overchargedNanites [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Overcharged Nanites';
		comment: 'Raises the prototype healing bonus from 100% to 150% in PvE and from 80% to 120% in PvP.';
		scope: 'Ortiz: Reficere chest';
		yourself
]
