Class {
	#name : 'CGTGRuleThemAllState',
	#superclass : 'Object',
	#instVars : [
		'pendingStatus',
		'loadedStatus',
		'chargedRounds'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'instance creation' }
CGTGRuleThemAllState class >> empty [
	^ self new
		initializePending: nil
		loaded: nil
		count: 0
]

{ #category : 'accessing' }
CGTGRuleThemAllState >> chargedRounds [
	^ chargedRounds
]

{ #category : 'transitions' }
CGTGRuleThemAllState >> emptying [
	^ self class new
		initializePending: pendingStatus
		loaded: nil
		count: 0
]

{ #category : 'initialization' }
CGTGRuleThemAllState >> initializePending: aPendingStatus loaded: aLoadedStatus count: aCount [
	chargedRounds
		ifNotNil: [ self error: 'The magazine status has already been initialized' ].
	pendingStatus := aPendingStatus.
	loadedStatus := aLoadedStatus.
	chargedRounds := aCount.
	^ self
]

{ #category : 'accessing' }
CGTGRuleThemAllState >> isEmpty [
	^ pendingStatus isNil and: [ chargedRounds = 0 ]
]

{ #category : 'accessing' }
CGTGRuleThemAllState >> loadedStatus [
	^ loadedStatus
]

{ #category : 'transitions' }
CGTGRuleThemAllState >> loading: someRounds [
	(pendingStatus isNil or: [ someRounds < 2 ]) ifTrue: [ ^ self class empty ].
	^ self class new
		initializePending: nil
		loaded: pendingStatus
		count: someRounds // 2
]

{ #category : 'accessing' }
CGTGRuleThemAllState >> pendingStatus [
	^ pendingStatus
]

{ #category : 'transitions' }
CGTGRuleThemAllState >> remembering: aStatus [
	pendingStatus ifNotNil: [ ^ self ].
	^ self class new
		initializePending: aStatus
		loaded: loadedStatus
		count: chargedRounds
]

{ #category : 'transitions' }
CGTGRuleThemAllState >> spendingRound [
	chargedRounds = 0 ifTrue: [ ^ self ].
	^ self class new
		initializePending: pendingStatus
		loaded: (chargedRounds > 1 ifTrue: [ loadedStatus ])
		count: chargedRounds - 1
]
