Class {
	#name : 'CGTGBarrageRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'rateOfFire',
		'rateGroup'
	],
	#category : 'BVC-Gear-ThatGame-Specialization-Gunner',
	#package : 'BVC-Gear-ThatGame-Specialization-Gunner'
}

{ #category : 'catalog' }
CGTGBarrageRule >> catalogDependencies [
	^ super catalogDependencies
		, {rateOfFire.
				rateGroup}
]

{ #category : 'gameplay' }
CGTGBarrageRule >> effectsFor: anEvent in: aBuild origin: aPerk [
	^ #()
]

{ #category : 'gameplay' }
CGTGBarrageRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aPerk [
	(anEvent kind == #enemyDefeated and: [ anEvent isWearerDefeatIn: aBuild ])
		ifTrue: [ ^ anEvent time + 5 ].
	^ previous
]

{ #category : 'initialization' }
CGTGBarrageRule >> rateOfFire: anAttribute group: aGroup [
	rateOfFire := anAttribute.
	rateGroup := aGroup
]

{ #category : 'calculating' }
CGTGBarrageRule >> statContributionsFor: aContext in: aBuild origin: aPerk [
	| expiresAt |
	(aBuild includesEquippedWeapon: aContext sourceItem) ifFalse: [ ^ #() ].
	expiresAt := aBuild ruleStateFor: self origin: aPerk.
	(expiresAt isNil or: [ aBuild confirmedServerTime >= expiresAt ])
		ifTrue: [ ^ #() ].
	^ {CGStatContribution
			groupBonus: 0.05
			to: rateOfFire
			group: rateGroup
			scope: CGStatScope unrestricted}
]
