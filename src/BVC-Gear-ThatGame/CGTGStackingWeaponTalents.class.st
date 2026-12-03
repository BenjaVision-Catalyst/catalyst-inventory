"
Authors ThatGame weapon talents with shared or independent stack expiries.
"
Class {
	#name : 'CGTGStackingWeaponTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGStackingWeaponTalents >> overwhelm [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Overwhelm';
		scope: 'Equipped weapon';
		addGameplayRule: #overwhelmRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStackingWeaponTalents >> overwhelmRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			(CGTGStackingWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 0.10
							to: damage
							group: group
							scope: CGStatScope equippedItem})
				triggerEvent: #enemySuppressed;
				conditions: {CGEventCondition fact: #previouslySuppressed equals: false};
				durationSeconds: 12;
				maximumStacks: 4;
				refreshesStackExpiry: false;
				yourself ]
]

{ #category : 'talents' }
CGTGStackingWeaponTalents >> perfectOverwhelm [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Overwhelm';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectOverwhelmRule;
		relatedTo: #overwhelm;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStackingWeaponTalents >> perfectOverwhelmRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			(CGTGStackingWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 0.12
							to: damage
							group: group
							scope: CGStatScope equippedItem})
				triggerEvent: #enemySuppressed;
				conditions: {CGEventCondition fact: #previouslySuppressed equals: false};
				durationSeconds: 12;
				maximumStacks: 4;
				refreshesStackExpiry: false;
				yourself ]
]

{ #category : 'talents' }
CGTGStackingWeaponTalents >> perfectPumpedUp [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Pumped Up';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectPumpedUpRule;
		relatedTo: #pumpedUp;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStackingWeaponTalents >> perfectPumpedUpRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			(CGTGStackingWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 0.06
							to: damage
							group: group
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponReloaded;
				conditions: #();
				durationSeconds: 10;
				maximumStacks: 5;
				refreshesStackExpiry: false;
				yourself ]
]

{ #category : 'talents' }
CGTGStackingWeaponTalents >> perfectRifleman [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Rifleman';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectRiflemanRule;
		relatedTo: #rifleman;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStackingWeaponTalents >> perfectRiflemanRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			(CGTGStackingWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 0.11
							to: damage
							group: group
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #headshot equals: true};
				durationSeconds: 5;
				maximumStacks: 6;
				refreshesStackExpiry: true;
				yourself ]
]

{ #category : 'talents' }
CGTGStackingWeaponTalents >> pumpedUp [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Pumped Up';
		scope: 'Equipped weapon';
		addGameplayRule: #pumpedUpRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStackingWeaponTalents >> pumpedUpRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			(CGTGStackingWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 0.012
							to: damage
							group: group
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponReloaded;
				conditions: #();
				durationSeconds: 10;
				maximumStacks: 25;
				refreshesStackExpiry: false;
				yourself ]
]

{ #category : 'talents' }
CGTGStackingWeaponTalents >> rifleman [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Rifleman';
		scope: 'Equipped weapon';
		addGameplayRule: #riflemanRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStackingWeaponTalents >> riflemanRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			(CGTGStackingWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 0.10
							to: damage
							group: group
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #headshot equals: true};
				durationSeconds: 5;
				maximumStacks: 5;
				refreshesStackExpiry: true;
				yourself ]
]
