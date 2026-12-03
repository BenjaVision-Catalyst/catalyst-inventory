"
Requests timed armor repair for the wearer when the carried weapon defeats an enemy.
"
Class {
	#name : 'CGTGPreservationRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'repairFraction',
		'headshotRepairFraction',
		'durationSeconds'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGPreservationRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| fraction |
	(anEvent isWeaponDefeatFrom: aWeapon) ifFalse: [ ^ #() ].
	fraction := (anEvent factAt: #headshot) == true
			ifTrue: [ repairFraction + headshotRepairFraction ]
			ifFalse: [ repairFraction ].
	^ {CGGameplayEffect
			kind: #repairArmor
			target: aBuild
			value: (CGArmorRepair fraction: fraction durationSeconds: durationSeconds)
			confirms: #armorRepairStarted}
]

{ #category : 'configuring' }
CGTGPreservationRule >> repairFraction: aFraction extraHeadshotRepair: anExtra durationSeconds: seconds [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aFraction.
	CGAttributeValue validateMagnitude: anExtra.
	CGAttributeValue validateMagnitude: seconds.
	(aFraction > 0 and: [ anExtra >= 0 and: [ seconds > 0 ] ])
		ifFalse: [ self error: 'Preservation needs a positive repair and duration' ].
	repairFraction := aFraction.
	headshotRepairFraction := anExtra.
	durationSeconds := seconds
]
