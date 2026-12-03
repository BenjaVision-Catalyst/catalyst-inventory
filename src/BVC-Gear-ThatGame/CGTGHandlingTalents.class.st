"
Authors weapon talents that apply passive stat changes.
"
Class {
	#name : 'CGTGHandlingTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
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
CGTGHandlingTalents >> perfectAllegro [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Allegro';
		comment: 'Increases Rate of Fire by 15%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectAllegroRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHandlingTalents >> perfectAllegroRule [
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
CGTGHandlingTalents >> perfectDistance [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Distance';
		comment: 'Increases Optimal Range by 100%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectDistanceRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHandlingTalents >> perfectDistanceRule [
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
CGTGHandlingTalents >> perfectJazzHands [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Jazz Hands';
		comment: 'Increases Reload Speed by 50%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectJazzHandsRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHandlingTalents >> perfectJazzHandsRule [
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
CGTGHandlingTalents >> perfectlyAccurate [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Accurate';
		comment: 'Increases Accuracy by 80%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyAccurateRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHandlingTalents >> perfectlyAccurateRule [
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
CGTGHandlingTalents >> perfectlyExtra [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Extra';
		comment: 'Increases Magazine Capacity by 50%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyExtraRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHandlingTalents >> perfectlyExtraRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(magazineCapacity weaponTalentGroup)
		build: [ :capacity :group | 
			CGStatModifierRule
				contributions: {CGStatContribution
							groupBonus: 0.50
							to: capacity
							group: group
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGTGHandlingTalents >> perfectlyNearSighted [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Near Sighted';
		comment: 'Increases Stability by 100% and reduces Optimal Range by 35%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyNearSightedRule;
		relatedTo: #nearSighted;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHandlingTalents >> perfectlyNearSightedRule [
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
CGTGHandlingTalents >> perfectlyOptimized [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Optimized';
		comment: 'Increases Weapon Handling by 40%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyOptimizedRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHandlingTalents >> perfectlyOptimizedRule [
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
CGTGHandlingTalents >> perfectlyUnhinged [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Unhinged';
		comment: 'Increases Weapon Damage by 22% and reduces both Stability and Accuracy by 25%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyUnhingedRule;
		relatedTo: #unhinged;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHandlingTalents >> perfectlyUnhingedRule [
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
CGTGHandlingTalents >> sportMode [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Sport Mode';
		comment: 'While this weapon is drawn, Movement Speed increases by 20% when no other Movement Speed bonus is active.';
		scope: 'Drawn weapon';
		addGameplayRule: #sportModeRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHandlingTalents >> sportModeRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(movementSpeed movementSpeedGroup)
		build: [ :speed :group | 
			CGTGSportModeRule
				contributions: {CGStatContribution
							groupBonus: 0.20
							to: speed
							group: group
							scope: CGStatScope unrestricted} ]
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
