"
Builds Accuracy and Stability from confirmed shots and schedules their reset when firing stops.
"
Class {
	#name : 'CGTGStabilizeRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'accuracy',
		'stability',
		'bonusPerShot',
		'maximumStacks',
		'resetDelaySeconds'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'configuring' }
CGTGStabilizeRule >> accuracy: anAccuracyAttribute stability: aStabilityAttribute [
	self requireCatalogDraft.
	accuracy := anAccuracyAttribute.
	stability := aStabilityAttribute
]

{ #category : 'configuring' }
CGTGStabilizeRule >> bonusPerShot: aBonus maximumStacks: aMaximum resetDelaySeconds: seconds [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aBonus.
	CGAttributeValue validateMagnitude: seconds.
	(aBonus > 0
		and: [ seconds > 0 and: [ aMaximum isInteger and: [ aMaximum > 0 ] ] ])
		ifFalse: [ self error: 'Stabilize needs a positive bonus, stack cap and reset delay' ].
	bonusPerShot := aBonus.
	maximumStacks := aMaximum.
	resetDelaySeconds := seconds
]

{ #category : 'catalog' }
CGTGStabilizeRule >> catalogDependencies [
	^ {accuracy.
		stability}
]

{ #category : 'gameplay' }
CGTGStabilizeRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	^ #()
]

{ #category : 'encounter state' }
CGTGStabilizeRule >> nextStateAfter: anEvent state: previousState origin: aWeapon [
	| activeState |
	(anEvent source == aWeapon
		and: [ #(weaponShot weaponFiringStopped) includes: anEvent kind ])
		ifFalse: [ ^ previousState ].
	activeState := previousState
			ifNotNil: [ :state | (state isActiveAt: anEvent time) ifTrue: [ state ] ].
	anEvent kind == #weaponShot
		ifTrue: [ ^ activeState
				ifNil: [ CGTGStabilizeState stacks: 1 resetAt: nil ]
				ifNotNil: [ :state | state withStackAddedUpTo: maximumStacks ] ].
	^ activeState
		ifNotNil: [ :state | state withResetAt: anEvent time + resetDelaySeconds ]
]

{ #category : 'stats' }
CGTGStabilizeRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| state bonus scope |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	(state isActiveAt: aBuild confirmedServerTime) ifFalse: [ ^ #() ].
	bonus := state stacks * bonusPerShot.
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
