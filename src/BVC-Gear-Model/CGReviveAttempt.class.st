Class {
	#name : 'CGReviveAttempt',
	#superclass : 'CFObject',
	#instVars : [
		'reviver',
		'revived',
		'method'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGReviveAttempt class >> reviver: aReviver revived: aRevived method: aMethod [
	(aReviver isNil or: [ aRevived isNil ])
		ifTrue: [ self error: 'Expected both revive participants' ].
	(#(manual hive) includes: aMethod)
		ifFalse: [ self error: 'Expected a manual or Hive revive' ].
	(aMethod == #manual and: [ aReviver == aRevived ])
		ifTrue: [ self error: 'Manual revives need two participants' ].
	^ self new
		initializeReviver: aReviver
		revived: aRevived
		method: aMethod
]

{ #category : 'initialization' }
CGReviveAttempt >> initializeReviver: aReviver revived: aRevived method: aMethod [
	reviver := aReviver.
	revived := aRevived.
	method := aMethod.
	^ self
]

{ #category : 'accessing' }
CGReviveAttempt >> participants [
	^ reviver == revived
		ifTrue: [ {reviver} ]
		ifFalse: [ {reviver.
				revived} ]
]

{ #category : 'accessing' }
CGReviveAttempt >> reviveMethod [
	^ method
]

{ #category : 'accessing' }
CGReviveAttempt >> revived [
	^ revived
]

{ #category : 'accessing' }
CGReviveAttempt >> reviver [
	^ reviver
]
