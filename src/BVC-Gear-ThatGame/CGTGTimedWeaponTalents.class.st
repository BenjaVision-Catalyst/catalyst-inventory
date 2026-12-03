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
CGTGTimedWeaponTalents >> perfectlyCloseAndPersonal [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Close & Personal';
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
