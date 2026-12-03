Class {
	#name : 'CGGrenadeDetonationEvent',
	#superclass : 'CGGameplayEvent',
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGGrenadeDetonationEvent class >> confirmedFor: aGrenade atLocation: aLocation at: aTime [
	(aGrenade notNil and: [ aGrenade item isGrenade and: [ aLocation notNil ] ])
		ifFalse: [ self error: 'Expected a carried grenade and its confirmed detonation location' ].
	^ self
		confirmed: #grenadeDetonated
		source: aGrenade
		target: aLocation
		at: aTime
]

{ #category : 'instance creation' }
CGGrenadeDetonationEvent class >> confirmedSecondaryFor: aGrenade at: aTime cause: anEffect [
	(anEffect notNil
		and: [ anEffect confirmationKind == #secondaryDetonationsResolved
				and: [ anEffect value == aGrenade ] ])
		ifFalse: [ self error: 'Expected the matching secondary detonation effect' ].
	^ self
		confirmed: #secondaryDetonationsResolved
		source: aGrenade
		target: anEffect target
		at: aTime
		cause: anEffect
]

{ #category : 'accessing' }
CGGrenadeDetonationEvent >> confirmationTarget [
	^ self target
]
