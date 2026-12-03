"
Authors Steady Handed and Perfectly Steady Handed.
"
Class {
	#name : 'CGTGSteadyHandedTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGSteadyHandedTalents >> perfectlySteadyHanded [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Steady Handed';
		comment: 'Each hit adds a stack of 1% Accuracy and 1% Stability. At 75 stacks, consume them to refill the magazine.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlySteadyHandedRule;
		relatedTo: #steadyHanded;
		yourself
]

{ #category : 'gameplay rules' }
CGTGSteadyHandedTalents >> perfectlySteadyHandedRule [
	<gameplayRuleSpec>
	^ self steadyHandedRuleWithRefillAt: 75
]

{ #category : 'talents' }
CGTGSteadyHandedTalents >> steadyHanded [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Steady Handed';
		comment: 'Each hit adds a stack of 1% Accuracy and 1% Stability. At 100 stacks, consume them to refill the magazine.';
		scope: 'Equipped weapon';
		addGameplayRule: #steadyHandedRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGSteadyHandedTalents >> steadyHandedRule [
	<gameplayRuleSpec>
	^ self steadyHandedRuleWithRefillAt: 100
]

{ #category : 'gameplay rules' }
CGTGSteadyHandedTalents >> steadyHandedRuleWithRefillAt: aStackCount [
	^ CGGameplayRuleSpec
		references: #(accuracy stability)
		build: [ :accuracy :stability | 
			CGTGSteadyHandedRule new
				accuracy: accuracy stability: stability;
				bonusPerStack: 0.01 refillAt: aStackCount;
				yourself ]
]
