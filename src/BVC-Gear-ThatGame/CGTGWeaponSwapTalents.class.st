"
Authors Finisher and Back and Forth.
"
Class {
	#name : 'CGTGWeaponSwapTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGWeaponSwapTalents >> backAndForth [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Back and Forth';
		comment: 'Swapping to this weapon grants 10% Rate of Fire and 9% Weapon Damage for 10 seconds. Swapping away grants 5% Rate of Fire and 4.5% Weapon Damage for 10 seconds. A new Back and Forth bonus replaces the previous one.';
		scope: 'Equipped weapons';
		addGameplayRule: #backAndForthRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGWeaponSwapTalents >> backAndForthRule [
	<gameplayRuleSpec>
	^ self backAndForthRuleWithIncomingRate: 0.10 incomingDamage: 0.09
]

{ #category : 'gameplay rules' }
CGTGWeaponSwapTalents >> backAndForthRuleWithIncomingRate: rateBonus incomingDamage: damageBonus [
	^ CGGameplayRuleSpec
		references: #(rateOfFire weaponTalentGroup weaponDamage weaponDamageGroup)
		build: [ :rate :rateGroup :damage :damageGroup | 
			| scope |
			scope := CGStatScope unrestricted.
			(CGTGBackAndForthRule
				contributions: {CGStatContribution
							groupBonus: rateBonus
							to: rate
							group: rateGroup
							scope: scope.
						CGStatContribution
							groupBonus: damageBonus
							to: damage
							group: damageGroup
							scope: scope})
				outgoingContributions: {CGStatContribution
								groupBonus: 0.05
								to: rate
								group: rateGroup
								scope: scope.
							CGStatContribution
								groupBonus: 0.045
								to: damage
								group: damageGroup
								scope: scope}
					durationSeconds: 10;
				yourself ]
]

{ #category : 'talents' }
CGTGWeaponSwapTalents >> finisher [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Finisher';
		comment: 'Swap away less than 10 seconds after defeating an enemy with this weapon to gain 30% Critical Hit Chance and 30% Critical Hit Damage for 15 seconds.';
		scope: 'Equipped weapons';
		addGameplayRule: #finisherRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGWeaponSwapTalents >> finisherRule [
	<gameplayRuleSpec>
	^ self finisherRuleWithCriticalHitChance: 0.30 criticalHitDamage: 0.30
]

{ #category : 'gameplay rules' }
CGTGWeaponSwapTalents >> finisherRuleWithCriticalHitChance: chanceBonus criticalHitDamage: damageBonus [
	^ CGGameplayRuleSpec
		references: #(criticalHitChance criticalHitDamage)
		build: [ :chance :damage | 
			| scope |
			scope := CGStatScope unrestricted.
			(CGTGFinisherRule
				contributions: {CGStatContribution
							flat: chanceBonus
							to: chance
							scope: scope.
						CGStatContribution
							flat: damageBonus
							to: damage
							scope: scope})
				killWindowSeconds: 10 durationSeconds: 15;
				yourself ]
]

{ #category : 'talents' }
CGTGWeaponSwapTalents >> perfectBackAndForth [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Back and Forth';
		comment: 'Swapping to this weapon grants 13% Rate of Fire and 12% Weapon Damage for 10 seconds. Swapping away grants 5% Rate of Fire and 4.5% Weapon Damage for 10 seconds. A new Back and Forth bonus replaces the previous one.';
		scope: 'Equipped weapons';
		addGameplayRule: #perfectBackAndForthRule;
		relatedTo: #backAndForth;
		yourself
]

{ #category : 'gameplay rules' }
CGTGWeaponSwapTalents >> perfectBackAndForthRule [
	<gameplayRuleSpec>
	^ self backAndForthRuleWithIncomingRate: 0.13 incomingDamage: 0.12
]

{ #category : 'talents' }
CGTGWeaponSwapTalents >> perfectFinisher [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Finisher';
		comment: 'Swap away less than 10 seconds after defeating an enemy with this weapon to gain 35% Critical Hit Chance and 40% Critical Hit Damage for 15 seconds.';
		scope: 'Equipped weapons';
		addGameplayRule: #perfectFinisherRule;
		relatedTo: #finisher;
		yourself
]

{ #category : 'gameplay rules' }
CGTGWeaponSwapTalents >> perfectFinisherRule [
	<gameplayRuleSpec>
	^ self finisherRuleWithCriticalHitChance: 0.35 criticalHitDamage: 0.40
]

{ #category : 'talents' }
CGTGWeaponSwapTalents >> perfectUnwavering [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Unwavering';
		comment: 'Swapping to this weapon grants 400% Weapon Handling for 5 seconds. Defeats with it refresh the active bonus. Swapping away disables Unwavering on all your weapons for 5 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectUnwaveringRule;
		relatedTo: #unwavering;
		yourself
]

{ #category : 'gameplay rules' }
CGTGWeaponSwapTalents >> perfectUnwaveringRule [
	<gameplayRuleSpec>
	^ self unwaveringRuleWithHandling: 4
]

{ #category : 'talents' }
CGTGWeaponSwapTalents >> unwavering [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Unwavering';
		comment: 'Swapping to this weapon grants 300% Weapon Handling for 5 seconds. Defeats with it refresh the active bonus. Swapping away disables Unwavering on all your weapons for 5 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #unwaveringRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGWeaponSwapTalents >> unwaveringRule [
	<gameplayRuleSpec>
	^ self unwaveringRuleWithHandling: 3
]

{ #category : 'gameplay rules' }
CGTGWeaponSwapTalents >> unwaveringRuleWithHandling: aBonus [
	^ CGGameplayRuleSpec
		references: #(weaponHandling)
		build: [ :handling | 
			CGTGUnwaveringRule
				contributions: {CGStatContribution
							flat: aBonus
							to: handling
							scope: CGStatScope equippedItem} ]
]
