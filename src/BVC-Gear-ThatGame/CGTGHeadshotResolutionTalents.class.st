"
Authors Determined and First Blood.
"
Class {
	#name : 'CGTGHeadshotResolutionTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGHeadshotResolutionTalents >> determined [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Determined';
		comment: 'A headshot defeat makes this weapon’s next shot that hits an enemy a guaranteed headshot.';
		scope: 'Equipped weapon';
		addGameplayRule: #determinedRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHeadshotResolutionTalents >> determinedRule [
	<gameplayRuleDefinition>
	^ CGTGDeterminedRule new
		guaranteesCritical: false blocksRetrigger: false;
		yourself
]

{ #category : 'talents' }
CGTGHeadshotResolutionTalents >> firstBlood [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'First Blood';
		comment: 'The first shot from out of combat or after fully reloading from empty deals headshot damage on an enemy hit while scoped at 8x or higher.';
		scope: 'Equipped weapon';
		addGameplayRule: #firstBloodRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHeadshotResolutionTalents >> firstBloodRule [
	<gameplayRuleDefinition>
	^ CGTGFirstBloodRule new
		preparedShots: 1 minimumMagnification: 8;
		yourself
]

{ #category : 'talents' }
CGTGHeadshotResolutionTalents >> perfectFirstBlood [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect First Blood';
		comment: 'The first 2 shots from out of combat or after fully reloading from empty deal headshot damage on an enemy hit while scoped at 8x or higher.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectFirstBloodRule;
		relatedTo: #firstBlood;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHeadshotResolutionTalents >> perfectFirstBloodRule [
	<gameplayRuleDefinition>
	^ CGTGFirstBloodRule new
		preparedShots: 2 minimumMagnification: 8;
		yourself
]

{ #category : 'talents' }
CGTGHeadshotResolutionTalents >> perfectlyDetermined [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Determined';
		comment: 'A headshot defeat makes this weapon’s next shot that hits an enemy a guaranteed critical headshot. A defeat caused by that bonus cannot trigger it again.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyDeterminedRule;
		relatedTo: #determined;
		yourself
]

{ #category : 'gameplay rules' }
CGTGHeadshotResolutionTalents >> perfectlyDeterminedRule [
	<gameplayRuleDefinition>
	^ CGTGDeterminedRule new
		guaranteesCritical: true blocksRetrigger: true;
		yourself
]
