"
Tier stack expiries and overcharge cooldown for one carried weapon.
"
Class {
	#name : 'CGTGFuturePerfectState',
	#superclass : 'CFObject',
	#instVars : [
		'stackExpiries',
		'overchargeReadyAt'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'instance creation' }
CGTGFuturePerfectState class >> stackExpiries: someExpiries overchargeReadyAt: aTime [
	^ self new initializeStackExpiries: someExpiries overchargeReadyAt: aTime
]

{ #category : 'evaluation' }
CGTGFuturePerfectState >> activeStackExpiriesAt: aTime [
	^ stackExpiries select: [ :expiry | aTime < expiry ]
]

{ #category : 'evaluation' }
CGTGFuturePerfectState >> canOverchargeAt: aTime [
	^ overchargeReadyAt isNil or: [ aTime >= overchargeReadyAt ]
]

{ #category : 'initialization' }
CGTGFuturePerfectState >> initializeStackExpiries: someExpiries overchargeReadyAt: aTime [
	stackExpiries := someExpiries asArray.
	overchargeReadyAt := aTime.
	^ self
]

{ #category : 'accessing' }
CGTGFuturePerfectState >> overchargeReadyAt [
	^ overchargeReadyAt
]
