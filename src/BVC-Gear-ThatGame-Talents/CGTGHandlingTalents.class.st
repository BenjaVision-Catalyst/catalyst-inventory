"
Authors weapon talents that apply passive stat changes.
"
Class {
	#name : 'CGTGHandlingTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talents' }
CGTGHandlingTalents >> nearSighted [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Near Sighted';
		comment: 'Increases Stability by 80% and reduces Optimal Range by 35%.';
		scope: 'Equipped weapon';
		addGameplayRule: #nearSightedRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHandlingTalents >> nearSightedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(stability optimalRange weaponTalentGroup)
		build: [ :stability :optimalRange :group | 
			CGStatModifierRule
				contributions: {CGStatContribution
							flat: 0.80
							to: stability
							scope: CGStatScope equippedItem.
						CGStatContribution
							groupBonus: -0.35
							to: optimalRange
							group: group
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGTGHandlingTalents >> unhinged [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Unhinged';
		comment: 'Increases Weapon Damage by 18% and reduces both Stability and Accuracy by 25%.';
		scope: 'Equipped weapon';
		addGameplayRule: #unhingedRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHandlingTalents >> unhingedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage stability accuracy weaponDamageGroup)
		build: [ :weaponDamage :stability :accuracy :group | 
			CGStatModifierRule
				contributions: {CGStatContribution
							groupBonus: 0.18
							to: weaponDamage
							group: group
							scope: CGStatScope equippedItem.
						CGStatContribution
							flat: -0.25
							to: stability
							scope: CGStatScope equippedItem.
						CGStatContribution
							flat: -0.25
							to: accuracy
							scope: CGStatScope equippedItem} ]
]

{ #category : 'calculations' }
CGTGHandlingTalents >> weaponTalentGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Weapon Talent Bonus';
		yourself
]
