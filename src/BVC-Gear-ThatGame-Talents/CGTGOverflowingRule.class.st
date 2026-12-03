"
Counts confirmed reloads from empty and emits a base magazine capacity grant.
"
Class {
	#name : 'CGTGOverflowingRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'reloadThreshold',
		'baseCapacityMultiplier'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'testing' }
CGTGOverflowingRule >> countsReload: anEvent from: aWeapon [
	^ anEvent kind == #weaponReloaded
		and: [ anEvent source == aWeapon and: [ (anEvent factAt: #roundsBeforeReload) == 0 ] ]
]

{ #category : 'gameplay' }
CGTGOverflowingRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| reloads |
	(self countsReload: anEvent from: aWeapon) ifFalse: [ ^ #() ].
	reloads := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ 0 ].
	reloads + 1 = reloadThreshold ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #grantBaseMagazineCapacityMultiplier
			target: aWeapon
			value: baseCapacityMultiplier
			confirms: #baseMagazineCapacityMultiplierApplied}
]

{ #category : 'encounter state' }
CGTGOverflowingRule >> nextStateAfter: anEvent state: previousCount origin: aWeapon [
	| reloads |
	(self countsReload: anEvent from: aWeapon) ifFalse: [ ^ previousCount ].
	reloads := (previousCount ifNil: [ 0 ]) + 1.
	^ reloads = reloadThreshold ifFalse: [ reloads ]
]

{ #category : 'configuring' }
CGTGOverflowingRule >> reloadThreshold: aCount baseCapacityMultiplier: aMultiplier [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aMultiplier.
	(aCount isInteger and: [ aCount > 0 and: [ aMultiplier > 1 ] ])
		ifFalse: [ self
				error: 'Overflowing needs a positive reload threshold and a capacity increase' ].
	reloadThreshold := aCount.
	baseCapacityMultiplier := aMultiplier
]
