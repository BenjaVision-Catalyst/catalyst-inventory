"
Requests settlement of a scheduled game damage pulse from a deployed gadget.
"
Class {
	#name : 'CGGadgetDamagePulse',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'landing',
		'scheduledAt',
		'radiusMetres'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGadgetDamagePulse class >> from: aLanding scheduledAt: aTime radius: aRadius damage: aDamage [
	^ (self
		kind: #gadgetDamagePulse
		target: aLanding source
		value: aDamage
		confirms: #gadgetPulseApplied)
		initializeLanding: aLanding
		scheduledAt: aTime
		radius: aRadius
]

{ #category : 'initialization' }
CGGadgetDamagePulse >> initializeLanding: aLanding scheduledAt: aTime radius: aRadius [
	landing := aLanding.
	scheduledAt := aTime.
	radiusMetres := aRadius.
	^ self
]

{ #category : 'accessing' }
CGGadgetDamagePulse >> landing [
	^ landing
]

{ #category : 'accessing' }
CGGadgetDamagePulse >> radiusMetres [
	^ radiusMetres
]

{ #category : 'accessing' }
CGGadgetDamagePulse >> scheduledAt [
	^ scheduledAt
]
