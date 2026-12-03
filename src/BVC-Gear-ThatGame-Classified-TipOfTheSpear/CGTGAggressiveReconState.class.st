Class {
	#name : 'CGTGAggressiveReconState',
	#superclass : 'CFObject',
	#instVars : [
		'combatMode',
		'weapon',
		'wearer',
		'nextAmmoAt',
		'killCount',
		'signatureDamageUntil',
		'totalDamageUntil',
		'reloadPending'
	],
	#category : 'BVC-Gear-ThatGame-Classified-TipOfTheSpear',
	#package : 'BVC-Gear-ThatGame-Classified-TipOfTheSpear'
}

{ #category : 'gameplay' }
CGTGAggressiveReconState >> ammoGrantsDueAt: aTime [
	| grants |
	aTime < nextAmmoAt ifTrue: [ ^ 0 ].
	grants := (aTime - nextAmmoAt) // 60 + 1.
	nextAmmoAt := nextAmmoAt + (grants * 60).
	^ grants
]

{ #category : 'accessing' }
CGTGAggressiveReconState >> combatMode [
	^ combatMode
]

{ #category : 'initialization' }
CGTGAggressiveReconState >> combatMode: aMode weapon: aWeapon wearer: anActor [
	combatMode := aMode.
	weapon := aWeapon.
	wearer := anActor.
	killCount := 0.
	reloadPending := false
]

{ #category : 'gameplay' }
CGTGAggressiveReconState >> consumeReloadBonus [
	reloadPending := false
]

{ #category : 'accessing' }
CGTGAggressiveReconState >> killCount [
	^ killCount
]

{ #category : 'accessing' }
CGTGAggressiveReconState >> nextAmmoAt: aTime [
	nextAmmoAt := aTime
]

{ #category : 'gameplay' }
CGTGAggressiveReconState >> recordSignatureDefeatAt: aTime [
	killCount := killCount + 1.
	signatureDamageUntil := aTime + 10.
	reloadPending := true
]

{ #category : 'gameplay' }
CGTGAggressiveReconState >> recordTotalDamageAt: aTime forSeconds: seconds [
	totalDamageUntil := aTime + seconds
]

{ #category : 'accessing' }
CGTGAggressiveReconState >> reloadPending [
	^ reloadPending
]

{ #category : 'testing' }
CGTGAggressiveReconState >> signatureDamageActiveAt: aTime [
	^ signatureDamageUntil notNil and: [ aTime < signatureDamageUntil ]
]

{ #category : 'testing' }
CGTGAggressiveReconState >> totalDamageActiveAt: aTime [
	^ totalDamageUntil notNil and: [ aTime < totalDamageUntil ]
]

{ #category : 'accessing' }
CGTGAggressiveReconState >> weapon [
	^ weapon
]

{ #category : 'accessing' }
CGTGAggressiveReconState >> wearer [
	^ wearer
]

{ #category : 'accessing' }
CGTGAggressiveReconState >> wearer: anActor [
	wearer := anActor
]
