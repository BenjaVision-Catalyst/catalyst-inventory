"
Amplifies the swapped weapon's damage within its weapon type's distance band.
"
Class {
	#name : 'CGTGVersatileRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'closeTypes',
		'midTypes',
		'farTypes',
		'edgeFactor',
		'midFactor'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGVersatileRule >> catalogDependencies [
	^ {weaponDamage} , closeTypes , midTypes , farTypes
]

{ #category : 'gameplay' }
CGTGVersatileRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| swap period state |
	swap := anEvent weaponSwap ifNil: [ ^ #() ].
	(aBuild includesWeaponsInSwap: swap) ifFalse: [ ^ #() ].
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ #() ].
	state := self
			stateFor: (aBuild ruleStateFor: self origin: anItem)
			during: period.
	((self qualifies: swap in: aBuild)
		and: [ state canActivateType: swap target type at: anEvent time ])
		ifTrue: [ ^ {(CGGameplayEffect
					kind: #talentBonusActivated
					target: anItem
					value: swap target) initializeDurationSeconds: 10} ].
	(state hasWindowAt: anEvent time)
		ifTrue: [ ^ {CGGameplayEffect
					kind: #talentBonusEnded
					target: anItem
					value: nil} ].
	^ #()
]

{ #category : 'distance bands' }
CGTGVersatileRule >> factorAt: metres for: aType [
	metres < 15
		ifTrue: [ ^ (closeTypes identityIncludes: aType) ifTrue: [ edgeFactor ] ifFalse: [ 1 ] ].
	metres > 25
		ifTrue: [ ^ (farTypes identityIncludes: aType) ifTrue: [ edgeFactor ] ifFalse: [ 1 ] ].
	^ (midTypes identityIncludes: aType) ifTrue: [ midFactor ] ifFalse: [ 1 ]
]

{ #category : 'encounter state' }
CGTGVersatileRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anItem [
	| swap period state |
	swap := anEvent weaponSwap ifNil: [ ^ previous ].
	(aBuild includesWeaponsInSwap: swap) ifFalse: [ ^ previous ].
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ nil ].
	state := self stateFor: previous during: period.
	((self qualifies: swap in: aBuild)
		and: [ state canActivateType: swap target type at: anEvent time ])
		ifFalse: [ ^ state copyWithoutWindow ].
	^ state
		copyActivating: swap target
		during: (aBuild equipmentPeriodFor: swap target)
		at: anEvent time
]

{ #category : 'gameplay' }
CGTGVersatileRule >> qualifies: aSwap in: aBuild [
	^ (aBuild includesPrimarySecondaryWeaponsInSwap: aSwap)
		and: [ self supportsType: aSwap target type ]
]

{ #category : 'stat calculation' }
CGTGVersatileRule >> statContributionsFor: aContext in: aBuild origin: anItem [
	| state period weapon weaponContext metres factor |
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ #() ].
	weapon := aContext sourceItem ifNil: [ ^ #() ].
	state := self
			stateFor: (aBuild ruleStateFor: self origin: anItem)
			during: period.
	(state
		appliesTo: weapon
		during: (aBuild equipmentPeriodFor: weapon)
		at: aBuild confirmedServerTime) ifFalse: [ ^ #() ].
	weaponContext := aContext weaponContext ifNil: [ ^ #() ].
	metres := weaponContext distanceMetres ifNil: [ ^ #() ].
	factor := self factorAt: metres for: weapon type.
	factor = 1 ifTrue: [ ^ #() ].
	^ {CGStatContribution
			amplifier: factor
			to: weaponDamage
			scope: CGStatScope unrestricted}
]

{ #category : 'encounter state' }
CGTGVersatileRule >> stateFor: previous during: aPeriod [
	^ (previous notNil and: [ previous wearPeriod == aPeriod ])
		ifTrue: [ previous ]
		ifFalse: [ CGTGVersatileState new initializeWearPeriod: aPeriod ]
]

{ #category : 'testing' }
CGTGVersatileRule >> supportsType: aType [
	^ (closeTypes identityIncludes: aType)
		or: [ (midTypes identityIncludes: aType) or: [ farTypes identityIncludes: aType ] ]
]

{ #category : 'configuring' }
CGTGVersatileRule >> weaponDamage: anAttribute closeTypes: near midTypes: medium farTypes: distant edgeFactor: edge midFactor: middle [
	self requireCatalogDraft.
	weaponDamage := anAttribute.
	closeTypes := near asArray copy.
	midTypes := medium asArray copy.
	farTypes := distant asArray copy.
	edgeFactor := edge.
	midFactor := middle
]
