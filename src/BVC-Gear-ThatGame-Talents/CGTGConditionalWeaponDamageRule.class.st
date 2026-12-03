"
Adds a weapon damage bonus while a confirmed nearby or cover condition holds.
"
Class {
	#name : 'CGTGConditionalWeaponDamageRule',
	#superclass : 'CGTGWeaponDamageGearRule',
	#instVars : [
		'bonus'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'configuring' }
CGTGConditionalWeaponDamageRule >> bonus: aFraction [
	self requireCatalogDraft.
	bonus := aFraction
]

{ #category : 'testing' }
CGTGConditionalWeaponDamageRule >> conditionIn: anObservation [
	^ self subclassResponsibility
]

{ #category : 'gameplay' }
CGTGConditionalWeaponDamageRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| wasActive active |
	(self observes: anEvent) ifFalse: [ ^ #() ].
	wasActive := self conditionIn: (self observationIn: aBuild).
	active := self conditionIn: anEvent.
	wasActive = active ifTrue: [ ^ #() ].
	^ {CGGameplayEffect
			kind: (active
					ifTrue: [ #talentBonusActivated ]
					ifFalse: [ #talentBonusEnded ])
			target: anItem
			value: (active ifTrue: [ bonus ] ifFalse: [ 0 ])}
]

{ #category : 'observations' }
CGTGConditionalWeaponDamageRule >> observationIn: aBuild [
	^ self subclassResponsibility
]

{ #category : 'observations' }
CGTGConditionalWeaponDamageRule >> observes: anEvent [
	^ self subclassResponsibility
]

{ #category : 'stat calculation' }
CGTGConditionalWeaponDamageRule >> statContributionsFor: aContext in: aBuild origin: anItem [
	^ (self conditionIn: (self observationIn: aBuild))
		ifTrue: [ self damageBonus: bonus ]
		ifFalse: [ #() ]
]
