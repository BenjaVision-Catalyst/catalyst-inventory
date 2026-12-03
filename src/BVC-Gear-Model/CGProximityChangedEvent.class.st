"
Confirms the nearest eligible ally and gadget distances around the wearer.
"
Class {
	#name : 'CGProximityChangedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'nearestAllyMetres',
		'nearestEligibleGadgetMetres',
		'alliedDistances'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGProximityChangedEvent class >> confirmedFor: aWearer allies: someDistances nearestEligibleGadgetMetres: gadgetDistance at: aTime [
	| distances nearest |
	distances := CGNearbyEnemies validatedDistances: someDistances.
	(distances anySatisfy: [ :entry | entry key == aWearer ])
		ifTrue: [ self error: 'Allied distances must name other actors' ].
	nearest := distances ifNotEmpty: [ (distances collect: #value) min ].
	^ (self
		confirmedFor: aWearer
		nearestAllyMetres: nearest
		nearestEligibleGadgetMetres: gadgetDistance
		at: aTime) initializeAlliedDistances: distances
]

{ #category : 'instance creation' }
CGProximityChangedEvent class >> confirmedFor: aWearer nearestAllyMetres: allyDistance nearestEligibleGadgetMetres: gadgetDistance at: aTime [
	aWearer ifNil: [ self error: 'Expected the wearer whose proximity changed' ].
	^ (self
		confirmed: #proximityChanged
		source: aWearer
		target: aWearer
		at: aTime)
		initializeNearestAllyMetres: allyDistance
		nearestEligibleGadgetMetres: gadgetDistance
]

{ #category : 'facts' }
CGProximityChangedEvent >> factAt: aName [
	aName == #nearestAllyMetres ifTrue: [ ^ nearestAllyMetres ].
	aName == #nearestEligibleGadgetMetres ifTrue: [ ^ nearestEligibleGadgetMetres ].
	aName == #alliedDistances
		ifTrue: [ ^ alliedDistances
				ifNil: [ #() ]
				ifNotNil: [ alliedDistances collect: [ :entry | entry key -> entry value ] ] ].
	^ super factAt: aName
]

{ #category : 'proximity' }
CGProximityChangedEvent >> hasEligibleCompanionWithin: metres [
	^ (nearestAllyMetres notNil and: [ nearestAllyMetres <= metres ])
		or: [ nearestEligibleGadgetMetres notNil
				and: [ nearestEligibleGadgetMetres <= metres ] ]
]

{ #category : 'initialization' }
CGProximityChangedEvent >> initializeAlliedDistances: distances [
	alliedDistances := distances.
	^ self
]

{ #category : 'initialization' }
CGProximityChangedEvent >> initializeNearestAllyMetres: allyDistance nearestEligibleGadgetMetres: gadgetDistance [
	{allyDistance.
		gadgetDistance}
		do: [ :distance | 
			distance
				ifNotNil: [ CGAttributeValue validateMagnitude: distance.
					distance < 0
						ifTrue: [ self error: 'Expected a nonnegative companion distance' ] ] ].
	nearestAllyMetres := allyDistance.
	nearestEligibleGadgetMetres := gadgetDistance.
	^ self
]
