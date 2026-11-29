Class {
	#name : 'CIHotshotEncounterState',
	#superclass : 'Object',
	#instVars : [
		'activation',
		'headshots',
		'misses'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIHotshotEncounterState class >> forActivation: anActivation [
	^ self new initializeFromActivation: anActivation
]

{ #category : 'accessing' }
CIHotshotEncounterState >> headshots [
	^ headshots
]

{ #category : 'descriptions' }
CIHotshotEncounterState >> headshotsDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #headshots;
		label: 'Headshot streak';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIHotshotEncounterState >> initializeFromActivation: anActivation [
	anActivation family id = 'hotshot'
		ifFalse: [ self error: 'Expected a Hotshot activation' ].
	activation := anActivation.
	headshots := 0.
	misses := 0.
	^ self
]

{ #category : 'accessing' }
CIHotshotEncounterState >> misses [
	^ misses
]

{ #category : 'descriptions' }
CIHotshotEncounterState >> missesDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #misses;
		label: 'Misses this cycle';
		priority: 11;
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIHotshotEncounterState >> recordMarksmanRifleShotHeadshot: isHeadshot kill: isKill atFullArmor: fullArmor [
	| parameters result allRewards |
	parameters := activation effectiveSetParameters.
	result := Dictionary new.
	parameters ifNil: [ ^ result ].
	isHeadshot
		ifFalse: [ headshots = 0 ifTrue: [ ^ result ].
			misses := misses + 1.
			misses > (parameters at: #allowedMisses)
				ifTrue: [ headshots := 0.
					misses := 0 ].
			^ result ].
	headshots := headshots + 1.
	allRewards := headshots >= 4 and: [ isKill ].
	(headshots = 1 or: [ allRewards ])
		ifTrue: [ result
				at: #nextHeadshotAmplification
				put: (parameters at: #nextHeadshotAmplification) ].
	(headshots = 2 or: [ allRewards ])
		ifTrue: [ fullArmor
				ifTrue: [ result
						at: #bonusArmorFraction put: (parameters at: #armorPerHeadshotReward);
						at: #maximumBonusArmorFraction
							put: (parameters at: #maximumBonusArmorFraction) ]
				ifFalse: [ result
						at: #armorRepairFraction
						put: (parameters at: #armorPerHeadshotReward) ] ].
	(headshots = 3 or: [ allRewards ])
		ifTrue: [ result at: #refillMagazine put: true ].
	^ result
]
