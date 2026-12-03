"
Authors timed firing bonuses for Strained and Perfectly Strained.
"
Class {
	#name : 'CGTGStrainedTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talents' }
CGTGStrainedTalents >> perfectlyStrained [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Strained';
		comment: 'Gain 10% Critical Hit Damage per 0.5 seconds of continuous firing, up to 8 stacks. Stopping clears all stacks.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyStrainedRule;
		relatedTo: #strained;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStrainedTalents >> perfectlyStrainedRule [
	<gameplayRuleSpec>
	^ self strainedRuleWithMaximumStacks: 8
]

{ #category : 'talents' }
CGTGStrainedTalents >> strained [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Strained';
		comment: 'Gain 10% Critical Hit Damage per 0.5 seconds of continuous firing, up to 5 stacks. Stopping clears all stacks.';
		scope: 'Equipped weapon';
		addGameplayRule: #strainedRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStrainedTalents >> strainedRule [
	<gameplayRuleSpec>
	^ self strainedRuleWithMaximumStacks: 5
]

{ #category : 'gameplay rules' }
CGTGStrainedTalents >> strainedRuleWithMaximumStacks: aCount [
	^ CGGameplayRuleSpec
		references: #(criticalHitDamage)
		build: [ :damage | 
			CGTGStrainedRule new
				attribute: damage;
				bonusPerStack: 0.10
					secondsPerStack: 0.5
					maximumStacks: aCount;
				yourself ]
]
