"
Authors Future Perfect and Vindictive and their named variants.
"
Class {
	#name : 'CGTGSupportWeaponTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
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
