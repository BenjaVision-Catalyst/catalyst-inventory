"
Authors Future Perfect and Vindictive and their named variants.
"
Class {
	#name : 'CGTGSupportWeaponTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGSupportWeaponTalents >> futurePerfect [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Future Perfect';
		comment: 'Weapon defeats grant +1 Gadget Tier for 15 seconds, up to 3 stacks. Defeating an enemy at Gadget Tier 6 grants Overcharge for 15 seconds with a 90-second cooldown.';
		scope: 'Equipped weapon and wearer gadgets';
		addGameplayRule: #futurePerfectRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGSupportWeaponTalents >> futurePerfectRule [
	<gameplayRuleSpec>
	^ self tierRuleWithDuration: 15 maximumStacks: 3
]

{ #category : 'talents' }
CGTGSupportWeaponTalents >> futurePerfection [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Future Perfection';
		comment: 'Weapon defeats grant +1 Gadget Tier for 19 seconds, up to 4 stacks. Defeating an enemy at Gadget Tier 6 grants Overcharge for 15 seconds with a 90-second cooldown.';
		scope: 'Equipped weapon and wearer gadgets';
		addGameplayRule: #futurePerfectionRule;
		relatedTo: #futurePerfect;
		yourself
]

{ #category : 'gameplay rules' }
CGTGSupportWeaponTalents >> futurePerfectionRule [
	<gameplayRuleSpec>
	^ self tierRuleWithDuration: 19 maximumStacks: 4
]

{ #category : 'talents' }
CGTGSupportWeaponTalents >> perfectlyVindictive [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Vindictive';
		comment: 'Defeating an enemy affected by a status grants you and allies within 20 metres 21% Critical Hit Chance and 21% Critical Hit Damage for 20 seconds.';
		scope: 'Equipped weapon and nearby allies';
		addGameplayRule: #perfectlyVindictiveRule;
		relatedTo: #vindictive;
		yourself
]

{ #category : 'gameplay rules' }
CGTGSupportWeaponTalents >> perfectlyVindictiveRule [
	<gameplayRuleSpec>
	^ self vindictiveRuleWithRange: 20 bonus: 0.21
]

{ #category : 'talents' }
CGTGSupportWeaponTalents >> refreshing [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Refreshing';
		comment: 'Hitting an ally grants one stack, up to 5. One stack expires every 2 seconds. While any stack remains, the ally gains 50% Hazard Protection.';
		scope: 'Allies hit by this weapon';
		addGameplayRule: #refreshingRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGSupportWeaponTalents >> refreshingRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(hazardProtection)
		build: [ :attribute | 
			CGTGRefreshingRule
				contributions: {CGStatContribution
							flat: 0.50
							to: attribute
							scope: CGStatScope unrestricted} ]
]

{ #category : 'talents' }
CGTGSupportWeaponTalents >> scalpelFuturePerfection [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Future Perfection (Scalpel)';
		comment: 'Weapon defeats grant +1 Gadget Tier for 19 seconds, up to 3 stacks. Defeating an enemy at Gadget Tier 6 grants Overcharge for 15 seconds with a 90-second cooldown.';
		scope: 'Equipped weapon and wearer gadgets';
		addGameplayRule: #scalpelFuturePerfectionRule;
		relatedTo: #futurePerfect;
		yourself
]

{ #category : 'gameplay rules' }
CGTGSupportWeaponTalents >> scalpelFuturePerfectionRule [
	<gameplayRuleSpec>
	^ self tierRuleWithDuration: 19 maximumStacks: 3
]

{ #category : 'gameplay rules' }
CGTGSupportWeaponTalents >> tierRuleWithDuration: aDuration maximumStacks: aCount [
	^ CGGameplayRuleSpec
		references: #(gadgetTier)
		build: [ :tier | 
			CGTGFuturePerfectRule new
				gadgetTier: tier
					stackDuration: aDuration
					maximumStacks: aCount;
				yourself ]
]

{ #category : 'talents' }
CGTGSupportWeaponTalents >> vindictive [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Vindictive';
		comment: 'Defeating an enemy affected by a status grants you and allies within 15 metres 16% Critical Hit Chance and 16% Critical Hit Damage for 20 seconds.';
		scope: 'Equipped weapon and nearby allies';
		addGameplayRule: #vindictiveRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGSupportWeaponTalents >> vindictiveRule [
	<gameplayRuleSpec>
	^ self vindictiveRuleWithRange: 15 bonus: 0.16
]

{ #category : 'gameplay rules' }
CGTGSupportWeaponTalents >> vindictiveRuleWithRange: aDistance bonus: aBonus [
	^ CGGameplayRuleSpec
		references: #(criticalHitChance criticalHitDamage)
		build: [ :chance :damage | 
			(CGTGVindictiveRule
				contributions: ({chance.
						damage}
						collect: [ :attribute | 
							CGStatContribution
								flat: aBonus
								to: attribute
								scope: CGStatScope unrestricted ]))
				range: aDistance;
				yourself ]
]
