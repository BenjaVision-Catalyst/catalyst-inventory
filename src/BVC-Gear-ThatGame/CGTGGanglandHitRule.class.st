Class {
	#name : 'CGTGGanglandHitRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'catalog' }
CGTGGanglandHitRule >> catalogDependencies [
	^ {weaponDamage}
]

{ #category : 'gameplay' }
CGTGGanglandHitRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| agent markedBy alreadyMarked factor effects |
	(anEvent source == aWeapon and: [ anEvent shotHitEnemy ]) ifFalse: [ ^ #() ].
	agent := (anEvent factAt: #ganglandAgent)
			ifNil: [ self error: 'Gangland Hit requires confirmed encounter marks' ].
	markedBy := anEvent factAt: #ganglandMarkedBy.
	alreadyMarked := markedBy identityIncludes: agent.
	factor := 6 / 5
			+ ((markedBy size - (alreadyMarked ifTrue: [ 1 ] ifFalse: [ 0 ])) / 20).
	effects := OrderedCollection
			with: (CGGameplayEffect
					modifyShotDamageOf: aWeapon
					with: (CGStatContribution
							amplifier: factor
							to: weaponDamage
							scope: CGStatScope equippedItem)).
	(alreadyMarked not and: [ markedBy size < 4 ])
		ifTrue: [ effects
				add: (CGGameplayEffect
						kind: #moveGanglandMark
						target: anEvent target
						value: agent) ].
	^ effects
]

{ #category : 'catalog' }
CGTGGanglandHitRule >> weaponDamage: anAttribute [
	self requireCatalogDraft.
	weaponDamage := anAttribute
]
