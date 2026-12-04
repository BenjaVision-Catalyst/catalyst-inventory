Class {
	#name : 'CGTGReserveAmmoRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'gameplay' }
CGTGReserveAmmoRule >> effectsFor: anEvent in: aBuild origin: aPerk [
	| transition |
	transition := self
			transitionFor: anEvent
			previous: (aBuild ruleStateFor: self origin: aPerk)
			in: aBuild.
	transition second = 0 ifTrue: [ ^ #() ].
	^ (self
		grantsFor: transition second
		observation: transition third
		in: aBuild)
		collect: [ :grant | 
			CGGameplayEffect
				kind: #grantReserveAmmo
				target: grant key
				value: grant value
				confirms: #reserveAmmoGranted ]
]

{ #category : 'gameplay' }
CGTGReserveAmmoRule >> grantsFor: ticks observation: anObservation in: aBuild [
	^ self subclassResponsibility
]

{ #category : 'timing' }
CGTGReserveAmmoRule >> initialAccrualAt: anObservation selectionConfirmedAt: aTime [
	^ (aTime
		ifNil: [ anObservation time ]
		ifNotNil: [ aTime max: anObservation time ]) + self qualificationSeconds
		+ self intervalSeconds
]

{ #category : 'timing' }
CGTGReserveAmmoRule >> intervalSeconds [
	^ self subclassResponsibility
]

{ #category : 'timing' }
CGTGReserveAmmoRule >> isEligibleIn: anObservation [
	^ self subclassResponsibility
]

{ #category : 'gameplay' }
CGTGReserveAmmoRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aPerk [
	^ (self
		transitionFor: anEvent
		previous: previous
		in: aBuild) first
]

{ #category : 'gameplay' }
CGTGReserveAmmoRule >> observationFor: anEvent in: aBuild [
	^ anEvent kind == #coverChanged
		ifTrue: [ anEvent ]
		ifFalse: [ aBuild coverObservation ]
]

{ #category : 'timing' }
CGTGReserveAmmoRule >> qualificationSeconds [
	^ 0
]

{ #category : 'timing' }
CGTGReserveAmmoRule >> transitionFor: anEvent previous: previous in: aBuild [
	| selection observation actor prior eligible nextAt ticks state |
	selection := aBuild activeSpecializationSelection.
	observation := self observationFor: anEvent in: aBuild.
	observation
		ifNil: [ ^ {nil.
				0.
				nil} ].
	actor := observation source.
	prior := previous
			ifNotNil: [ (previous first == selection and: [ previous third == actor ])
					ifTrue: [ previous ] ].
	eligible := self isEligibleIn: observation.
	(prior isNil and: [ eligible not ])
		ifTrue: [ ^ {nil.
				0.
				observation} ].
	nextAt := prior
			ifNil: [ self initialAccrualAt: observation selectionConfirmedAt: selection confirmedAt ]
			ifNotNil: [ :presentValue | presentValue second ].
	ticks := anEvent time < nextAt
			ifTrue: [ 0 ]
			ifFalse: [ (anEvent time - nextAt) // self intervalSeconds + 1 ].
	state := eligible
			ifTrue: [ {selection.
					nextAt + (self intervalSeconds * ticks).
					actor} ].
	^ {state.
		ticks.
		observation}
]
