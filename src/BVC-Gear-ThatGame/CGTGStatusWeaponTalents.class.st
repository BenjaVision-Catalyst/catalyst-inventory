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
		comment: 'Amplifies Weapon Damage by 30% against blinded enemies. After defeating 4 enemies with this weapon, the next hit applies Blind.';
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
		comment: 'Amplifies Weapon Damage by 15% against pulsed enemies. After defeating 4 enemies with this weapon, the next hit applies Pulse.';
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
		comment: 'Amplifies Weapon Damage by 30% against confused enemies. After defeating 4 enemies with this weapon, the next hit applies Confuse.';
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
CGTGStatusWeaponTalents >> hiddenRock [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Hidden Rock';
		comment: 'A headshot inflicts Confuse on the target. Cooldown is 20 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #hiddenRockRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> hiddenRockRule [
	<gameplayRuleDefinition>
	^ CGTGHiddenRockRule new
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> ignited [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Ignited';
		comment: 'Amplifies Weapon Damage by 25% against burning enemies. After defeating 4 enemies with this weapon, the next hit applies Burn.';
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
		comment: 'Amplifies Weapon Damage by 20% against ensnared enemies. After defeating 4 enemies with this weapon, the next hit applies Ensnare.';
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
		comment: 'Amplifies Weapon Damage by 35% against blinded enemies. After defeating 3 enemies with this weapon, the next hit applies Blind.';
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
		comment: 'Amplifies Weapon Damage by 20% against pulsed enemies. After defeating 3 enemies with this weapon, the next hit applies Pulse.';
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
		comment: 'Amplifies Weapon Damage by 35% against confused enemies. After defeating 4 enemies with this weapon, the next hit applies Confuse.';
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
		comment: 'Amplifies Weapon Damage by 25% against ensnared enemies. After defeating 3 enemies with this weapon, the next hit applies Ensnare.';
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
		comment: 'Increases Weapon Damage by 35% against bleeding enemies. After defeating 3 enemies with this weapon, the next hit applies Bleed.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectSadistRule;
		relatedTo: #sadist;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> perfectSadistRule [
	<gameplayRuleSpec>
	^ self sadistRuleWithBonus: 0.35 afterKills: 3
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> perfectThunderStrike [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Thunder Strike';
		comment: 'Amplifies Weapon Damage by 35% against shocked enemies. After defeating 3 enemies with this weapon, the next hit applies Shock.';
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
		comment: 'Amplifies Weapon Damage by 30% against burning enemies. After defeating 3 enemies with this weapon, the next hit applies Burn.';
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
CGTGStatusWeaponTalents >> primerRounds [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Primer Rounds';
		comment: 'Targets damaged by this weapon lose 50% of their Burn Resistance for 5 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #primerRoundsRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> primerRoundsRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(burnResistance)
		build: [ :resistance | 
			CGTGPrimerRoundsRule
				contributions: {CGStatContribution
							amplifier: 0.50
							to: resistance
							scope: CGStatScope unrestricted} ]
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> sadist [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Sadist';
		comment: 'Increases Weapon Damage by 30% against bleeding enemies. After defeating 4 enemies with this weapon, the next hit applies Bleed.';
		scope: 'Equipped weapon';
		addGameplayRule: #sadistRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> sadistRule [
	<gameplayRuleSpec>
	^ self sadistRuleWithBonus: 0.30 afterKills: 4
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> sadistRuleWithBonus: aBonus afterKills: aCount [
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: aBonus;
				status: #bleed afterKills: aCount;
				damageGroup: group;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> survivalistPerfectSadist [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Sadist (Survivalist D50)';
		comment: 'Increases Weapon Damage by 25% against bleeding enemies. After defeating 3 enemies with this weapon, the next hit applies Bleed.';
		scope: 'Equipped weapon';
		addGameplayRule: #survivalistPerfectSadistRule;
		relatedTo: #sadist;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusWeaponTalents >> survivalistPerfectSadistRule [
	<gameplayRuleSpec>
	^ self sadistRuleWithBonus: 0.25 afterKills: 3
]

{ #category : 'talents' }
CGTGStatusWeaponTalents >> thunderStrike [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Thunder Strike';
		comment: 'Amplifies Weapon Damage by 30% against shocked enemies. After defeating 4 enemies with this weapon, the next hit applies Shock.';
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
