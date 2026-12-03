Class {
	#name : 'CGTGHeadacheState',
	#superclass : 'CFObject',
	#instVars : [
		'headshots',
		'misses',
		'prepared',
		'combatMode'
	],
	#category : 'BVC-Gear-ThatGame-Classified-Hotshot',
	#package : 'BVC-Gear-ThatGame-Classified-Hotshot'
}

{ #category : 'instance creation' }
CGTGHeadacheState class >> headshots: aCount misses: aMissCount prepared: isPrepared mode: aMode [
	^ self new
		initializeHeadshots: aCount
		misses: aMissCount
		prepared: isPrepared
		mode: aMode
]

{ #category : 'accessing' }
CGTGHeadacheState >> combatMode [
	^ combatMode
]

{ #category : 'accessing' }
CGTGHeadacheState >> headshots [
	^ headshots
]

{ #category : 'initialization' }
CGTGHeadacheState >> initializeHeadshots: aCount misses: aMissCount prepared: isPrepared mode: aMode [
	headshots := aCount.
	misses := aMissCount.
	prepared := isPrepared.
	combatMode := aMode.
	^ self
]

{ #category : 'accessing' }
CGTGHeadacheState >> misses [
	^ misses
]

{ #category : 'accessing' }
CGTGHeadacheState >> prepared [
	^ prepared
]
