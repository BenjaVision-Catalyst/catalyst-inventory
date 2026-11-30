"
Shared Mosquito Song stacks for the participating players in one combat encounter.
"
Class {
	#name : 'CIMosquitoSongEncounter',
	#superclass : 'CFObject',
	#instVars : [
		'stacksByTarget',
		'lastTime'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'private' }
CIMosquitoSongEncounter >> advanceTo: seconds [
	(seconds isNumber
		and: [ seconds >= 0 and: [ lastTime isNil or: [ seconds >= lastTime ] ] ])
		ifFalse: [ self error: 'Mosquito Song encounter time must advance monotonically' ].
	lastTime := seconds.
	stacksByTarget keys
		do: [ :targetId | 
			| expiries |
			expiries := stacksByTarget at: targetId.
			expiries removeAllSuchThat: [ :expiry | expiry <= seconds ].
			expiries ifEmpty: [ stacksByTarget removeKey: targetId ] ]
]

{ #category : 'initialization' }
CIMosquitoSongEncounter >> initialize [
	super initialize.
	stacksByTarget := Dictionary new
]

{ #category : 'combat' }
CIMosquitoSongEncounter >> recordHitOn: targetId by: agentId at: seconds parameters: parameters [
	| expiries |
	self advanceTo: seconds.
	expiries := stacksByTarget
			at: targetId copy
			ifAbsentPut: [ OrderedCollection new ].
	expiries add: seconds + (parameters at: #stackDurationSeconds).
	expiries size < (parameters at: #activationStacks) ifTrue: [ ^ nil ].
	stacksByTarget removeAll.
	^ CIMosquitoSongActivation
		target: targetId
		forcedAgent: agentId
		expiresAt: seconds + (parameters at: #effectDurationSeconds)
		armorDamageMultiplier: (parameters at: #armorDamageMultiplier)
]

{ #category : 'combat' }
CIMosquitoSongEncounter >> stackCountOn: targetId at: seconds [
	self advanceTo: seconds.
	^ (stacksByTarget at: targetId ifAbsent: [ #() ]) size
]
