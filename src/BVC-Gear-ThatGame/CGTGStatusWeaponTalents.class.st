"
Authors ThatGame weapon talents that apply a status after a series of defeats.
"
Class {
	#name : 'CGTGStatusWeaponTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGStatusWeaponTalents >> eyeless [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Eyeless';
		scope: 'Equipped weapon';
		addGameplayRule: #eyelessRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> eyelessRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.30;
				status: #blind afterKills: 4;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> flatline [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Flatline';
		scope: 'Equipped weapon';
		addGameplayRule: #flatlineRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> flatlineRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.15;
				status: #pulse afterKills: 4;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> headScratcher [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Head Scratcher';
		scope: 'Equipped weapon';
		addGameplayRule: #headScratcherRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> headScratcherRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.30;
				status: #confuse afterKills: 4;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> ignited [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Ignited';
		scope: 'Equipped weapon';
		addGameplayRule: #ignitedRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> ignitedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.25;
				status: #burn afterKills: 4;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> immobilize [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Immobilize';
		scope: 'Equipped weapon';
		addGameplayRule: #immobilizeRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> immobilizeRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.20;
				status: #ensnare afterKills: 4;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> perfectEyeless [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Eyeless';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectEyelessRule;
		relatedTo: #eyeless;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> perfectEyelessRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.35;
				status: #blind afterKills: 3;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> perfectFlatline [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Flatline';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectFlatlineRule;
		relatedTo: #flatline;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> perfectFlatlineRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.20;
				status: #pulse afterKills: 3;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> perfectHeadScratcher [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Head Scratcher';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectHeadScratcherRule;
		relatedTo: #headScratcher;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> perfectHeadScratcherRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.35;
				status: #confuse afterKills: 4;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> perfectImmobilize [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Immobilize';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectImmobilizeRule;
		relatedTo: #immobilize;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> perfectImmobilizeRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.25;
				status: #ensnare afterKills: 3;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> perfectSadist [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Sadist';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectSadistRule;
		relatedTo: #sadist;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> perfectSadistRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.35;
				status: #bleed afterKills: 3;
				damageGroup: group;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> perfectThunderStrike [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Thunder Strike';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectThunderStrikeRule;
		relatedTo: #thunderStrike;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> perfectThunderStrikeRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.35;
				status: #shock afterKills: 3;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> perfectlyIgnited [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Ignited';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyIgnitedRule;
		relatedTo: #ignited;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> perfectlyIgnitedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.30;
				status: #burn afterKills: 3;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> sadist [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Sadist';
		scope: 'Equipped weapon';
		addGameplayRule: #sadistRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> sadistRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.30;
				status: #bleed afterKills: 4;
				damageGroup: group;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> thunderStrike [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Thunder Strike';
		scope: 'Equipped weapon';
		addGameplayRule: #thunderStrikeRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> thunderStrikeRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.30;
				status: #shock afterKills: 4;
				yourself ]
]
