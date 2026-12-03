"
Confirms the nearest eligible ally and gadget distances around the wearer.
"
Class {
	#name : 'CGProximityChangedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'nearestAllyMetres',
		'nearestEligibleGadgetMetres'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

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
	^ super factAt: aName
]

{ #category : 'proximity' }
CGProximityChangedEvent >> hasEligibleCompanionWithin: metres [
	^ (nearestAllyMetres notNil and: [ nearestAllyMetres <= metres ])
		or: [ nearestEligibleGadgetMetres notNil
				and: [ nearestEligibleGadgetMetres <= metres ] ]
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
