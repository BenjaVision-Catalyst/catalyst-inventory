"
Confirms damage that the wearer actually took after the game settled the hit.
"
Class {
	#name : 'CGWearerDamagedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'damage',
		'combatMode',
		'activeShield'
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

{ #category : 'instance creation' }
CGWearerDamagedEvent class >> confirmedFor: aWearer amount: anAmount from: anAttacker combatMode: aMode at: aTime [
	self validateCombatMode: aMode.
	^ (self
		confirmedFor: aWearer
		amount: anAmount
		from: anAttacker
		at: aTime) initializeCombatMode: aMode
]

{ #category : 'facts' }
CGWearerDamagedEvent >> factAt: aName [
	aName == #activeShield ifTrue: [ ^ activeShield ].
	aName == #damage ifTrue: [ ^ damage ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGWearerDamagedEvent >> initializeActiveShield: aShield [
	activeShield := aShield
]

{ #category : 'initialization' }
CGWearerDamagedEvent >> initializeCombatMode: aMode [
	combatMode := aMode.
	^ self
]

{ #category : 'initialization' }
CGWearerDamagedEvent >> initializeDamage: anAmount [
	damage := anAmount.
	^ self
]

{ #category : 'instance creation' }
CGWearerDamagedEvent >> withActiveShield: aShield [
	(aShield notNil and: [ aShield item isGadget and: [ aShield type isShield ] ])
		ifFalse: [ self error: 'Expected the wearer’s active Shield' ].
	^ self copy initializeActiveShield: aShield
]
