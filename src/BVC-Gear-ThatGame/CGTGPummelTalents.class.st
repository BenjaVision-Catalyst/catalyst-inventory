"
Authors Pummel and Perfect Pummel.
"
Class {
	#name : 'CGTGPummelTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGPummelTalents >> perfectPummel [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Pummel';
		comment: 'Defeat 2 enemies in a row with this weapon to refill its magazine and gain 40% Weapon Damage for 10 seconds. While the bonus is active, further streaks refill the magazine and keep the original expiry.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectPummelRule;
		relatedTo: #pummel;
		yourself
]

{ #category : 'gameplay rules' }
CGTGPummelTalents >> perfectPummelRule [
	<gameplayRuleSpec>
	^ self pummelRuleWithDefeatThreshold: 2
]

{ #category : 'talents' }
CGTGPummelTalents >> pummel [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Pummel';
		comment: 'Defeat 3 enemies in a row with this weapon to refill its magazine and gain 40% Weapon Damage for 10 seconds. While the bonus is active, further streaks refill the magazine and keep the original expiry.';
		scope: 'Equipped weapon';
		addGameplayRule: #pummelRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGPummelTalents >> pummelRule [
	<gameplayRuleSpec>
	^ self pummelRuleWithDefeatThreshold: 3
]

{ #category : 'gameplay rules' }
CGTGPummelTalents >> pummelRuleWithDefeatThreshold: aCount [
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			(CGTGPummelRule
				contributions: {CGStatContribution
							groupBonus: 0.40
							to: damage
							group: group
							scope: CGStatScope equippedItem})
				defeatThreshold: aCount durationSeconds: 10;
				yourself ]
]
