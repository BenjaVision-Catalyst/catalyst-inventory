"
Amplifies damage against a target affected by a status.
"
Class {
	#name : 'CGTGPressurePointRule',
	#superclass : 'CGTGWeaponDamageTalentRule',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'stats' }
CGTGPressurePointRule >> damageBonusFor: facts [
	^ facts statusAffected == true ifTrue: [ magnitude ] ifFalse: [ 0 ]
]
