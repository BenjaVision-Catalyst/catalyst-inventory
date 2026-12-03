"
Amplifies damage against a target that is not aiming at the wearer.
"
Class {
	#name : 'CGThatGameBehindYouRule',
	#superclass : 'CGThatGameWeaponDamageTalentRule',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'stats' }
CGThatGameBehindYouRule >> damageBonusFor: facts [
	^ facts targetingWearer == false ifTrue: [ magnitude ] ifFalse: [ 0 ]
]
