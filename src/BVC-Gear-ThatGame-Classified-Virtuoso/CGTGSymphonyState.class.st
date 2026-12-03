Class {
	#name : 'CGTGSymphonyState',
	#superclass : 'CFObject',
	#instVars : [
		'combatMode',
		'band',
		'expiresAt',
		'lastQualifyingBand',
		'stacks'
	],
	#category : 'BVC-Gear-ThatGame-Classified-Virtuoso',
	#package : 'BVC-Gear-ThatGame-Classified-Virtuoso'
}

{ #category : 'instance creation' }
CGTGSymphonyState class >> mode: aMode [
	^ self new initializeMode: aMode
]

{ #category : 'accessing' }
CGTGSymphonyState >> band [
	^ band
]

{ #category : 'accessing' }
CGTGSymphonyState >> combatMode [
	^ combatMode
]

{ #category : 'testing' }
CGTGSymphonyState >> hasBonusAt: aTime [
	^ expiresAt notNil and: [ aTime < expiresAt ]
]

{ #category : 'testing' }
CGTGSymphonyState >> includesBand: aBand [
	^ band == aBand or: [ band == #combined ]
]

{ #category : 'initialization' }
CGTGSymphonyState >> initializeMode: aMode [
	combatMode := aMode.
	stacks := 0.
	^ self
]

{ #category : 'testing' }
CGTGSymphonyState >> isCombinedAt: aTime [
	^ band == #combined and: [ self hasBonusAt: aTime ]
]

{ #category : 'gameplay' }
CGTGSymphonyState >> recordKillIn: nextBand at: aTime seconds: duration threshold: threshold [
	| gained |
	(self isCombinedAt: aTime) ifTrue: [ ^ self ].
	gained := (self hasBonusAt: aTime) not and: [ lastQualifyingBand ~~ nextBand ].
	gained
		ifTrue: [ stacks := stacks + 1.
			lastQualifyingBand := nextBand ].
	(gained and: [ stacks >= threshold ])
		ifTrue: [ band := #combined.
			stacks := 0.
			lastQualifyingBand := nil ]
		ifFalse: [ band := nextBand ].
	expiresAt := aTime + duration
]

{ #category : 'accessing' }
CGTGSymphonyState >> stacks [
	^ stacks
]
