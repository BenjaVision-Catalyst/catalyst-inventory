"
Tracks Big Alejandro’s cover firing stacks and snapshots damage at the shot.
"
Class {
	#name : 'CGTGCoverShooterRule',
	#superclass : 'CGStatModifierRule',
	#category : 'BVC-Gear-ThatGame-LightMachineGuns',
	#package : 'BVC-Gear-ThatGame-LightMachineGuns'
}

{ #category : 'stats' }
CGTGCoverShooterRule >> contributionFor: aCount [
	| bonus |
	bonus := self contributions first.
	^ CGStatContribution
		groupBonus: aCount * bonus magnitude
		to: bonus attribute
		group: bonus group
		scope: bonus scope
]

{ #category : 'evaluation' }
CGTGCoverShooterRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| previous count |
	(anEvent kind == #weaponShot and: [ anEvent source == aWeapon ])
		ifFalse: [ ^ #() ].
	previous := aBuild ruleStateFor: self origin: aWeapon.
	count := previous ifNil: [ 0 ] ifNotNil: [ previous countAt: anEvent time ].
	^ {CGGameplayEffect
			replaceShotStatOf: aWeapon
			with: (self contributionFor: count)}
]

{ #category : 'encounter state' }
CGTGCoverShooterRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	| count expiry |
	(anEvent weaponSwap ifNotNil: [ :swap | swap source == aWeapon ]) == true
		ifTrue: [ ^ nil ].
	anEvent source == aWeapon ifFalse: [ ^ previous ].
	(anEvent kind == #weaponReloaded or: [ anEvent kind == #weaponLeftCombat ])
		ifTrue: [ ^ nil ].
	count := previous ifNil: [ 0 ] ifNotNil: [ previous countAt: anEvent time ].
	(anEvent kind == #weaponShot and: [ anEvent inCover ])
		ifTrue: [ expiry := count = 0
					ifTrue: [ anEvent time + 15 ]
					ifFalse: [ previous expiresAt ].
			^ CGTGCoverShooterState count: (count + 1 min: 100) expiresAt: expiry ].
	(count > 0
		and: [ (anEvent isWeaponDefeatFrom: aWeapon)
				and: [ (anEvent factAt: #inCover) == true ] ])
		ifTrue: [ ^ CGTGCoverShooterState count: count expiresAt: anEvent time + 15 ].
	^ previous
]

{ #category : 'stats' }
CGTGCoverShooterRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| state count |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	count := state countAt: aBuild confirmedServerTime.
	count = 0 ifTrue: [ ^ #() ].
	^ {self contributionFor: count}
]
