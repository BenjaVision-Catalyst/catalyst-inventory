Class {
	#name : 'CGTGHarrierStacks',
	#superclass : 'CFObject',
	#instVars : [
		'period',
		'red',
		'blue',
		'hitsDealt',
		'hitsTaken',
		'snapshotRed',
		'snapshotBlue',
		'combatMode'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'instance creation' }
CGTGHarrierStacks class >> forPeriod: aPeriod combatMode: aMode [
	^ self new initializePeriod: aPeriod combatMode: aMode
]

{ #category : 'accessing' }
CGTGHarrierStacks >> combatMode [
	^ combatMode
]

{ #category : 'private' }
CGTGHarrierStacks >> countHitDealt: dealt hitTaken: taken defeatCount: defeats [
	| hitGroup cap overflow |
	hitGroup := self hitsPerStack.
	cap := self stackCap.
	dealt
		ifTrue: [ hitsDealt := hitsDealt + 1.
			hitsDealt = hitGroup
				ifTrue: [ hitsDealt := 0.
					red := red + 1 ] ].
	taken
		ifTrue: [ hitsTaken := hitsTaken + 1.
			hitsTaken = hitGroup
				ifTrue: [ hitsTaken := 0.
					blue := blue + 1 ] ].
	red := red + defeats.
	red + blue >= cap
		ifTrue: [ overflow := red + blue - cap.
			snapshotBlue := overflow >= cap ifTrue: [ 0 ] ifFalse: [ blue ].
			snapshotRed := cap - snapshotBlue.
			red := overflow \\ cap.
			blue := hitsDealt := hitsTaken := 0 ].
	^ self
]

{ #category : 'updating' }
CGTGHarrierStacks >> countingHitDealt: dealt hitTaken: taken defeatCount: defeats [
	^ self copy
		countHitDealt: dealt
		hitTaken: taken
		defeatCount: defeats
]

{ #category : 'stats' }
CGTGHarrierStacks >> damageResistance [
	^ blue * (combatMode == #pvp ifTrue: [ 0.003 ] ifFalse: [ 0.005 ])
		+ (snapshotRed * 0.005)
]

{ #category : 'accessing' }
CGTGHarrierStacks >> displayCounts [
	^ {red.
		blue.
		snapshotRed.
		snapshotBlue}
]

{ #category : 'private' }
CGTGHarrierStacks >> hitsPerStack [
	^ combatMode == #pvp ifTrue: [ 2 ] ifFalse: [ 3 ]
]

{ #category : 'initialization' }
CGTGHarrierStacks >> initializePeriod: aPeriod combatMode: aMode [
	period := aPeriod.
	combatMode := aMode.
	red := blue := hitsDealt := hitsTaken := snapshotRed := snapshotBlue := 0.
	^ self
]

{ #category : 'accessing' }
CGTGHarrierStacks >> period [
	^ period
]

{ #category : 'private' }
CGTGHarrierStacks >> stackCap [
	^ combatMode == #pvp ifTrue: [ 60 ] ifFalse: [ 80 ]
]

{ #category : 'stats' }
CGTGHarrierStacks >> weaponDamageBonus [
	^ red * (combatMode == #pvp ifTrue: [ 0.004 ] ifFalse: [ 0.005 ])
		+ (snapshotBlue * 0.005)
]
