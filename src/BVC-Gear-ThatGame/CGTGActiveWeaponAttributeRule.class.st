"
Contributes the carried weapon’s attribute only while that weapon is drawn.
"
Class {
	#name : 'CGTGActiveWeaponAttributeRule',
	#superclass : 'CGAttributeStatModifierRule',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'stats' }
CGTGActiveWeaponAttributeRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	(aBuild activeHandheldItems identityIncludes: aWeapon) ifFalse: [ ^ #() ].
	^ super
		statContributionsFor: aContext
		in: aBuild
		origin: aWeapon
]
