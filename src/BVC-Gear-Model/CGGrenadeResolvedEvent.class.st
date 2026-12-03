"
Confirms the combined enemy defeats from one owned game grenade.
"
Class {
	#name : 'CGGrenadeResolvedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'defeats'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGrenadeResolvedEvent class >> confirmedFor: aGrenade thrownBy: aWearer defeats: aCount at: aTime [
	(aGrenade notNil and: [ aWearer notNil ])
		ifFalse: [ self error: 'Expected the game grenade and its owner' ].
	(aCount isInteger and: [ aCount >= 0 ])
		ifFalse: [ self error: 'Expected a nonnegative number of enemy defeats' ].
	^ (self
		confirmed: #grenadeResolved
		source: aGrenade
		target: aWearer
		at: aTime) initializeDefeats: aCount
]

{ #category : 'facts' }
CGGrenadeResolvedEvent >> factAt: aName [
	aName == #grenadeDefeats ifTrue: [ ^ defeats ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGrenadeResolvedEvent >> initializeDefeats: aCount [
	defeats := aCount.
	^ self
]
