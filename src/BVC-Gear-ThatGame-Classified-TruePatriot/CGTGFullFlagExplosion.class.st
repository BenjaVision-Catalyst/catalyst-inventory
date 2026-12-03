Class {
	#name : 'CGTGFullFlagExplosion',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'radius'
	],
	#category : 'BVC-Gear-ThatGame-Classified-TruePatriot',
	#package : 'BVC-Gear-ThatGame-Classified-TruePatriot'
}

{ #category : 'instance creation' }
CGTGFullFlagExplosion class >> on: anEnemy damage: aMagnitude radius: metres [
	^ (self
		kind: #fullFlagExplosion
		target: anEnemy
		value: aMagnitude
		confirms: #fullFlagExplosionApplied) initializeRadius: metres
]

{ #category : 'initialization' }
CGTGFullFlagExplosion >> initializeRadius: metres [
	radius := metres.
	^ self
]

{ #category : 'accessing' }
CGTGFullFlagExplosion >> radiusMetres [
	^ radius
]
