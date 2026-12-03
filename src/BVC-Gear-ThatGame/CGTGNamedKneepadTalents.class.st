"
Declares the named kneepad talents.
"
Class {
	#name : 'CGTGNamedKneepadTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGNamedKneepadTalents >> bewildered [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Bewildered';
		comment: 'Redirects 50% of weapon damage to one other enemy within 30 metres. The original target takes the full hit when no other enemy is eligible or the hit is against an Armor Plate.';
		scope: 'Equipped kneepads';
		addGameplayRule: #bewilderedRule;
		yourself
]

{ #category : 'talent rules' }
CGTGNamedKneepadTalents >> bewilderedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGBewilderedRule new ]
]

{ #category : 'talents' }
CGTGNamedKneepadTalents >> flurry [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Flurry';
		comment: 'Applying a status effect to an enemy also applies Snowfall to that enemy.';
		scope: 'Equipped kneepads';
		addGameplayRule: #flurryRule;
		yourself
]

{ #category : 'talent rules' }
CGTGNamedKneepadTalents >> flurryRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGFlurryRule new ]
]
