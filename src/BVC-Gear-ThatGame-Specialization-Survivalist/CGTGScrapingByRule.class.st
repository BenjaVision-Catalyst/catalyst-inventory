Class {
	#name : 'CGTGScrapingByRule',
	#superclass : 'CGTGReserveAmmoRule',
	#category : 'BVC-Gear-ThatGame-Specialization-Survivalist',
	#package : 'BVC-Gear-ThatGame-Specialization-Survivalist'
}

{ #category : 'gameplay' }
CGTGScrapingByRule >> grantsFor: ticks observation: anObservation in: aBuild [
	| weapons |
	weapons := aBuild activeHandheldItems select: [ :item | item item isWeapon ].
	weapons size = 1 ifFalse: [ ^ #() ].
	^ {anObservation source
			-> (CGReserveAmmoGrant rounds: ticks * 5 forWeapon: weapons first)}
]

{ #category : 'timing' }
CGTGScrapingByRule >> intervalSeconds [
	^ 1
]

{ #category : 'timing' }
CGTGScrapingByRule >> isEligibleIn: anObservation [
	^ (anObservation factAt: #coverState) == #coverToCover
		and: [ (anObservation factAt: #inCombat) == true ]
]
