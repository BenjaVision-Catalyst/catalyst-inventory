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
CGTGBallisticTalents >> luckyShot [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Lucky Shot';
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
		scope: 'Equipped weapon';
		addGameplayRule: #optimistRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> optimistRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			CGTGOptimistRule new
				attribute: damage;
				magnitude: 0.035;
				group: group;
				yourself ]
]

{ #category : 'talents' }
CGTGBallisticTalents >> perfectLuckyShot [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Lucky Shot';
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
		scope: 'Equipped weapon';
		addGameplayRule: #perfectOptimistRule;
		relatedTo: #optimist;
		yourself
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> perfectOptimistRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			CGTGOptimistRule new
				attribute: damage;
				magnitude: 0.045;
				group: group;
				yourself ]
]

{ #category : 'talents' }
CGTGBallisticTalents >> perfectRanger [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Ranger';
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
		scope: 'Equipped weapon';
		addGameplayRule: #pressurePointRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGBallisticTalents >> pressurePointRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGPressurePointRule new
				attribute: damage;
				magnitude: 0.15;
				yourself ]
]

{ #category : 'talents' }
CGTGBallisticTalents >> ranger [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Ranger';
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
