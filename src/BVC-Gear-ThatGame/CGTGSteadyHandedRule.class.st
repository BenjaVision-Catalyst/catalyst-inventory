"
Counts confirmed hits for handling bonuses and spends the stacks on a magazine refill.
"
Class {
	#name : 'CGTGSteadyHandedRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'accuracy',
		'stability',
		'bonusPerStack',
		'refillStacks'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'configuring' }
CGTGSteadyHandedRule >> accuracy: anAccuracyAttribute stability: aStabilityAttribute [
	self requireCatalogDraft.
	accuracy := anAccuracyAttribute.
	stability := aStabilityAttribute
]

{ #category : 'configuring' }
CGTGSteadyHandedRule >> bonusPerStack: aBonus refillAt: aStackCount [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aBonus.
	(aBonus > 0 and: [ aStackCount isInteger and: [ aStackCount > 0 ] ])
		ifFalse: [ self error: 'Steady Handed needs a positive bonus and refill threshold' ].
	bonusPerStack := aBonus.
	refillStacks := aStackCount
]

{ #category : 'catalog' }
CGTGSteadyHandedRule >> catalogDependencies [
	^ {accuracy.
		stability}
]

{ #category : 'testing' }
CGTGSteadyHandedRule >> countsHit: anEvent from: aWeapon [
	^ anEvent kind == #weaponHit
		and: [ anEvent source == aWeapon and: [ anEvent target notNil ] ]
]

{ #category : 'gameplay' }
CGTGSteadyHandedRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| stacks |
	(self countsHit: anEvent from: aWeapon) ifFalse: [ ^ #() ].
	stacks := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ 0 ].
	stacks + 1 = refillStacks ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #refillMagazine
			target: aWeapon
			value: nil
			confirms: #magazineRefilled}
]

{ #category : 'encounter state' }
CGTGSteadyHandedRule >> nextStateAfter: anEvent state: previousStacks origin: aWeapon [
	| stacks |
	(self countsHit: anEvent from: aWeapon) ifFalse: [ ^ previousStacks ].
	stacks := (previousStacks ifNil: [ 0 ]) + 1.
	^ stacks = refillStacks ifFalse: [ stacks ]
]

{ #category : 'stats' }
CGTGSteadyHandedRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| stacks bonus scope |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	stacks := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	bonus := stacks * bonusPerStack.
	scope := CGStatScope equippedItem.
	^ {CGStatContribution
			flat: bonus
			to: accuracy
			scope: scope.
		CGStatContribution
			flat: bonus
			to: stability
			scope: scope}
]
