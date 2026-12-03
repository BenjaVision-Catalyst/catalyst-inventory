"
Authors Overflowing and Perfectly Overflowing.
"
Class {
	#name : 'CGTGOverflowingTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGOverflowingTalents >> overflowing [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Overflowing';
		comment: 'Every third reload from empty doubles this weapon''s base magazine capacity.';
		scope: 'Equipped weapon';
		addGameplayRule: #overflowingRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGOverflowingTalents >> overflowingRule [
	<gameplayRuleDefinition>
	^ CGTGOverflowingRule new
		reloadThreshold: 3 baseCapacityMultiplier: 2;
		yourself
]

{ #category : 'talents' }
CGTGOverflowingTalents >> perfectlyOverflowing [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Overflowing';
		comment: 'Every second reload from empty doubles this weapon''s base magazine capacity.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyOverflowingRule;
		relatedTo: #overflowing;
		yourself
]

{ #category : 'gameplay rules' }
CGTGOverflowingTalents >> perfectlyOverflowingRule [
	<gameplayRuleDefinition>
	^ CGTGOverflowingRule new
		reloadThreshold: 2 baseCapacityMultiplier: 2;
		yourself
]
