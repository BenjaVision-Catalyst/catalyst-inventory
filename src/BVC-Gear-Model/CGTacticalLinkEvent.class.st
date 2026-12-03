Class {
	#name : 'CGTacticalLinkEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'wearer',
		'attackerDistance',
		'wearerDistance',
		'targetStatusAffected',
		'targetOutOfCover'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGTacticalLinkEvent class >> confirmedFrom: anAlly to: anEnemy wearer: aWearer at: aTime [
	(anAlly notNil
		and: [ anEnemy notNil and: [ aWearer notNil and: [ anAlly ~~ aWearer ] ] ])
		ifFalse: [ self
				error: 'Expected the specialist, a distinct confirmed party member and their enemy target' ].
	^ (self
		confirmed: #tacticalLinkObserved
		source: anAlly
		target: anEnemy
		at: aTime) initializeWearer: aWearer
]

{ #category : 'accessing' }
CGTacticalLinkEvent >> factAt: aName [
	aName == #wearer ifTrue: [ ^ wearer ].
	aName == #attackerDistance ifTrue: [ ^ attackerDistance ].
	aName == #wearerDistance ifTrue: [ ^ wearerDistance ].
	aName == #targetStatusAffected ifTrue: [ ^ targetStatusAffected ].
	aName == #targetOutOfCover ifTrue: [ ^ targetOutOfCover ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGTacticalLinkEvent >> initializeWearer: aWearer [
	wearer := aWearer.
	^ self
]

{ #category : 'configuration' }
CGTacticalLinkEvent >> withTargetDistanceFromAttacker: fromAttacker fromWearer: fromWearer [
	(attackerDistance isNil and: [ wearerDistance isNil ])
		ifFalse: [ self error: 'This tactical link observation already has distances' ].
	CGAttributeValue validateMagnitude: fromAttacker.
	CGAttributeValue validateMagnitude: fromWearer.
	(fromAttacker < 0 or: [ fromWearer < 0 ])
		ifTrue: [ self error: 'Expected nonnegative confirmed target distances' ].
	attackerDistance := fromAttacker.
	wearerDistance := fromWearer.
	^ self
]

{ #category : 'configuration' }
CGTacticalLinkEvent >> withTargetStatusAffected: affected outOfCover: outOfCover [
	(targetStatusAffected isNil and: [ targetOutOfCover isNil ])
		ifFalse: [ self error: 'This tactical link observation already has a target state' ].
	((#(true false) includes: affected) and: [ #(true false) includes: outOfCover ])
		ifFalse: [ self error: 'Expected confirmed target status and cover facts' ].
	targetStatusAffected := affected.
	targetOutOfCover := outOfCover.
	^ self
]
