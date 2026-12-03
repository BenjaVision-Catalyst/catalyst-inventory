Class {
	#name : 'CGTGFullStopRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'weaponDamageGroup',
		'headshotDamage',
		'magazineCapacity'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'catalog' }
CGTGFullStopRule >> catalogDependencies [
	^ {weaponDamage.
		weaponDamageGroup.
		headshotDamage.
		magazineCapacity}
]

{ #category : 'private' }
CGTGFullStopRule >> contributionsFor: aCount [
	^ {CGStatContribution
			groupBonus: aCount / 50
			to: weaponDamage
			group: weaponDamageGroup
			scope: CGStatScope equippedItem.
		CGStatContribution
			flat: aCount / 20
			to: headshotDamage
			scope: CGStatScope equippedItem}
]

{ #category : 'gameplay' }
CGTGFullStopRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| count wearer refill |
	anEvent source == aWeapon ifFalse: [ ^ #() ].
	count := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ 0 ].
	anEvent kind == #weaponShot
		ifTrue: [ ^ (self contributionsFor: count)
				collect: [ :contribution | CGGameplayEffect replaceShotStatOf: aWeapon with: contribution ] ].
	(anEvent kind == #weaponReloaded and: [ count > 0 ])
		ifTrue: [ wearer := (anEvent factAt: #wearer) ifNil: [ aBuild ].
			^ {CGBonusArmorEffect
					on: wearer
					armorFraction: count / 20
					forSeconds: 10} ].
	(anEvent defeatedEnemy notNil and: [ anEvent wasHeadshot ]) ifFalse: [ ^ #() ].
	refill := self
			refillFor: anEvent
			in: aBuild
			origin: aWeapon.
	^ refill = 0
		ifTrue: [ #() ]
		ifFalse: [ {CGGameplayEffect restoreMagazineRounds: refill to: aWeapon} ]
]

{ #category : 'gameplay' }
CGTGFullStopRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	| gained |
	anEvent source == aWeapon ifFalse: [ ^ previous ].
	anEvent kind == #weaponReloaded ifTrue: [ ^ nil ].
	anEvent hitEnemy ifFalse: [ ^ previous ].
	gained := anEvent wasHeadshot ifTrue: [ 2 ] ifFalse: [ 1 ].
	^ (previous ifNil: [ 0 ]) + gained min: 20
]

{ #category : 'private' }
CGTGFullStopRule >> refillFor: anEvent in: aBuild origin: aWeapon [
	| remaining capacity |
	capacity := (anEvent factAt: #magazineCapacity)
			ifNil: [ (aBuild fittedMagazineCapacityFor: aWeapon rule: magazineCapacity) floor ].
	remaining := anEvent factAt: #roundsRemaining.
	(remaining notNil and: [ capacity > 0 and: [ remaining <= capacity ] ])
		ifFalse: [ self
				error: 'Dread Edict needs the confirmed remaining rounds on headshot defeat' ].
	^ capacity - remaining
]

{ #category : 'gameplay' }
CGTGFullStopRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| count |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	count := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	^ count = 0 ifTrue: [ #() ] ifFalse: [ self contributionsFor: count ]
]

{ #category : 'catalog' }
CGTGFullStopRule >> weaponDamage: damage group: damageGroup headshotDamage: headshots magazineCapacity: capacity [
	self requireCatalogDraft.
	weaponDamage := damage.
	weaponDamageGroup := damageGroup.
	headshotDamage := headshots.
	magazineCapacity := capacity.
	^ self
]
