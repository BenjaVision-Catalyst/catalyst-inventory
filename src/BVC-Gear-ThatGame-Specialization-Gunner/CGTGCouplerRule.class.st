Class {
	#name : 'CGTGCouplerRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'reloadSpeed'
	],
	#category : 'BVC-Gear-ThatGame-Specialization-Gunner',
	#package : 'BVC-Gear-ThatGame-Specialization-Gunner'
}

{ #category : 'catalog' }
CGTGCouplerRule >> catalogDependencies [
	^ super catalogDependencies , {reloadSpeed}
]

{ #category : 'gameplay' }
CGTGCouplerRule >> effectsFor: anEvent in: aBuild origin: aPerk [
	^ #()
]

{ #category : 'gameplay' }
CGTGCouplerRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aPerk [
	(anEvent kind == #weaponReloaded
		and: [ aBuild includesEquippedWeapon: anEvent source ])
		ifTrue: [ ^ ((previous ifNil: [ 0 ]) + 1) \\ 3 ].
	^ previous
]

{ #category : 'initialization' }
CGTGCouplerRule >> reloadSpeed: anAttribute [
	reloadSpeed := anAttribute
]

{ #category : 'calculating' }
CGTGCouplerRule >> statContributionsFor: aContext in: aBuild origin: aPerk [
	((aBuild includesEquippedWeapon: aContext sourceItem)
		and: [ (aBuild ruleStateFor: self origin: aPerk) = 2 ]) ifFalse: [ ^ #() ].
	^ {CGStatContribution
			flat: 0.50
			to: reloadSpeed
			scope: CGStatScope unrestricted}
]
