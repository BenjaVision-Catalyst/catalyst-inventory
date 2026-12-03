"
Timed target mark that amplifies damage to armour and reduces movement speed.
"
Class {
	#name : 'CGTGSledgehammerMark',
	#superclass : 'CFObject',
	#instVars : [
		'target',
		'startsAt',
		'expiresAt',
		'damageMultiplier',
		'speedMultiplier'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'evaluation' }
CGTGSledgehammerMark class >> activeOn: aTarget at: aTime fromEffects: someEffects [
	| latest |
	someEffects
		do: [ :effect | 
			effect kind == #markWithSledgehammer
				ifTrue: [ | mark |
					mark := effect value.
					((mark isActiveOn: aTarget at: aTime)
						and: [ latest isNil or: [ mark startsAt >= latest startsAt ] ])
						ifTrue: [ latest := mark ] ] ].
	^ latest
]

{ #category : 'instance creation' }
CGTGSledgehammerMark class >> on: aTarget startingAt: aTime for: aDuration damageMultiplier: aDamageMultiplier speedMultiplier: aSpeedMultiplier [
	^ self new
		initializeTarget: aTarget
		startsAt: aTime
		expiresAt: aTime + aDuration
		damageMultiplier: aDamageMultiplier
		speedMultiplier: aSpeedMultiplier
]

{ #category : 'evaluation' }
CGTGSledgehammerMark >> damageMultiplierOn: aTarget layer: aLayer at: aTime [
	^ ((self isActiveOn: aTarget at: aTime)
		and: [ #(armor armorPlating) includes: aLayer ])
		ifTrue: [ damageMultiplier ]
		ifFalse: [ 1 ]
]

{ #category : 'accessing' }
CGTGSledgehammerMark >> expiresAt [
	^ expiresAt
]

{ #category : 'initialization' }
CGTGSledgehammerMark >> initializeTarget: aTarget startsAt: aTime expiresAt: anEndTime damageMultiplier: aDamageMultiplier speedMultiplier: aSpeedMultiplier [
	target := aTarget.
	startsAt := aTime.
	expiresAt := anEndTime.
	damageMultiplier := aDamageMultiplier.
	speedMultiplier := aSpeedMultiplier.
	^ self
]

{ #category : 'testing' }
CGTGSledgehammerMark >> isActiveOn: aTarget at: aTime [
	^ target == aTarget and: [ aTime >= startsAt and: [ aTime < expiresAt ] ]
]

{ #category : 'evaluation' }
CGTGSledgehammerMark >> movementSpeedMultiplierOn: aTarget at: aTime [
	^ (self isActiveOn: aTarget at: aTime)
		ifTrue: [ speedMultiplier ]
		ifFalse: [ 1 ]
]

{ #category : 'accessing' }
CGTGSledgehammerMark >> startsAt [
	^ startsAt
]
