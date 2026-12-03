"
Records a confirmed event and the effects Gear issued for it.
"
Class {
	#name : 'CGGameplayOutcome',
	#superclass : 'CFObject',
	#instVars : [
		'event',
		'effects'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGGameplayOutcome class >> event: anEvent effects: someEffects [
	^ self new initializeEvent: anEvent effects: someEffects
]

{ #category : 'accessing' }
CGGameplayOutcome >> effects [
	^ effects copy
]

{ #category : 'descriptions' }
CGGameplayOutcome >> effectsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #effects;
		label: 'Issued effects';
		classes: {CGGameplayEffect};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGGameplayOutcome >> event [
	^ event
]

{ #category : 'descriptions' }
CGGameplayOutcome >> eventDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #event;
		label: 'Confirmed event';
		classes: {CGGameplayEvent};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CGGameplayOutcome >> initializeEvent: anEvent effects: someEffects [
	event := anEvent.
	effects := someEffects asArray copy.
	^ self
]

{ #category : 'testing' }
CGGameplayOutcome >> issuedEffect: anEffect [
	^ effects anySatisfy: [ :effect | effect == anEffect ]
]
