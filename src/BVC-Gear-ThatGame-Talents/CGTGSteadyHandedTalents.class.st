"
Authors Steady Handed and Perfectly Steady Handed.
"
Class {
	#name : 'CGTGSteadyHandedTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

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
