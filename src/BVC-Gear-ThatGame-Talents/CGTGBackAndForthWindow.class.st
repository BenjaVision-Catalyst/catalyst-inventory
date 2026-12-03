"
The selected Back and Forth bonus and expiry for the build.
"
Class {
	#name : 'CGTGBackAndForthWindow',
	#superclass : 'Object',
	#instVars : [
		'rule',
		'origin',
		'contributions',
		'expiresAt'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'instance creation' }
CGTGBackAndForthWindow class >> rule: aRule origin: anOrigin contributions: someContributions expiresAt: anExpiry [
	^ self new
		initializeRule: aRule
		origin: anOrigin
		contributions: someContributions
		expiresAt: anExpiry
]

{ #category : 'accessing' }
CGTGBackAndForthWindow >> contributions [
	^ contributions copy
]

{ #category : 'initialization' }
CGTGBackAndForthWindow >> initializeRule: aRule origin: anOrigin contributions: someContributions expiresAt: anExpiry [
	rule := aRule.
	origin := anOrigin.
	contributions := someContributions asArray copy.
	expiresAt := anExpiry.
	^ self
]

{ #category : 'testing' }
CGTGBackAndForthWindow >> isActiveAt: aTime for: aRule origin: anOrigin [
	^ rule == aRule and: [ origin == anOrigin and: [ aTime < expiresAt ] ]
]
