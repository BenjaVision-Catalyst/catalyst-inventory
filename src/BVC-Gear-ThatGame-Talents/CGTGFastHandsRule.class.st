"
Accumulates a reload speed bonus from confirmed critical hits by a carried weapon.
"
Class {
	#name : 'CGTGFastHandsRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'reloadSpeed',
		'bonusPerHit',
		'maximumStacks'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'configuring' }
CGTGFastHandsRule >> bonusPerHit: aBonus maximumStacks: aCount [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aBonus.
	(aBonus > 0 and: [ aCount isInteger and: [ aCount > 0 ] ])
		ifFalse: [ self error: 'Fast Hands needs a positive bonus and stack cap' ].
	bonusPerHit := aBonus.
	maximumStacks := aCount
]

{ #category : 'catalog' }
CGTGFastHandsRule >> catalogDependencies [
	^ {reloadSpeed}
]

{ #category : 'gameplay' }
CGTGFastHandsRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	^ #()
]

{ #category : 'encounter state' }
CGTGFastHandsRule >> nextStateAfter: anEvent state: previousStacks origin: aWeapon [
	(anEvent kind == #weaponHit
		and: [ anEvent source == aWeapon
				and: [ anEvent target notNil and: [ (anEvent factAt: #critical) == true ] ] ])
		ifFalse: [ ^ previousStacks ].
	^ (previousStacks ifNil: [ 0 ]) + 1 min: maximumStacks
]

{ #category : 'configuring' }
CGTGFastHandsRule >> reloadSpeed: anAttribute [
	self requireCatalogDraft.
	reloadSpeed := anAttribute
]

{ #category : 'stats' }
CGTGFastHandsRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| stacks |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	stacks := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	^ {CGStatContribution
			flat: stacks * bonusPerHit
			to: reloadSpeed
			scope: CGStatScope equippedItem}
]
