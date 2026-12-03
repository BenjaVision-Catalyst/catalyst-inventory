"
Authors weapon talents driven by shot and target facts.
"
Class {
	#name : 'CGThatGameBallisticTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGThatGameBallisticTalents >> behindYou [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Behind You';
		scope: 'Equipped weapon';
		addGameplayRule: #behindYouRule;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameBallisticTalents >> behindYouRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGThatGameBehindYouRule new
				attribute: damage;
				magnitude: 0.20;
				yourself ]
]

{ #category : 'talents' }
CGThatGameBallisticTalents >> luckyShot [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Lucky Shot';
		scope: 'Equipped weapon';
		addGameplayRule: #luckyShotRule;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameBallisticTalents >> luckyShotRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(magazineCapacity weaponTalentGroup)
		build: [ :capacity :group | 
			CGThatGameLuckyShotRule
				contributions: {CGStatContribution
							groupBonus: 0.20
							to: capacity
							group: group
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGThatGameBallisticTalents >> optimist [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Optimist';
		scope: 'Equipped weapon';
		addGameplayRule: #optimistRule;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameBallisticTalents >> optimistRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			CGThatGameOptimistRule new
				attribute: damage;
				magnitude: 0.035;
				group: group;
				yourself ]
]

{ #category : 'talents' }
CGThatGameBallisticTalents >> perfectLuckyShot [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Lucky Shot';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectLuckyShotRule;
		relatedTo: #luckyShot;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameBallisticTalents >> perfectLuckyShotRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(magazineCapacity weaponTalentGroup)
		build: [ :capacity :group | 
			CGThatGameLuckyShotRule
				contributions: {CGStatContribution
							groupBonus: 0.30
							to: capacity
							group: group
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGThatGameBallisticTalents >> perfectOptimist [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Optimist';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectOptimistRule;
		relatedTo: #optimist;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameBallisticTalents >> perfectOptimistRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			CGThatGameOptimistRule new
				attribute: damage;
				magnitude: 0.045;
				group: group;
				yourself ]
]

{ #category : 'talents' }
CGThatGameBallisticTalents >> perfectRanger [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Ranger';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectRangerRule;
		relatedTo: #ranger;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameBallisticTalents >> perfectRangerRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGThatGameRangerRule new
				attribute: damage;
				magnitude: 0.02;
				distanceStepMetres: 3;
				yourself ]
]

{ #category : 'talents' }
CGThatGameBallisticTalents >> perfectlyBehindYou [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Behind You';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyBehindYouRule;
		relatedTo: #behindYou;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameBallisticTalents >> perfectlyBehindYouRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGThatGameBehindYouRule new
				attribute: damage;
				magnitude: 0.25;
				yourself ]
]

{ #category : 'talents' }
CGThatGameBallisticTalents >> pressurePoint [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Pressure Point';
		scope: 'Equipped weapon';
		addGameplayRule: #pressurePointRule;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameBallisticTalents >> pressurePointRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGThatGamePressurePointRule new
				attribute: damage;
				magnitude: 0.15;
				yourself ]
]

{ #category : 'talents' }
CGThatGameBallisticTalents >> ranger [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Ranger';
		scope: 'Equipped weapon';
		addGameplayRule: #rangerRule;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameBallisticTalents >> rangerRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGThatGameRangerRule new
				attribute: damage;
				magnitude: 0.02;
				distanceStepMetres: 4;
				yourself ]
]
