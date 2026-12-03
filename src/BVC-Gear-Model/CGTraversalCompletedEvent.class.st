Class {
	#name : 'CGTraversalCompletedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'action',
		'drawnWeapon',
		'armorSnapshot'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGTraversalCompletedEvent class >> confirmedFor: aWearer action: anAction drawnWeapon: aWeapon armor: aSnapshot at: aTime [
	(aWearer notNil and: [ #(vault climb drop coverToCover) includes: anAction ])
		ifFalse: [ self error: 'Expected the wearer and a supported traversal action' ].
	(aWeapon isNil or: [ aWeapon item isWeapon ])
		ifFalse: [ self error: 'Expected the optional drawn carried weapon' ].
	(aSnapshot isNil or: [ aSnapshot wearer == aWearer ])
		ifFalse: [ self error: 'Expected the optional armor snapshot for the wearer' ].
	^ (self
		confirmed: #traversalCompleted
		source: aWearer
		target: nil
		at: aTime)
		initializeAction: anAction
		drawnWeapon: aWeapon
		armor: aSnapshot
]

{ #category : 'accessing' }
CGTraversalCompletedEvent >> factAt: aName [
	aName == #completedCoverMove ifTrue: [ ^ action == #coverToCover ].
	aName == #traversalAction ifTrue: [ ^ action ].
	aName == #drawnWeapon ifTrue: [ ^ drawnWeapon ].
	aName == #wearerArmor ifTrue: [ ^ armorSnapshot ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGTraversalCompletedEvent >> initializeAction: anAction drawnWeapon: aWeapon armor: aSnapshot [
	action := anAction.
	drawnWeapon := aWeapon.
	armorSnapshot := aSnapshot
]
