Class {
	#name : 'CGThreatObservationEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'groupCount',
		'aimingAtWearer',
		'firingAtWearer',
		'decoy',
		'aimingAtDecoy'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGThreatObservationEvent class >> confirmedFor: aWearer groupSize: aCount targetedBy: someAim firedOnBy: someFire decoy: aDecoy targetedBy: decoyAim at: aTime [
	| enemiesAiming enemiesFiring decoyEnemies |
	(aWearer notNil and: [ aCount isInteger and: [ aCount >= 0 ] ])
		ifFalse: [ self error: 'Expected the wearer and an observed group size' ].
	enemiesAiming := self enemiesFrom: someAim excluding: aWearer.
	enemiesFiring := self enemiesFrom: someFire excluding: aWearer.
	decoyEnemies := self enemiesFrom: decoyAim excluding: aWearer.
	(aDecoy isNil
		ifTrue: [ decoyEnemies isEmpty ]
		ifFalse: [ aDecoy item isGadget ])
		ifFalse: [ self error: 'Decoy attackers need an attributed carried gadget' ].
	^ (self
		confirmed: #threatObserved
		source: aWearer
		target: nil
		at: aTime)
		initializeGroupSize: aCount
		aiming: enemiesAiming
		firing: enemiesFiring
		decoy: aDecoy
		decoyAim: decoyEnemies
]

{ #category : 'validation' }
CGThreatObservationEvent class >> enemiesFrom: enemies excluding: aWearer [
	| actors |
	actors := enemies asArray copy.
	(actors anySatisfy: [ :actor | actor isNil or: [ actor == aWearer ] ])
		ifTrue: [ self error: 'Threats must name hostile actors' ].
	^ actors
]

{ #category : 'accessing' }
CGThreatObservationEvent >> factAt: aName [
	aName == #groupAgentCount ifTrue: [ ^ groupCount ].
	aName == #enemiesTargetingWearer ifTrue: [ ^ aimingAtWearer copy ].
	aName == #enemiesFiringAtWearer ifTrue: [ ^ firingAtWearer copy ].
	aName == #targetedDecoy ifTrue: [ ^ decoy ].
	aName == #enemiesTargetingDecoy ifTrue: [ ^ aimingAtDecoy copy ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGThreatObservationEvent >> initializeGroupSize: aCount aiming: someAim firing: someFire decoy: aDecoy decoyAim: decoyAim [
	groupCount := aCount.
	aimingAtWearer := someAim.
	firingAtWearer := someFire.
	decoy := aDecoy.
	aimingAtDecoy := decoyAim
]
