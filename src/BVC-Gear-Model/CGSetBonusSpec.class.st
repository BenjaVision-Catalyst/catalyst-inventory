"
Declares the stat effects at one piece threshold for both combat modes.
"
Class {
	#name : 'CGSetBonusSpec',
	#superclass : 'CFObject',
	#instVars : [
		'pieceCount',
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGSetBonusSpec class >> pieces: aCount pve: pveStats pvp: pvpStats [
	^ self new
		initializePieces: aCount
		pve: pveStats
		pvp: pvpStats
]

{ #category : 'initialization' }
CGSetBonusSpec >> initializePieces: aCount pve: pveStats pvp: pvpStats [
	pieceCount := aCount.
	pve := pveStats asArray copy.
	pvp := pvpStats ifNotNil: [ pvpStats asArray copy ].
	^ self
]

{ #category : 'accessing' }
CGSetBonusSpec >> pieceCount [
	^ pieceCount
]

{ #category : 'accessing' }
CGSetBonusSpec >> pve [
	^ pve
]

{ #category : 'accessing' }
CGSetBonusSpec >> pvp [
	^ pvp
]
