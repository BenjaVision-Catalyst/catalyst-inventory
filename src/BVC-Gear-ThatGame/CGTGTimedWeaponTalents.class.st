"
Authors timed weapon talents and their Standard and Perfect values.
"
Class {
	#name : 'CGTGTimedWeaponTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGTimedWeaponTalents >> closeAndPersonal [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Close & Personal';
		comment: 'Defeating an enemy within 7 metres grants 30% Weapon Damage for 10 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #closeAndPersonalRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGTimedWeaponTalents >> closeAndPersonalRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :weaponDamage :group | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 0.30
							to: weaponDamage
							group: group
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #defeatedTarget equals: true.
						CGEventCondition fact: #distanceMetres atMost: 7};
				durationSeconds: 10;
				yourself ]
]

{ #category : 'talents' }
CGTGTimedWeaponTalents >> killer [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Killer';
		comment: 'Defeating an enemy with a critical hit grants 70% Critical Hit Damage for 10 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #killerRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGTimedWeaponTalents >> killerRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(criticalHitDamage)
		build: [ :criticalHitDamage | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							flat: 0.70
							to: criticalHitDamage
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #defeatedTarget equals: true.
						CGEventCondition fact: #critical equals: true};
				durationSeconds: 10;
				yourself ]
]

{ #category : 'talents' }
CGTGTimedWeaponTalents >> naked [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Naked';
		comment: 'Hitting an unarmored enemy grants 50% Headshot Damage for 5 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #nakedRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGTimedWeaponTalents >> nakedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(headshotDamage)
		build: [ :headshotDamage | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							flat: 0.50
							to: headshotDamage
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #targetArmored equals: false};
				durationSeconds: 5;
				yourself ]
]

{ #category : 'talents' }
CGTGTimedWeaponTalents >> onEmpty [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'On Empty';
		comment: 'Reloading an empty magazine grants 60% Weapon Handling for 10 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #onEmptyRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGTimedWeaponTalents >> onEmptyRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponHandling)
		build: [ :weaponHandling | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							flat: 0.60
							to: weaponHandling
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponReloaded;
				conditions: {CGEventCondition fact: #roundsBeforeReload equals: 0};
				durationSeconds: 10;
				yourself ]
]

{ #category : 'talents' }
CGTGTimedWeaponTalents >> outsider [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Outsider';
		comment: 'Defeating an enemy grants 100% Optimal Range and 100% Accuracy for 10 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #outsiderRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGTimedWeaponTalents >> outsiderRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(optimalRange accuracy weaponTalentGroup)
		build: [ :optimalRange :accuracy :group | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 1.0
							to: optimalRange
							group: group
							scope: CGStatScope equippedItem.
						CGStatContribution
							flat: 1.0
							to: accuracy
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #defeatedTarget equals: true};
				durationSeconds: 10;
				yourself ]
]

{ #category : 'talents' }
CGTGTimedWeaponTalents >> perfectKiller [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Killer';
		comment: 'Defeating an enemy with a critical hit grants 90% Critical Hit Damage for 10 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectKillerRule;
		relatedTo: #killer;
		yourself
]

{ #category : 'gameplay rules' }
CGTGTimedWeaponTalents >> perfectKillerRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(criticalHitDamage)
		build: [ :criticalHitDamage | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							flat: 0.90
							to: criticalHitDamage
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #defeatedTarget equals: true.
						CGEventCondition fact: #critical equals: true};
				durationSeconds: 10;
				yourself ]
]

{ #category : 'talents' }
CGTGTimedWeaponTalents >> perfectOnEmpty [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect On Empty';
		comment: 'Reloading an empty magazine grants 80% Weapon Handling for 10 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectOnEmptyRule;
		relatedTo: #onEmpty;
		yourself
]

{ #category : 'gameplay rules' }
CGTGTimedWeaponTalents >> perfectOnEmptyRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponHandling)
		build: [ :weaponHandling | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							flat: 0.80
							to: weaponHandling
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponReloaded;
				conditions: {CGEventCondition fact: #roundsBeforeReload equals: 0};
				durationSeconds: 10;
				yourself ]
]

{ #category : 'talents' }
CGTGTimedWeaponTalents >> perfectOutsider [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Outsider';
		comment: 'Defeating an enemy grants 150% Optimal Range and 125% Accuracy for 10 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectOutsiderRule;
		relatedTo: #outsider;
		yourself
]

{ #category : 'gameplay rules' }
CGTGTimedWeaponTalents >> perfectOutsiderRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(optimalRange accuracy weaponTalentGroup)
		build: [ :optimalRange :accuracy :group | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 1.5
							to: optimalRange
							group: group
							scope: CGStatScope equippedItem.
						CGStatContribution
							flat: 1.25
							to: accuracy
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #defeatedTarget equals: true};
				durationSeconds: 10;
				yourself ]
]

{ #category : 'talents' }
CGTGTimedWeaponTalents >> perfectSoftSpot [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Soft Spot';
		comment: 'Destroying a weakpoint grants 24% Weapon Damage for 15 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectSoftSpotRule;
		relatedTo: #softSpot;
		yourself
]

{ #category : 'gameplay rules' }
CGTGTimedWeaponTalents >> perfectSoftSpotRule [
	<gameplayRuleSpec>
	^ self softSpotRuleWithBonus: 0.24
]

{ #category : 'talents' }
CGTGTimedWeaponTalents >> perfectlyCloseAndPersonal [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Close & Personal';
		comment: 'Defeating an enemy within 7 metres grants 38% Weapon Damage for 10 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyCloseAndPersonalRule;
		relatedTo: #closeAndPersonal;
		yourself
]

{ #category : 'gameplay rules' }
CGTGTimedWeaponTalents >> perfectlyCloseAndPersonalRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :weaponDamage :group | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 0.38
							to: weaponDamage
							group: group
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #defeatedTarget equals: true.
						CGEventCondition fact: #distanceMetres atMost: 7};
				durationSeconds: 10;
				yourself ]
]

{ #category : 'talents' }
CGTGTimedWeaponTalents >> perfectlyNaked [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Naked';
		comment: 'Hitting an unarmored enemy grants 50% Headshot Damage for 8 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyNakedRule;
		relatedTo: #naked;
		yourself
]

{ #category : 'gameplay rules' }
CGTGTimedWeaponTalents >> perfectlyNakedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(headshotDamage)
		build: [ :headshotDamage | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							flat: 0.50
							to: headshotDamage
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #targetArmored equals: false};
				durationSeconds: 8;
				yourself ]
]

{ #category : 'talents' }
CGTGTimedWeaponTalents >> softSpot [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Soft Spot';
		comment: 'Destroying a weakpoint grants 19% Weapon Damage for 15 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #softSpotRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGTimedWeaponTalents >> softSpotRule [
	<gameplayRuleSpec>
	^ self softSpotRuleWithBonus: 0.19
]

{ #category : 'gameplay rules' }
CGTGTimedWeaponTalents >> softSpotRuleWithBonus: aBonus [
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: aBonus
							to: damage
							group: group
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponWeakpointDestroyed;
				conditions: #();
				durationSeconds: 15;
				yourself ]
]

{ #category : 'talents' }
CGTGTimedWeaponTalents >> swift [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Swift';
		comment: 'Completing a cover-to-cover move with this weapon grants 20% Weapon Damage for 20 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #swiftRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGTimedWeaponTalents >> swiftRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :weaponDamage :group | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 0.20
							to: weaponDamage
							group: group
							scope: CGStatScope equippedItem})
				triggerEvent: #coverToCoverCompleted;
				conditions: #();
				durationSeconds: 20;
				yourself ]
]
