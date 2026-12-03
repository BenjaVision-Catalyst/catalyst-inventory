"
Authors Overflowing and Perfectly Overflowing.
"
Class {
	#name : 'CGTGOverflowingTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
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
