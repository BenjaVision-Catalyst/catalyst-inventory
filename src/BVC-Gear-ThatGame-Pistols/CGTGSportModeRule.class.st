"
Adds Quickstep’s movement bonus while the pistol is drawn and no other movement bonus is active.
"
Class {
	#name : 'CGTGSportModeRule',
	#superclass : 'CGStatModifierRule',
	#category : 'BVC-Gear-ThatGame-Pistols',
	#package : 'BVC-Gear-ThatGame-Pistols'
}

{ #category : 'stats' }
CGTGSportModeRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	((aBuild activeHandheldItems identityIncludes: aWeapon)
		and: [ aContext otherMovementBonusActive == false ]) ifFalse: [ ^ #() ].
	^ self contributions
]
