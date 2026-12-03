Class {
	#name : 'CGTGDeadMansHandState',
	#superclass : 'CFObject',
	#instVars : [
		'cardCount',
		'pendingReveal',
		'amplifiedShots',
		'combatMode'
	],
	#category : 'BVC-Gear-ThatGame-Classified-AcesAndEights',
	#package : 'BVC-Gear-ThatGame-Classified-AcesAndEights'
}

{ #category : 'instance creation' }
CGTGDeadMansHandState class >> cards: cards pending: aHit shots: shots mode: aMode [
	^ self new
		initializeCards: cards
		pending: aHit
		shots: shots
		mode: aMode
]

{ #category : 'accessing' }
CGTGDeadMansHandState >> amplifiedShots [
	^ amplifiedShots
]

{ #category : 'accessing' }
CGTGDeadMansHandState >> cardCount [
	^ cardCount
]

{ #category : 'accessing' }
CGTGDeadMansHandState >> combatMode [
	^ combatMode
]

{ #category : 'initialization' }
CGTGDeadMansHandState >> initializeCards: cards pending: aHit shots: shots mode: aMode [
	cardCount := cards.
	pendingReveal := aHit.
	amplifiedShots := shots.
	combatMode := aMode
]

{ #category : 'accessing' }
CGTGDeadMansHandState >> pendingReveal [
	^ pendingReveal
]
