Class {
	#name : 'CGTGEscapePlanState',
	#superclass : 'CFObject',
	#instVars : [
		'period',
		'stationarySince',
		'stationaryBonusUntil',
		'traversalUntil',
		'statusUntil'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'accessing' }
CGTGEscapePlanState >> period [
	^ period
]

{ #category : 'accessing' }
CGTGEscapePlanState >> period: aPeriod [
	period := aPeriod
]

{ #category : 'gameplay' }
CGTGEscapePlanState >> resumeMotionAt: aTime [
	aTime >= (stationarySince + 5)
		ifTrue: [ stationaryBonusUntil := stationarySince + 10 ].
	stationarySince := nil
]

{ #category : 'calculating' }
CGTGEscapePlanState >> speedBonusAt: aTime [
	(stationarySince notNil
		and: [ aTime >= (stationarySince + 5) and: [ aTime < (stationarySince + 10) ] ])
		ifTrue: [ ^ 0.20 ].
	(stationaryBonusUntil notNil and: [ aTime < stationaryBonusUntil ])
		ifTrue: [ ^ 0.20 ].
	((traversalUntil notNil and: [ aTime < traversalUntil ])
		or: [ statusUntil notNil and: [ aTime < statusUntil ] ]) ifTrue: [ ^ 0.10 ].
	^ 0
]

{ #category : 'accessing' }
CGTGEscapePlanState >> stationarySince [
	^ stationarySince
]

{ #category : 'accessing' }
CGTGEscapePlanState >> stationarySince: aTime [
	stationarySince := aTime
]

{ #category : 'accessing' }
CGTGEscapePlanState >> statusUntil: aTime [
	statusUntil := aTime
]

{ #category : 'accessing' }
CGTGEscapePlanState >> traversalUntil: aTime [
	traversalUntil := aTime
]
