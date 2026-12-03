"
Authors Fast Hands and Perfect Fast Hands.
"
Class {
	#name : 'CGTGFastHandsTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGFastHandsTalents >> fastHands [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Fast Hands';
		comment: 'Each critical hit adds a stack of 3% Reload Speed, up to 40 stacks.';
		scope: 'Equipped weapon';
		addGameplayRule: #fastHandsRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGFastHandsTalents >> fastHandsRule [
	<gameplayRuleSpec>
	^ self fastHandsRuleWithBonus: 0.03
]

{ #category : 'gameplay rules' }
CGTGFastHandsTalents >> fastHandsRuleWithBonus: aBonus [
	^ CGGameplayRuleSpec
		references: #(reloadSpeed)
		build: [ :reloadSpeed | 
			CGTGFastHandsRule new
				reloadSpeed: reloadSpeed;
				bonusPerHit: aBonus maximumStacks: 40;
				yourself ]
]

{ #category : 'talents' }
CGTGFastHandsTalents >> perfectFastHands [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Fast Hands';
		comment: 'Each critical hit adds a stack of 5% Reload Speed, up to 40 stacks.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectFastHandsRule;
		relatedTo: #fastHands;
		yourself
]

{ #category : 'gameplay rules' }
CGTGFastHandsTalents >> perfectFastHandsRule [
	<gameplayRuleSpec>
	^ self fastHandsRuleWithBonus: 0.05
]
