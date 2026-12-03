"
Authors weapon talents driven by shot and target facts.
"
Class {
	#name : 'CGTGBallisticTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGBallisticTalents >> behindYou [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Behind You';
		comment: 'Amplifies Weapon Damage by 20% against enemies that are not targeting you.';
		scope: 'Equipped weapon';
		addGameplayRule: #behindYouRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> behindYouRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGBehindYouRule new
				attribute: damage;
				magnitude: 0.20;
				yourself ]
]

{ #category : 'talents' }
CGTGBallisticTalents >> blossomHarvest [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Blossom Harvest';
		comment: 'Amplifies Weapon Damage by 3.3% for each full 10% of the target’s combined armour and health remaining.';
		scope: 'Equipped weapon';
		addGameplayRule: #blossomHarvestRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> blossomHarvestRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGBlossomHarvestRule new
				attribute: damage;
				magnitude: 0.033;
				yourself ]
]

{ #category : 'talents' }
CGTGBallisticTalents >> dicerosPerfectOptimist [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Optimist (Diceros Special)';
		comment: 'Increases Weapon Damage by 4% for each complete 10% of the magazine missing.';
		scope: 'Equipped weapon';
		addGameplayRule: #dicerosPerfectOptimistRule;
		relatedTo: #optimist;
		yourself
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> dicerosPerfectOptimistRule [
	<gameplayRuleSpec>
	^ self optimistRuleWithBonus: 0.04
]

{ #category : 'talents' }
CGTGBallisticTalents >> luckyShot [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Lucky Shot';
		comment: 'Increases Magazine Capacity by 20%. Missing a shot from cover restores one round to the magazine.';
		scope: 'Equipped weapon';
		addGameplayRule: #luckyShotRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> luckyShotRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(magazineCapacity weaponTalentGroup)
		build: [ :capacity :group | 
			CGTGLuckyShotRule
				contributions: {CGStatContribution
							groupBonus: 0.20
							to: capacity
							group: group
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGTGBallisticTalents >> optimist [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Optimist';
		comment: 'Increases Weapon Damage by 3.5% for each full 10% of the magazine spent.';
		scope: 'Equipped weapon';
		addGameplayRule: #optimistRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> optimistRule [
	<gameplayRuleSpec>
	^ self optimistRuleWithBonus: 0.035
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> optimistRuleWithBonus: aBonus [
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			CGTGOptimistRule new
				attribute: damage;
				magnitude: aBonus;
				group: group;
				yourself ]
]

{ #category : 'talents' }
CGTGBallisticTalents >> perfectLuckyShot [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Lucky Shot';
		comment: 'Increases Magazine Capacity by 30%. Missing a shot from cover restores one round to the magazine.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectLuckyShotRule;
		relatedTo: #luckyShot;
		yourself
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> perfectLuckyShotRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(magazineCapacity weaponTalentGroup)
		build: [ :capacity :group | 
			CGTGLuckyShotRule
				contributions: {CGStatContribution
							groupBonus: 0.30
							to: capacity
							group: group
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGTGBallisticTalents >> perfectOptimist [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Optimist';
		comment: 'Increases Weapon Damage by 4.5% for each full 10% of the magazine spent.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectOptimistRule;
		relatedTo: #optimist;
		yourself
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> perfectOptimistRule [
	<gameplayRuleSpec>
	^ self optimistRuleWithBonus: 0.045
]

{ #category : 'talents' }
CGTGBallisticTalents >> perfectPressurePoint [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Pressure Point';
		comment: 'Amplifies Weapon Damage by 20% against enemies affected by a status effect.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectPressurePointRule;
		relatedTo: #pressurePoint;
		yourself
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> perfectPressurePointRule [
	<gameplayRuleSpec>
	^ self pressurePointRuleWithBonus: 0.20
]

{ #category : 'talents' }
CGTGBallisticTalents >> perfectRanger [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Ranger';
		comment: 'Amplifies Weapon Damage by 2% for every full 3 metres between you and the target.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectRangerRule;
		relatedTo: #ranger;
		yourself
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> perfectRangerRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGRangerRule new
				attribute: damage;
				magnitude: 0.02;
				distanceStepMetres: 3;
				yourself ]
]

{ #category : 'talents' }
CGTGBallisticTalents >> perfectlyBehindYou [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Behind You';
		comment: 'Amplifies Weapon Damage by 25% against enemies that are not targeting you.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyBehindYouRule;
		relatedTo: #behindYou;
		yourself
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> perfectlyBehindYouRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGBehindYouRule new
				attribute: damage;
				magnitude: 0.25;
				yourself ]
]

{ #category : 'talents' }
CGTGBallisticTalents >> pressurePoint [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Pressure Point';
		comment: 'Amplifies Weapon Damage by 15% against enemies affected by a status effect.';
		scope: 'Equipped weapon';
		addGameplayRule: #pressurePointRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> pressurePointRule [
	<gameplayRuleSpec>
	^ self pressurePointRuleWithBonus: 0.15
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> pressurePointRuleWithBonus: aBonus [
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGPressurePointRule new
				attribute: damage;
				magnitude: aBonus;
				yourself ]
]

{ #category : 'talents' }
CGTGBallisticTalents >> ranger [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Ranger';
		comment: 'Amplifies Weapon Damage by 2% for every full 4 metres between you and the target.';
		scope: 'Equipped weapon';
		addGameplayRule: #rangerRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> rangerRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGRangerRule new
				attribute: damage;
				magnitude: 0.02;
				distanceStepMetres: 4;
				yourself ]
]

{ #category : 'talents' }
CGTGBallisticTalents >> whisperPerfectlyBehindYou [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Behind You (Whisper)';
		comment: 'Amplifies Weapon Damage by 20% against enemies targeting someone else or with no target.';
		scope: 'Equipped weapon';
		addGameplayRule: #behindYouRule;
		relatedTo: #behindYou;
		yourself
]
