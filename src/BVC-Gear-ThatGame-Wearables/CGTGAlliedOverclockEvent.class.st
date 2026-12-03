Class {
	#name : 'CGTGAlliedOverclockEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'invitation'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'instance creation' }
CGTGAlliedOverclockEvent class >> confirmedInvitation: anInvitation at: aTime [
	(anInvitation event notNil
		and: [ anInvitation kind == #offerAlliedOverclock
				and: [ anInvitation target notNil and: [ aTime >= anInvitation event time ] ] ])
		ifFalse: [ self error: 'Expected issued Transference Overclock for the ally' ].
	^ (self
		confirmed: #alliedOverclockReceived
		source: anInvitation event source
		target: anInvitation target
		at: aTime) initializeInvitation: anInvitation
]

{ #category : 'gameplay' }
CGTGAlliedOverclockEvent >> encounterEffectsIn: aBuild [
	| history |
	aBuild confirmedCombatMode == invitation combatMode ifFalse: [ ^ #() ].
	history := aBuild gameplayOutcomes.
	(history
		anySatisfy: [ :entry | (entry event factAt: #overclockInvitation) == invitation ])
		ifTrue: [ ^ #() ].
	(history
		anySatisfy: [ :entry | 
			(entry event factAt: #overclockInvitation) notNil
				and: [ entry event target == self target
						and: [ self time - entry event time < 120
								and: [ entry effects
										anySatisfy: [ :effect | effect rule == (entry event factAt: #overclockInvitation) rule ] ] ] ] ])
		ifTrue: [ ^ #() ].
	^ (invitation rule
		overclockEffectsFor: self target
		in: aBuild
		at: self time
		mode: invitation combatMode)
		collect: [ :effect | 
			effect
				issuedFrom: self
				origin: invitation origin
				rule: invitation rule ]
]

{ #category : 'accessing' }
CGTGAlliedOverclockEvent >> factAt: aName [
	aName == #overclockInvitation ifTrue: [ ^ invitation ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGTGAlliedOverclockEvent >> initializeInvitation: anEffect [
	invitation := anEffect
]
