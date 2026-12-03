"
Confirms damage that the wearer actually took after the game settled the hit.
"
Class {
	#name : 'CGWearerDamagedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'damage'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWearerDamagedEvent class >> confirmedFor: aWearer amount: anAmount from: anAttacker at: aTime [
	aWearer ifNil: [ self error: 'Expected the wearer who took damage' ].
	CGAttributeValue validateMagnitude: anAmount.
	anAmount < 0 ifTrue: [ self error: 'Confirmed damage must be nonnegative' ].
	^ (self
		confirmed: #wearerDamaged
		source: anAttacker
		target: aWearer
		at: aTime) initializeDamage: anAmount
]

{ #category : 'facts' }
CGWearerDamagedEvent >> factAt: aName [
	aName == #damage ifTrue: [ ^ damage ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGWearerDamagedEvent >> initializeDamage: anAmount [
	damage := anAmount.
	^ self
]
