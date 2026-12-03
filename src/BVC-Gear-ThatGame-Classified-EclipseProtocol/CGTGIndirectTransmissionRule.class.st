Class {
	#name : 'CGTGIndirectTransmissionRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'proliferation'
	],
	#category : 'BVC-Gear-ThatGame-Classified-EclipseProtocol',
	#package : 'BVC-Gear-ThatGame-Classified-EclipseProtocol'
}

{ #category : 'catalog support' }
CGTGIndirectTransmissionRule >> catalogDependencies [
	^ {proliferation}
]

{ #category : 'gameplay' }
CGTGIndirectTransmissionRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| victim statuses distances improved pvp radius fraction |
	(anEvent isWearerDefeatIn: aBuild) ifFalse: [ ^ #() ].
	victim := anEvent defeatedEnemy.
	statuses := (anEvent factAt: #wearerStatuses) ifNil: [ ^ #() ].
	statuses := statuses select: [ :entry | entry value > 0 ].
	statuses ifEmpty: [ ^ #() ].
	distances := (anEvent nearbyEnemiesOf: victim) ifNil: [ ^ #() ].
	improved := anActivation activeTalents identityIncludes: proliferation.
	pvp := (aBuild combatModeForEvent: anEvent) == #pvp.
	radius := pvp
			ifTrue: [ improved ifTrue: [ 6 ] ifFalse: [ 4 ] ]
			ifFalse: [ improved ifTrue: [ 15 ] ifFalse: [ 10 ] ].
	fraction := pvp
			ifTrue: [ improved ifTrue: [ 0.40 ] ifFalse: [ 0.30 ] ]
			ifFalse: [ improved ifTrue: [ 0.75 ] ifFalse: [ 0.50 ] ].
	^ (distances
		select: [ :entry | entry key ~~ victim and: [ entry value <= radius ] ])
		flatCollect: [ :entry | 
			statuses
				collect: [ :status | 
					CGStatusSpreadEffect
						status: status key
						to: entry key
						duration: status value * fraction ] ]
]

{ #category : 'initialization' }
CGTGIndirectTransmissionRule >> proliferation: aTalent [
	proliferation := aTalent
]
