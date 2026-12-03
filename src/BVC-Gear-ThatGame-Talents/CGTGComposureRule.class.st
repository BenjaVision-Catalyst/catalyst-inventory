"
Grants weapon damage while the wearer is in cover.
"
Class {
	#name : 'CGTGComposureRule',
	#superclass : 'CGTGConditionalWeaponDamageRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'testing' }
CGTGComposureRule >> conditionIn: anObservation [
	^ anObservation notNil and: [ (anObservation factAt: #coverState) == #inCover ]
]

{ #category : 'observations' }
CGTGComposureRule >> observationIn: aBuild [
	^ aBuild coverObservation
]

{ #category : 'observations' }
CGTGComposureRule >> observes: anEvent [
	^ anEvent kind == #coverChanged
]

{ #category : 'stat calculation' }
CGTGComposureRule >> statContributionsFor: aContext in: aBuild origin: anItem [
	aBuild coverObservation
		ifNil: [ ^ aContext inCover ifTrue: [ super damageBonus: bonus ] ifFalse: [ #() ] ].
	^ super
		statContributionsFor: aContext
		in: aBuild
		origin: anItem
]
