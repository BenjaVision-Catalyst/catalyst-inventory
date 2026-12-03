"
Grants timed Weapon Damage and Rate of Fire based on magazine capacity at an empty reload.
"
Class {
	#name : 'CGTGFrenzyRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'weaponDamageGroup',
		'rateOfFire',
		'rateGroup',
		'roundsPerStep',
		'bonusPerStep',
		'durationSeconds'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'catalog' }
CGTGFrenzyRule >> catalogDependencies [
	^ {weaponDamage.
		weaponDamageGroup.
		rateOfFire.
		rateGroup}
]

{ #category : 'gameplay' }
CGTGFrenzyRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	^ #()
]

{ #category : 'encounter state' }
CGTGFrenzyRule >> nextStateAfter: anEvent state: previousWindow origin: aWeapon [
	| capacity bonus |
	(anEvent kind == #weaponReloaded
		and: [ anEvent source == aWeapon and: [ (anEvent factAt: #roundsBeforeReload) == 0 ] ])
		ifFalse: [ ^ previousWindow ].
	capacity := (anEvent factAt: #magazineCapacity) ifNil: [ ^ previousWindow ].
	(previousWindow notNil and: [ previousWindow isActiveAt: anEvent time ])
		ifTrue: [ ^ previousWindow ].
	bonus := capacity // roundsPerStep * bonusPerStep.
	^ CGTGFrenzyWindow bonus: bonus expiresAt: anEvent time + durationSeconds
]

{ #category : 'configuring' }
CGTGFrenzyRule >> rateOfFire: anAttribute group: aGroup [
	self requireCatalogDraft.
	rateOfFire := anAttribute.
	rateGroup := aGroup
]

{ #category : 'configuring' }
CGTGFrenzyRule >> roundsPerStep: aCount bonusPerStep: aBonus durationSeconds: seconds [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aBonus.
	CGAttributeValue validateMagnitude: seconds.
	(aCount isInteger and: [ aCount > 0 and: [ aBonus > 0 and: [ seconds > 0 ] ] ])
		ifFalse: [ self error: 'Frenzy needs a positive round step, bonus and duration' ].
	roundsPerStep := aCount.
	bonusPerStep := aBonus.
	durationSeconds := seconds
]

{ #category : 'stats' }
CGTGFrenzyRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| window scope |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	window := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	((window isActiveAt: aBuild confirmedServerTime)
		and: [ window bonus isZero not ]) ifFalse: [ ^ #() ].
	scope := CGStatScope equippedItem.
	^ {CGStatContribution
			groupBonus: window bonus
			to: weaponDamage
			group: weaponDamageGroup
			scope: scope.
		CGStatContribution
			groupBonus: window bonus
			to: rateOfFire
			group: rateGroup
			scope: scope}
]

{ #category : 'configuring' }
CGTGFrenzyRule >> weaponDamage: anAttribute group: aGroup [
	self requireCatalogDraft.
	weaponDamage := anAttribute.
	weaponDamageGroup := aGroup
]
