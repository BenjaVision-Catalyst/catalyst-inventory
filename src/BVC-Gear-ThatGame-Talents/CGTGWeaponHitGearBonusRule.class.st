"
Starts an equipped gear bonus when this build hits a hostile with a weapon.
"
Class {
	#name : 'CGTGWeaponHitGearBonusRule',
	#superclass : 'CGTGTimedGearBonusRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'testing' }
CGTGWeaponHitGearBonusRule >> activatesOn: anEvent in: aBuild [
	^ anEvent hitEnemy and: [ aBuild includesEquippedWeapon: anEvent source ]
]
