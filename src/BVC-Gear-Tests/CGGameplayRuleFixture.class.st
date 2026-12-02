"
A test rule that executes the action supplied by a gameplay scenario.
"
Class {
	#name : 'CGGameplayRuleFixture',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'action'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'instance creation' }
CGGameplayRuleFixture class >> action: aBlock [
	^ self new
		action: aBlock;
		yourself
]

{ #category : 'accessing' }
CGGameplayRuleFixture >> action: aBlock [
	action := aBlock
]

{ #category : 'evaluation' }
CGGameplayRuleFixture >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ action
		value: anEvent
		value: aBuild
		value: anOrigin
]
