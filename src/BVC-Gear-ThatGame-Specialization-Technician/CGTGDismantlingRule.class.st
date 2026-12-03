Class {
	#name : 'CGTGDismantlingRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'damageAttributes'
	],
	#category : 'BVC-Gear-ThatGame-Specialization-Technician',
	#package : 'BVC-Gear-ThatGame-Specialization-Technician'
}

{ #category : 'catalog' }
CGTGDismantlingRule >> catalogDependencies [
	^ super catalogDependencies , damageAttributes
]

{ #category : 'initialization' }
CGTGDismantlingRule >> damageAttributes: someAttributes [
	damageAttributes := someAttributes asArray copy
]

{ #category : 'gameplay' }
CGTGDismantlingRule >> effectsFor: anEvent in: aBuild origin: aPerk [
	^ #()
]

{ #category : 'calculating' }
CGTGDismantlingRule >> statContributionsFor: aContext in: aBuild origin: aPerk [
	(#(drone skillProxy robotics) includes: aContext targetKind) ifFalse: [ ^ #() ].
	^ damageAttributes
		collect: [ :attribute | 
			CGStatContribution
				amplifier: 1.12
				to: attribute
				scope: CGStatScope unrestricted ]
]
