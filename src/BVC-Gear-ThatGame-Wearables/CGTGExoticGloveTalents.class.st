Class {
	#name : 'CGTGExoticGloveTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'talent definitions' }
CGTGExoticGloveTalents >> ironGrip [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Iron Grip';
		comment: 'In PvE, halves the recoil penalty when hip-firing or blind-firing from cover. In PvP, grants 20% weapon handling.';
		scope: 'Equipped gloves';
		addGameplayRule: #ironGripRule;
		yourself
]

{ #category : 'rule definitions' }
CGTGExoticGloveTalents >> ironGripRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponHandling recoilPenalty)
		build: [ :handling :penalty | 
			CGTGIronGripRule new
				weaponHandling: handling recoilPenalty: penalty;
				yourself ]
]

{ #category : 'talent definitions' }
CGTGExoticGloveTalents >> overTheTop [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Over the Top';
		comment: 'Damaging an enemy with a grenade or hitting one with a melee attack activates Seeing Red. PvE grants 25% total weapon damage and 100% melee damage for 20 seconds, followed by a 60-second cooldown. PvP grants 20% total weapon damage and 60% melee damage for ten seconds, followed by a 40-second cooldown. A melee hit or a grenade effect that hits an enemy clears the cooldown.';
		scope: 'Equipped gloves';
		addGameplayRule: #overTheTopRule;
		yourself
]

{ #category : 'rule definitions' }
CGTGExoticGloveTalents >> overTheTopRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage meleeDamage totalWeaponDamageGroup)
		build: [ :weapon :melee :group | 
			CGTGOverTheTopRule new
				weaponDamage: weapon
					meleeDamage: melee
					group: group;
				yourself ]
]

{ #category : 'stat definitions' }
CGTGExoticGloveTalents >> recoilPenalty [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Recoil Penalty';
		unit: #fraction;
		yourself
]

{ #category : 'stat definitions' }
CGTGExoticGloveTalents >> recoilPenaltyStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #recoilPenalty
		groups: #()
		caps: #()
]

{ #category : 'talent definitions' }
CGTGExoticGloveTalents >> smokeScreen [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Smoke Screen';
		comment: 'When your armor breaks, deploy smoke at your feet. PvE smoke conceals you for three seconds and has a 40-second cooldown. PvP smoke hides your nameplate and grants 100% pulse resistance for five seconds, with a 35-second cooldown.';
		scope: 'Equipped gloves';
		addGameplayRule: #smokeScreenRule;
		yourself
]

{ #category : 'rule definitions' }
CGTGExoticGloveTalents >> smokeScreenRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(pulseResistance)
		build: [ :resistance | 
			CGTGSmokeScreenRule new
				pulseResistance: resistance;
				yourself ]
]

{ #category : 'talent definitions' }
CGTGExoticGloveTalents >> transferenceOverclock [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Transference Overclock';
		comment: 'Each effective gadget tier grants 15% Hive gadget haste. Detonating a Hive refreshes your gadget cooldowns and grants Overcharge for 15 seconds. At tier six, allies also receive the benefit, with a 120-second cooldown for each ally. In PvP, sharing requires a premade party and Overcharge is disabled.';
		scope: 'Equipped gloves';
		addGameplayRule: #transferenceOverclockRule;
		yourself
]

{ #category : 'rule definitions' }
CGTGExoticGloveTalents >> transferenceOverclockRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(gadgetHaste)
		build: [ :haste | 
			CGTGTransferenceOverclockRule new
				gadgetHaste: haste;
				yourself ])
		linking: #(hive) configure: [ :rule :type | rule hiveType: type ];
		yourself
]

{ #category : 'talent definitions' }
CGTGExoticGloveTalents >> weakestLink [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Weakest Link';
		comment: 'Amplifies weapon damage against the lowest-ranked enemies currently in combat by 30% in PvE or 18% in PvP. Players are ineligible in PvP.';
		scope: 'Equipped gloves';
		addGameplayRule: #weakestLinkRule;
		yourself
]

{ #category : 'rule definitions' }
CGTGExoticGloveTalents >> weakestLinkRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGWeakestLinkRule new
				weaponDamage: damage;
				yourself ]
]
