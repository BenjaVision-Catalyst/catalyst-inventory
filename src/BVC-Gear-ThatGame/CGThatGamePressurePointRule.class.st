"
Amplifies damage against a target affected by a status.
"
Class {
	#name : 'CGThatGamePressurePointRule',
	#superclass : 'CGThatGameWeaponDamageTalentRule',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'stats' }
CGThatGamePressurePointRule >> damageBonusFor: facts [
	^ facts statusAffected == true ifTrue: [ magnitude ] ifFalse: [ 0 ]
]
