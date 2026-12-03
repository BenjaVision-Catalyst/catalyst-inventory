"
Amplifies damage against a target that is not aiming at the wearer.
"
Class {
	#name : 'CGTGBehindYouRule',
	#superclass : 'CGTGWeaponDamageTalentRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'stats' }
CGTGBehindYouRule >> damageBonusFor: facts [
	^ facts targetingWearer == false ifTrue: [ magnitude ] ifFalse: [ 0 ]
]
