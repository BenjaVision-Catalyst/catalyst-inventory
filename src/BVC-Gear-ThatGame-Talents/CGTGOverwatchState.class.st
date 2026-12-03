"
Records the current cover interval and the recipients of an active Overwatch grant.
"
Class {
	#name : 'CGTGOverwatchState',
	#superclass : 'CFObject',
	#instVars : [
		'position',
		'enteredAt',
		'recipients',
		'mode',
		'active'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'instance creation' }
CGTGOverwatchState class >> position: aPosition enteredAt: aTime recipients: actors mode: aMode active: aBoolean [
	^ self new
		initializePosition: aPosition
		enteredAt: aTime
		recipients: actors
		mode: aMode
		active: aBoolean
]

{ #category : 'activation' }
CGTGOverwatchState >> activate [
	^ self class
		position: position
		enteredAt: enteredAt
		recipients: recipients
		mode: mode
		active: true
]

{ #category : 'accessing' }
CGTGOverwatchState >> active [
	^ active
]

{ #category : 'accessing' }
CGTGOverwatchState >> activeRecipients [
	^ active ifTrue: [ self recipients ] ifFalse: [ #() ]
]

{ #category : 'accessing' }
CGTGOverwatchState >> enteredAt [
	^ enteredAt
]

{ #category : 'initialization' }
CGTGOverwatchState >> initializePosition: aPosition enteredAt: aTime recipients: actors mode: aMode active: aBoolean [
	position := aPosition.
	enteredAt := aTime.
	recipients := actors asArray copy.
	mode := aMode.
	active := aBoolean.
	^ self
]

{ #category : 'accessing' }
CGTGOverwatchState >> mode [
	^ mode
]

{ #category : 'accessing' }
CGTGOverwatchState >> position [
	^ position
]

{ #category : 'accessing' }
CGTGOverwatchState >> recipients [
	^ recipients copy
]
