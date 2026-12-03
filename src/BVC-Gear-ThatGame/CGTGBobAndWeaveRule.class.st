"
Repairs armor for confirmed cover movement and schedules recovery of damage taken during it.
"
Class {
	#name : 'CGTGBobAndWeaveRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'gameplay' }
CGTGBobAndWeaveRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| period previous distance earned armor fraction |
	(self isMovingBetweenCoverIn: aBuild) ifFalse: [ ^ #() ].
	anEvent kind == #wearerDamaged
		ifTrue: [ ^ ((anEvent factAt: #damage) ifNil: [ 0 ]) > 0
				ifTrue: [ {(CGGameplayEffect
							kind: #repairArmor
							target: anEvent target
							value: (anEvent factAt: #damage)
							confirms: #armorRepaired) initializeDurationSeconds: 10} ]
				ifFalse: [ #() ] ].
	anEvent kind == #coverTravel ifFalse: [ ^ #() ].
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ #() ].
	previous := self
			metresFrom: (aBuild ruleStateFor: self origin: anItem)
			during: period.
	distance := anEvent factAt: #travelledMetres.
	earned := (previous + distance) floor - previous floor.
	earned <= 0 ifTrue: [ ^ #() ].
	armor := anEvent factAt: #wearerArmor.
	fraction := anEvent combatMode == #pvp ifTrue: [ 0.03 ] ifFalse: [ 0.05 ].
	^ {CGGameplayEffect
			kind: #repairArmor
			target: armor wearer
			value: armor maximum * fraction * earned
			confirms: #armorRepaired}
]

{ #category : 'testing' }
CGTGBobAndWeaveRule >> isMovingBetweenCoverIn: aBuild [
	^ aBuild coverObservation
		ifNil: [ false ]
		ifNotNil: [ :event | (event factAt: #coverState) == #coverToCover ]
]

{ #category : 'encounter state' }
CGTGBobAndWeaveRule >> metresFrom: previous during: aPeriod [
	^ (previous notNil and: [ previous key == aPeriod ])
		ifTrue: [ previous value ]
		ifFalse: [ 0 ]
]

{ #category : 'encounter state' }
CGTGBobAndWeaveRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anItem [
	| period |
	anEvent kind == #coverChanged
		ifTrue: [ ^ ((anEvent factAt: #coverState) == #coverToCover
				and: [ self isMovingBetweenCoverIn: aBuild ])
				ifTrue: [ previous ]
				ifFalse: [ nil ] ].
	(anEvent kind == #coverTravel and: [ self isMovingBetweenCoverIn: aBuild ])
		ifFalse: [ ^ previous ].
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ nil ].
	^ period
		-> ((self metresFrom: previous during: period) + (anEvent factAt: #travelledMetres))
]
