Class {
	#name : 'CGTGIronGripRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponHandling',
		'recoilPenalty'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'gameplay' }
CGTGIronGripRule >> effectsFor: anEvent in: aBuild origin: aGlove [
	^ #()
]

{ #category : 'gameplay' }
CGTGIronGripRule >> statContributionsFor: aContext in: aBuild origin: aGlove [
	| weapon style |
	aContext effectiveCombatMode == #pvp
		ifTrue: [ ^ {CGStatContribution
					flat: 0.20
					to: weaponHandling
					scope: CGStatScope unrestricted} ].
	weapon := aContext weaponContext ifNil: [ ^ #() ].
	(aBuild includesEquippedWeapon: weapon sourceItem) ifFalse: [ ^ #() ].
	style := weapon firingStyle.
	(style == #hipFire or: [ style == #blindFire and: [ weapon inCover == true ] ])
		ifFalse: [ ^ #() ].
	^ {CGStatContribution
			amplifier: 0.5
			to: recoilPenalty
			scope: CGStatScope unrestricted}
]

{ #category : 'initialization' }
CGTGIronGripRule >> weaponHandling: aHandling recoilPenalty: aPenalty [
	weaponHandling := aHandling.
	recoilPenalty := aPenalty
]
