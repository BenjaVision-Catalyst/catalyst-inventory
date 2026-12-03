Class {
	#name : 'CGStatusExposureEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'wearerStatuses',
		'enemyStatuses'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGStatusExposureEvent class >> confirmedFor: aWearer statuses: wearerStatuses enemies: enemies at: aTime [
	aWearer ifNil: [ self error: 'Expected the wearer' ].
	^ (self
		confirmed: #statusExposureChanged
		source: aWearer
		target: aWearer
		at: aTime) initializeStatuses: wearerStatuses enemies: enemies
]

{ #category : 'querying' }
CGStatusExposureEvent >> enemiesAffectedByAny: statuses within: maximumDistance [
	^ enemyStatuses values
		count: [ :facts | 
			facts first <= maximumDistance
				and: [ statuses anySatisfy: [ :status | facts second includes: status ] ] ]
]

{ #category : 'initialization' }
CGStatusExposureEvent >> initializeStatuses: someStatuses enemies: someEnemies [
	wearerStatuses := self snapshotStatuses: someStatuses.
	enemyStatuses := IdentityDictionary new.
	someEnemies
		do: [ :entry | 
			| enemy facts distance statuses |
			enemy := entry key.
			facts := entry value.
			(enemy isNil
				or: [ enemy == self target or: [ enemyStatuses includesKey: enemy ] ])
				ifTrue: [ self
						error: 'Each observed enemy must be distinct from the wearer and other enemies' ].
			facts size = 2
				ifFalse: [ self error: 'Expected distance and statuses for each enemy' ].
			distance := facts first.
			CGAttributeValue validateMagnitude: distance.
			distance < 0 ifTrue: [ self error: 'Enemy distances must be nonnegative' ].
			statuses := self snapshotStatuses: facts second.
			enemyStatuses
				at: enemy
				put: {distance.
						statuses} ].
	^ self
]

{ #category : 'private' }
CGStatusExposureEvent >> snapshotStatuses: someStatuses [
	(someStatuses allSatisfy: #isSymbol)
		ifFalse: [ self error: 'Expected confirmed status names' ].
	^ someStatuses asSet
]

{ #category : 'querying' }
CGStatusExposureEvent >> wearerHasAnyStatusIn: statuses [
	^ statuses anySatisfy: [ :status | self wearerHasStatus: status ]
]

{ #category : 'querying' }
CGStatusExposureEvent >> wearerHasStatus: aStatus [
	^ wearerStatuses includes: aStatus
]
