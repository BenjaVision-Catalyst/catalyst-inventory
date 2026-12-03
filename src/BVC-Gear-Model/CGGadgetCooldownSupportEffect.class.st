"
Carries a cooldown reduction grant to an allied recipient.
"
Class {
	#name : 'CGGadgetCooldownSupportEffect',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'coverageStartedAt',
		'secondsPerSecond'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGadgetCooldownSupportEffect class >> to: aRecipient from: start until: finish secondsPerSecond: rate [
	CGAttributeValue validateMagnitude: rate.
	CGGameplayEvent validateTime: start.
	CGGameplayEvent validateTime: finish.
	(aRecipient notNil and: [ rate > 0 and: [ finish > start ] ])
		ifFalse: [ self error: 'Expected a recipient, positive rate and elapsed support interval' ].
	^ (self
		kind: #grantGadgetCooldownSupport
		target: aRecipient
		value: (finish - start) * rate) initializeCoverageFrom: start rate: rate
]

{ #category : 'accessing' }
CGGadgetCooldownSupportEffect >> cooldownSupportSeconds [
	^ self value
]

{ #category : 'initialization' }
CGGadgetCooldownSupportEffect >> initializeCoverageFrom: start rate: rate [
	coverageStartedAt := start.
	secondsPerSecond := rate.
	^ self
]

{ #category : 'cooldown effects' }
CGGadgetCooldownSupportEffect >> secondsForCooldown: aTimer [
	^ (aTimer coolingSecondsFrom: coverageStartedAt until: self event time)
		* secondsPerSecond
]
