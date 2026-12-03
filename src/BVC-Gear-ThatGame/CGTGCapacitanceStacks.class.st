"
Timed Capacitance stack count from the last confirmed hit.
"
Class {
	#name : 'CGTGCapacitanceStacks',
	#superclass : 'CFObject',
	#instVars : [
		'count',
		'lastHitAt'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'instance creation' }
CGTGCapacitanceStacks class >> count: aCount lastHitAt: aTime [
	^ self new initializeCount: aCount lastHitAt: aTime
]

{ #category : 'decay' }
CGTGCapacitanceStacks >> countAt: aTime [
	^ count - (aTime - lastHitAt - 5 max: 0) floor max: 0
]

{ #category : 'initialization' }
CGTGCapacitanceStacks >> initializeCount: aCount lastHitAt: aTime [
	count := aCount.
	lastHitAt := aTime.
	^ self
]
