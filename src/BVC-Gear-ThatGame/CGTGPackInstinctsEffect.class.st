Class {
	#name : 'CGTGPackInstinctsEffect',
	#superclass : 'CGSustainedStatEffect',
	#instVars : [
		'band'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'instance creation' }
CGTGPackInstinctsEffect class >> grant: someContributions to: aRecipient from: aMask forBand: aBand [
	^ (self
		grant: someContributions
		to: aRecipient
		replacing: aMask) initializeBand: aBand
]

{ #category : 'initialization' }
CGTGPackInstinctsEffect >> initializeBand: aBand [
	band := aBand.
	^ self
]

{ #category : 'testing' }
CGTGPackInstinctsEffect >> permitsCombatMode: aMode [
	^ (self combatMode ifNil: [ #pve ]) == aMode
]

{ #category : 'accessing' }
CGTGPackInstinctsEffect >> timedStatStackingKey [
	^ band
]
