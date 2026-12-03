"
Starts an equipped gear bonus when this build hits a hostile with a weapon.
"
Class {
	#name : 'CGTGWeaponHitGearBonusRule',
	#superclass : 'CGTGTimedGearBonusRule',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'testing' }
CGTGWeaponHitGearBonusRule >> activatesOn: anEvent in: aBuild [
	^ anEvent hitEnemy and: [ aBuild includesEquippedWeapon: anEvent source ]
]
