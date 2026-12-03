Class {
	#name : 'CGTGRoundAfterRoundRule',
	#superclass : 'CGTGReserveAmmoRule',
	#instVars : [
		'weaponTypes'
	],
	#category : 'BVC-Gear-ThatGame-Specialization-Sharpshooter',
	#package : 'BVC-Gear-ThatGame-Specialization-Sharpshooter'
}

{ #category : 'catalog' }
CGTGRoundAfterRoundRule >> catalogDependencies [
	^ super catalogDependencies , weaponTypes
]

{ #category : 'gameplay' }
CGTGRoundAfterRoundRule >> grantsFor: ticks observation: anObservation in: aBuild [
	^ weaponTypes
		collect: [ :type | anObservation source -> (CGReserveAmmoGrant rounds: ticks * 5 forType: type) ]
]

{ #category : 'timing' }
CGTGRoundAfterRoundRule >> intervalSeconds [
	^ 10
]

{ #category : 'timing' }
CGTGRoundAfterRoundRule >> isEligibleIn: anObservation [
	^ (anObservation factAt: #coverState) == #inCover
]

{ #category : 'timing' }
CGTGRoundAfterRoundRule >> qualificationSeconds [
	^ 20
]

{ #category : 'initialization' }
CGTGRoundAfterRoundRule >> weaponTypes: someTypes [
	weaponTypes := someTypes asArray copy
]
