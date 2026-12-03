"
Authors Stabilize and Perfect Stabilize.
"
Class {
	#name : 'CGTGStabilizeTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talents' }
CGTGStabilizeTalents >> perfectStabilize [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Stabilize';
		comment: 'Each shot adds 1% Accuracy and 1% Stability, up to 75% each. Both bonuses reset 6 seconds after firing stops, even if firing resumes.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectStabilizeRule;
		relatedTo: #stabilize;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStabilizeTalents >> perfectStabilizeRule [
	<gameplayRuleSpec>
	^ self stabilizeRuleWithMaximumStacks: 75 resetDelaySeconds: 6
]

{ #category : 'talents' }
CGTGStabilizeTalents >> stabilize [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Stabilize';
		comment: 'Each shot adds 1% Accuracy and 1% Stability, up to 60% each. Both bonuses reset 4 seconds after firing stops, even if firing resumes.';
		scope: 'Equipped weapon';
		addGameplayRule: #stabilizeRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStabilizeTalents >> stabilizeRule [
	<gameplayRuleSpec>
	^ self stabilizeRuleWithMaximumStacks: 60 resetDelaySeconds: 4
]

{ #category : 'gameplay rules' }
CGTGStabilizeTalents >> stabilizeRuleWithMaximumStacks: aMaximum resetDelaySeconds: seconds [
	^ CGGameplayRuleSpec
		references: #(accuracy stability)
		build: [ :accuracy :stability | 
			CGTGStabilizeRule new
				accuracy: accuracy stability: stability;
				bonusPerShot: 0.01
					maximumStacks: aMaximum
					resetDelaySeconds: seconds;
				yourself ]
]
