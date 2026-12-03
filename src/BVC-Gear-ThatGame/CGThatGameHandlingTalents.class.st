"
Authors weapon talents that apply passive stat changes.
"
Class {
	#name : 'CGThatGameHandlingTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGThatGameHandlingTalents >> nearSighted [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Near Sighted';
		scope: 'Equipped weapon';
		addGameplayRule: #nearSightedRule;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameHandlingTalents >> nearSightedRule [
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
CGThatGameHandlingTalents >> perfectAllegro [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Allegro';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectAllegroRule;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameHandlingTalents >> perfectAllegroRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(rateOfFire weaponTalentGroup)
		build: [ :rateOfFire :group | 
			CGStatModifierRule
				contributions: {CGStatContribution
							groupBonus: 0.15
							to: rateOfFire
							group: group
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGThatGameHandlingTalents >> perfectDistance [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Distance';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectDistanceRule;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameHandlingTalents >> perfectDistanceRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(optimalRange weaponTalentGroup)
		build: [ :optimalRange :group | 
			CGStatModifierRule
				contributions: {CGStatContribution
							groupBonus: 1.0
							to: optimalRange
							group: group
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGThatGameHandlingTalents >> perfectJazzHands [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Jazz Hands';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectJazzHandsRule;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameHandlingTalents >> perfectJazzHandsRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(reloadSpeed)
		build: [ :reloadSpeed | 
			CGStatModifierRule
				contributions: {CGStatContribution
							flat: 0.50
							to: reloadSpeed
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGThatGameHandlingTalents >> perfectlyAccurate [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Accurate';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyAccurateRule;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameHandlingTalents >> perfectlyAccurateRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(accuracy)
		build: [ :accuracy | 
			CGStatModifierRule
				contributions: {CGStatContribution
							flat: 0.80
							to: accuracy
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGThatGameHandlingTalents >> perfectlyNearSighted [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Near Sighted';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyNearSightedRule;
		relatedTo: #nearSighted;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameHandlingTalents >> perfectlyNearSightedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(stability optimalRange weaponTalentGroup)
		build: [ :stability :optimalRange :group | 
			CGStatModifierRule
				contributions: {CGStatContribution
							flat: 1.0
							to: stability
							scope: CGStatScope equippedItem.
						CGStatContribution
							groupBonus: -0.35
							to: optimalRange
							group: group
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGThatGameHandlingTalents >> perfectlyOptimized [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Optimized';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyOptimizedRule;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameHandlingTalents >> perfectlyOptimizedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponHandling)
		build: [ :weaponHandling | 
			CGStatModifierRule
				contributions: {CGStatContribution
							flat: 0.40
							to: weaponHandling
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGThatGameHandlingTalents >> perfectlyUnhinged [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Unhinged';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyUnhingedRule;
		relatedTo: #unhinged;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameHandlingTalents >> perfectlyUnhingedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage stability accuracy weaponDamageGroup)
		build: [ :weaponDamage :stability :accuracy :group | 
			CGStatModifierRule
				contributions: {CGStatContribution
							groupBonus: 0.22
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

{ #category : 'talents' }
CGThatGameHandlingTalents >> unhinged [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Unhinged';
		scope: 'Equipped weapon';
		addGameplayRule: #unhingedRule;
		yourself
]

{ #category : 'gameplay rules' }
CGThatGameHandlingTalents >> unhingedRule [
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
CGThatGameHandlingTalents >> weaponTalentGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Weapon Talent Bonus';
		yourself
]
