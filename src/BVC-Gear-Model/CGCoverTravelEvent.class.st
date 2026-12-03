"
Confirms an incremental distance traveled in the current cover-to-cover move.
"
Class {
	#name : 'CGCoverTravelEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'armor',
		'metres',
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGCoverTravelEvent class >> confirmedWithArmor: anArmorSnapshot metres: distance combatMode: aMode at: aTime [
	anArmorSnapshot class == CGArmorSnapshot
		ifFalse: [ self error: 'Expected confirmed wearer armor with movement' ].
	CGAttributeValue validateMagnitude: distance.
	(distance >= 0 and: [ #(pve pvp) includes: aMode ])
		ifFalse: [ self error: 'Expected a nonnegative movement distance and combat mode' ].
	^ (self
		confirmed: #coverTravel
		source: anArmorSnapshot wearer
		target: nil
		at: aTime)
		initializeArmor: anArmorSnapshot
		metres: distance
		combatMode: aMode
]

{ #category : 'facts' }
CGCoverTravelEvent >> factAt: aName [
	aName == #wearerArmor ifTrue: [ ^ armor ].
	aName == #travelledMetres ifTrue: [ ^ metres ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGCoverTravelEvent >> initializeArmor: anArmorSnapshot metres: distance combatMode: aMode [
	armor := anArmorSnapshot.
	metres := distance.
	combatMode := aMode.
	^ self
]
