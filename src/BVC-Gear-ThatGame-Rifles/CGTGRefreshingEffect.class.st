"
A Cooler grant that exposes its remaining stacks on the confirmed timeline.
"
Class {
	#name : 'CGTGRefreshingEffect',
	#superclass : 'CGTimedStatEffect',
	#category : 'BVC-Gear-ThatGame-Rifles',
	#package : 'BVC-Gear-ThatGame-Rifles'
}

{ #category : 'decay' }
CGTGRefreshingEffect class >> stackDecaySeconds [
	^ 2
]

{ #category : 'decay' }
CGTGRefreshingEffect class >> stacksExpiringAt: anExpiry at: aTime [
	^ ((anExpiry - aTime) / self stackDecaySeconds) ceiling max: 0
]

{ #category : 'decay' }
CGTGRefreshingEffect >> stacksAt: aTime [
	(self event isNil or: [ aTime < self event time ]) ifTrue: [ ^ 0 ].
	^ self class stacksExpiringAt: self expiresAt at: aTime
]

{ #category : 'stats' }
CGTGRefreshingEffect >> timedStatReplacementKey [
	^ CGTGRefreshingEffect
]
