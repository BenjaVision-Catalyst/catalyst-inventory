"
Refills the magazine on a consecutive defeat threshold and applies a timed weapon bonus.
"
Class {
	#name : 'CGTGPummelRule',
	#superclass : 'CGStatModifierRule',
	#instVars : [
		'defeatThreshold',
		'durationSeconds'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'configuring' }
CGTGPummelRule >> defeatThreshold: aCount durationSeconds: seconds [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: seconds.
	(aCount isInteger and: [ aCount > 0 and: [ seconds > 0 ] ])
		ifFalse: [ self error: 'Pummel needs a positive defeat threshold and duration' ].
	defeatThreshold := aCount.
	durationSeconds := seconds
]

{ #category : 'gameplay' }
CGTGPummelRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| streak |
	(anEvent source == aWeapon and: [ self isDefeat: anEvent ]) ifFalse: [ ^ #() ].
	streak := (aBuild ruleStateFor: self origin: aWeapon)
			ifNil: [ 0 ]
			ifNotNil: [ :presentValue | presentValue streak ].
	streak + 1 = defeatThreshold ifFalse: [ ^ #() ].
	^ {CGGameplayEffect refillMagazineOf: aWeapon}
]

{ #category : 'testing' }
CGTGPummelRule >> isDefeat: anEvent [
	^ anEvent kind == #weaponHit
		and: [ anEvent target notNil and: [ (anEvent factAt: #defeatedTarget) == true ] ]
]

{ #category : 'encounter state' }
CGTGPummelRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: aWeapon [
	| streak expiry |
	(self isDefeat: anEvent) ifFalse: [ ^ previousState ].
	streak := previousState
			ifNil: [ 0 ]
			ifNotNil: [ :presentValue | presentValue streak ].
	expiry := previousState
			ifNotNil: [ :presentValue | presentValue damageBonusUntil ].
	anEvent source == aWeapon
		ifFalse: [ (streak isZero
				or: [ (aBuild equippedItems identityIncludes: anEvent source) not ])
				ifTrue: [ ^ previousState ].
			^ CGTGPummelState streak: 0 damageBonusUntil: expiry ].
	streak := streak + 1.
	streak = defeatThreshold
		ifTrue: [ streak := 0.
			(expiry isNil or: [ anEvent time >= expiry ])
				ifTrue: [ expiry := anEvent time + durationSeconds ] ].
	^ CGTGPummelState streak: streak damageBonusUntil: expiry
]

{ #category : 'stats' }
CGTGPummelRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| state |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	(state isDamageBonusActiveAt: aBuild confirmedServerTime) ifFalse: [ ^ #() ].
	^ self contributions
]
