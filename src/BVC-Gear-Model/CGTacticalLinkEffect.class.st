Class {
	#name : 'CGTacticalLinkEffect',
	#superclass : 'CGGameplayEffect',
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGTacticalLinkEffect class >> grant: someContributions to: anAlly [
	^ self
		kind: #tacticalLinkBonus
		target: anAlly
		value: someContributions asArray copy
		confirms: #tacticalLinkApplied
]

{ #category : 'calculating' }
CGTacticalLinkEffect >> timedStatContributionsForContext: aContext at: aTime [
	| observation |
	observation := self event.
	(observation notNil
		and: [ observation time = aTime
				and: [ aContext recipient == self target
						and: [ aContext damageTarget == observation target ] ] ])
		ifFalse: [ ^ #() ].
	^ self value copy
]

{ #category : 'calculating' }
CGTacticalLinkEffect >> timedStatStackingKey [
	^ self origin
]
