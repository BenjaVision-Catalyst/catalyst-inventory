Class {
	#name : 'CGTGBreatheFreeRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'movementSpeed',
		'movementSpeedGroup',
		'magazineCapacity'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'catalog' }
CGTGBreatheFreeRule >> catalogDependencies [
	^ {weaponDamage.
		movementSpeed.
		movementSpeedGroup.
		magazineCapacity}
]

{ #category : 'gameplay' }
CGTGBreatheFreeRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| state |
	(anEvent source == aWeapon and: [ anEvent kind == #weaponShot ])
		ifFalse: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	state hasCharge ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			modifyShotDamageOf: aWeapon
			with: (CGStatContribution
					amplifier: 1.75
					to: weaponDamage
					scope: CGStatScope equippedItem)}
]

{ #category : 'gameplay' }
CGTGBreatheFreeRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aWeapon [
	| state |
	anEvent source == aWeapon ifFalse: [ ^ previous ].
	anEvent kind == #weaponMovement
		ifTrue: [ state := previous ifNil: [ CGTGBreatheFreeState empty ].
			^ state
				recordMovement: anEvent
				capacity: (aBuild fittedMagazineCapacityFor: aWeapon rule: magazineCapacity) floor ].
	(anEvent kind == #weaponShot
		and: [ previous notNil and: [ previous hasCharge ] ])
		ifTrue: [ ^ previous spendCharge ].
	anEvent defeatedEnemy
		ifNotNil: [ state := previous ifNil: [ CGTGBreatheFreeState empty ].
			^ state refreshSpeedBonusAt: anEvent time ].
	^ previous
]

{ #category : 'gameplay' }
CGTGBreatheFreeRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| state |
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	(state hasSpeedBonusAt: aBuild confirmedServerTime) ifFalse: [ ^ #() ].
	^ {CGStatContribution
			groupBonus: 0.20
			to: movementSpeed
			group: movementSpeedGroup
			scope: CGStatScope unrestricted}
]

{ #category : 'catalog' }
CGTGBreatheFreeRule >> weaponDamage: anAttribute movementSpeed: aSpeed group: aGroup magazineCapacity: aStatRule [
	self requireCatalogDraft.
	weaponDamage := anAttribute.
	movementSpeed := aSpeed.
	movementSpeedGroup := aGroup.
	magazineCapacity := aStatRule.
	^ self
]
