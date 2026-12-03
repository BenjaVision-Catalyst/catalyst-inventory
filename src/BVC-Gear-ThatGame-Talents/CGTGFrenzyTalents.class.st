"
Authors Frenzy and Perfect Frenzy.
"
Class {
	#name : 'CGTGFrenzyTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talents' }
CGTGFrenzyTalents >> frenzy [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Frenzy';
		comment: 'Reloading from empty grants 3% Weapon Damage and 3% Rate of Fire per complete 10 rounds of magazine capacity for 9 seconds. The bonus keeps its original value and expiry while active.';
		scope: 'Equipped weapon';
		addGameplayRule: #frenzyRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGFrenzyTalents >> frenzyRule [
	<gameplayRuleSpec>
	^ self frenzyRuleWithRoundsPerStep: 10
]

{ #category : 'gameplay rules' }
CGTGFrenzyTalents >> frenzyRuleWithRoundsPerStep: aCount [
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup rateOfFire weaponTalentGroup)
		build: [ :damage :damageGroup :rate :rateGroup | 
			CGTGFrenzyRule new
				weaponDamage: damage group: damageGroup;
				rateOfFire: rate group: rateGroup;
				roundsPerStep: aCount
					bonusPerStep: 0.03
					durationSeconds: 9;
				yourself ]
]

{ #category : 'talents' }
CGTGFrenzyTalents >> perfectFrenzy [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Frenzy';
		comment: 'Reloading from empty grants 3% Weapon Damage and 3% Rate of Fire per complete 8 rounds of magazine capacity for 9 seconds. The bonus keeps its original value and expiry while active.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectFrenzyRule;
		relatedTo: #frenzy;
		yourself
]

{ #category : 'gameplay rules' }
CGTGFrenzyTalents >> perfectFrenzyRule [
	<gameplayRuleSpec>
	^ self frenzyRuleWithRoundsPerStep: 8
]
