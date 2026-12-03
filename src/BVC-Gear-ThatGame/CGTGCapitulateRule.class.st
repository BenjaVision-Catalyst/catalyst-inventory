Class {
	#name : 'CGTGCapitulateRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'movementSpeed',
		'movementSpeedGroup'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'catalog' }
CGTGCapitulateRule >> catalogDependencies [
	^ {movementSpeed.
		movementSpeedGroup}
]

{ #category : 'gameplay' }
CGTGCapitulateRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| pellets penalty |
	(anEvent source == aWeapon and: [ anEvent shotHitEnemy ]) ifFalse: [ ^ #() ].
	pellets := anEvent factAt: #pelletsOnTarget.
	pellets ifNil: [ self error: 'Capitulate needs a confirmed pellet count' ].
	pellets = 0 ifTrue: [ ^ #() ].
	penalty := CGStatContribution
			groupBonus: (pellets / 25 min: 1) negated
			to: movementSpeed
			group: movementSpeedGroup
			scope: CGStatScope unrestricted.
	^ {CGReplacingTimedStatEffect
			grant: {penalty}
			to: anEvent target
			expiresAt: anEvent time + 5
			replacing: self}
]

{ #category : 'catalog' }
CGTGCapitulateRule >> movementSpeed: anAttribute group: aGroup [
	self requireCatalogDraft.
	movementSpeed := anAttribute.
	movementSpeedGroup := aGroup.
	^ self
]
