Class {
	#name : 'CGTGExoticShotgunTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Weapons'
}

{ #category : 'definitions' }
CGTGExoticShotgunTalents >> capitulate [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Capitulate';
		comment: 'Each pellet that hits an enemy reduces its Movement Speed by 4% for 5 seconds. A new hit reapplies the effect using the new pellet count.';
		scope: 'Equipped weapon';
		addGameplayRule: #capitulateRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotgunTalents >> capitulateRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(movementSpeed movementSpeedGroup)
		build: [ :speed :group | CGTGCapitulateRule new movementSpeed: speed group: group ]
]

{ #category : 'definitions' }
CGTGExoticShotgunTalents >> sandman [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Sandman';
		comment: 'A melee hit instantly defeats a non-elite enemy. The effect has a 15-second cooldown.';
		scope: 'Equipped weapon';
		addGameplayRule: #sandmanRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotgunTalents >> sandmanRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGSandmanRule new ]
]

{ #category : 'definitions' }
CGTGExoticShotgunTalents >> septicShock [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Septic Shock';
		comment: 'Hits apply venom stacks that last 10 seconds. Crossing 2, 4, and 6 stacks applies Poison, Disorient, and Shock respectively. Status duration depends on the fraction of pellets landed. At 8 stacks the target takes 20% more damage from all sources. Reaching the cap of 9 refreshes that debuff.';
		scope: 'Equipped weapon';
		addGameplayRule: #septicShockRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticShotgunTalents >> septicShockRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(damageTaken)
		build: [ :stat | 
			CGTGSepticShockRule new
				damageTaken: stat;
				yourself ]
]
