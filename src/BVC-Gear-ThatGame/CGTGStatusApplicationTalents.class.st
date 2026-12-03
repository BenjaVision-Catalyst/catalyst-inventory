"
Authors Perpetuation and Sledgehammer.
"
Class {
	#name : 'CGTGStatusApplicationTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGStatusApplicationTalents >> perfectPerpetuation [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Perpetuation';
		comment: 'Headshots grant 75% more damage and duration to the next status effect you apply. Cooldown is 16 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectPerpetuationRule;
		relatedTo: #perpetuation;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusApplicationTalents >> perfectPerpetuationRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #()
		build: [ CGTGPerpetuationRule new
				bonus: 0.75 cooldown: 16;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusApplicationTalents >> perfectSledgehammer [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Sledgehammer';
		comment: 'Grenade damage marks the target for 10 seconds. The target takes 40% more armour damage from all sources and moves 10% slower.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectSledgehammerRule;
		relatedTo: #sledgehammer;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusApplicationTalents >> perfectSledgehammerRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #()
		build: [ CGTGSledgehammerRule new
				damageBonus: 0.40 speedReduction: 0.10;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusApplicationTalents >> perpetuation [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perpetuation';
		comment: 'Headshots grant 75% more damage and duration to the next status effect you apply. Cooldown is 20 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #perpetuationRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusApplicationTalents >> perpetuationRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #()
		build: [ CGTGPerpetuationRule new
				bonus: 0.75 cooldown: 20;
				yourself ]
]

{ #category : 'talents' }
CGTGStatusApplicationTalents >> sledgehammer [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Sledgehammer';
		comment: 'Grenade damage marks the target for 10 seconds. The target takes 15% more armour damage from all sources and moves 20% slower.';
		scope: 'Equipped weapon';
		addGameplayRule: #sledgehammerRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStatusApplicationTalents >> sledgehammerRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #()
		build: [ CGTGSledgehammerRule new
				damageBonus: 0.15 speedReduction: 0.20;
				yourself ]
]
