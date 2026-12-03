"
Adds Critical Hit Damage for complete intervals of uninterrupted confirmed firing.
"
Class {
	#name : 'CGTGStrainedRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'attribute',
		'bonusPerStack',
		'secondsPerStack',
		'maximumStacks'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'configuring' }
CGTGStrainedRule >> attribute: anAttribute [
	self requireCatalogDraft.
	attribute := anAttribute
]

{ #category : 'configuring' }
CGTGStrainedRule >> bonusPerStack: aBonus secondsPerStack: seconds maximumStacks: aCount [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aBonus.
	CGAttributeValue validateMagnitude: seconds.
	(aBonus > 0 and: [ seconds > 0 and: [ aCount isInteger and: [ aCount > 0 ] ] ])
		ifFalse: [ self error: 'Strained needs a positive bonus, interval and stack cap' ].
	bonusPerStack := aBonus.
	secondsPerStack := seconds.
	maximumStacks := aCount
]

{ #category : 'catalog' }
CGTGStrainedRule >> catalogDependencies [
	^ {attribute}
]

{ #category : 'gameplay' }
CGTGStrainedRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	^ #()
]

{ #category : 'encounter state' }
CGTGStrainedRule >> nextStateAfter: anEvent state: startedAt origin: aWeapon [
	anEvent source == aWeapon ifFalse: [ ^ startedAt ].
	anEvent kind == #weaponFiringStopped ifTrue: [ ^ nil ].
	(anEvent kind == #weaponFiringStarted and: [ startedAt isNil ])
		ifTrue: [ ^ anEvent time ].
	^ startedAt
]

{ #category : 'stats' }
CGTGStrainedRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| startedAt time stacks |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	startedAt := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	time := aBuild confirmedServerTime.
	stacks := 0.
	[ stacks < maximumStacks
		and: [ time >= (startedAt + (secondsPerStack * (stacks + 1))) ] ]
		whileTrue: [ stacks := stacks + 1 ].
	stacks isZero ifTrue: [ ^ #() ].
	^ {CGStatContribution
			flat: stacks * bonusPerStack
			to: attribute
			scope: CGStatScope equippedItem}
]
