"
Authors ThatGame weapon talents with shared or independent stack expiries.
"
Class {
	#name : 'CGTGStackingWeaponTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talents' }
CGTGStackingWeaponTalents >> overwhelm [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Overwhelm';
		comment: 'Suppressing a previously unsuppressed enemy grants a stack of 10% Weapon Damage for 12 seconds. Up to 4 stacks can be active, each with its own timer.';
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
CGTGStackingWeaponTalents >> pumpedUp [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Pumped Up';
		comment: 'Reloading grants a stack of 1.2% Weapon Damage for 10 seconds. Up to 25 stacks can be active, each with its own timer.';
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
		comment: 'Headshots grant a stack of 10% Weapon Damage for 5 seconds, up to 5 stacks. Each headshot refreshes all stacks.';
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
