Class {
	#name : 'CGTGMantisState',
	#superclass : 'Object',
	#instVars : [
		'scoped',
		'pendingDecoy'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'instance creation' }
CGTGMantisState class >> empty [
	^ self new initializeScoped: false pendingDecoy: nil
]

{ #category : 'accessing' }
CGTGMantisState >> asRuleState [
	^ (scoped or: [ pendingDecoy notNil ]) ifTrue: [ self ]
]

{ #category : 'initialization' }
CGTGMantisState >> initializeScoped: aBoolean pendingDecoy: aDecoy [
	scoped ifNotNil: [ self error: 'Mantis state is already initialized' ].
	scoped := aBoolean.
	pendingDecoy := aDecoy.
	^ self
]

{ #category : 'accessing' }
CGTGMantisState >> isScoped [
	^ scoped
]

{ #category : 'accessing' }
CGTGMantisState >> pendingDecoy [
	^ pendingDecoy
]

{ #category : 'transitions' }
CGTGMantisState >> pendingDecoy: aDecoy [
	pendingDecoy == aDecoy ifTrue: [ ^ self ].
	^ self class new initializeScoped: scoped pendingDecoy: aDecoy
]

{ #category : 'transitions' }
CGTGMantisState >> scoped: aBoolean [
	scoped == aBoolean ifTrue: [ ^ self ].
	^ self class new initializeScoped: aBoolean pendingDecoy: pendingDecoy
]
