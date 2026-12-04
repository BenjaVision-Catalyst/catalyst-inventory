Class {
	#name : 'CGTGOstracizeRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'damageTaken'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'private' }
CGTGOstracizeRule >> canMarkOn: anEvent in: aBuild among: someEnemies [
	^ (anEvent shotHitEnemy or: [ anEvent hitEnemy ])
		and: [ (aBuild includesEquippedWeapon: anEvent source)
				and: [ someEnemies identityIncludes: anEvent target ] ]
]

{ #category : 'gameplay' }
CGTGOstracizeRule >> effectsFor: anEvent in: aBuild origin: kneepads [
	| previous next oldMark newMark effects |
	previous := aBuild ruleStateFor: self origin: kneepads.
	next := self
			nextStateAfter: anEvent
			state: previous
			in: aBuild
			origin: kneepads.
	next == previous ifTrue: [ ^ #() ].
	oldMark := previous ifNotNil: [ :presentValue | presentValue markedEnemy ].
	newMark := next ifNotNil: [ :presentValue | presentValue markedEnemy ].
	(oldMark == newMark
		and: [ oldMark isNil or: [ previous expiresAt = next expiresAt ] ])
		ifTrue: [ ^ #() ].
	effects := OrderedCollection new.
	oldMark
		ifNotNil: [ effects
				add: (CGGameplayEffect
						kind: #ostracizeMarkCleared
						target: oldMark
						value: nil) ].
	newMark
		ifNotNil: [ effects
				add: ((CGGameplayEffect
						kind: #ostracizeMarked
						target: newMark
						value: nil)
						initializeDurationSeconds: next expiresAt - anEvent time;
						yourself) ].
	^ effects
]

{ #category : 'gameplay' }
CGTGOstracizeRule >> nextStateAfter: anEvent state: previous in: aBuild origin: kneepads [
	| period mode current enemies mark expiry defeated |
	period := aBuild equipmentPeriodFor: kneepads.
	mode := aBuild combatModeForEvent: anEvent.
	current := (previous notNil and: [ previous period == period ])
			ifTrue: [ previous ].
	enemies := current
			ifNil: [ #() ]
			ifNotNil: [ :presentValue | presentValue enemies ].
	anEvent kind == #combatRosterObserved
		ifTrue: [ enemies := (anEvent factAt: #combatEnemies) collect: #actor ].
	defeated := anEvent defeatedEnemy.
	defeated
		ifNotNil: [ enemies := enemies reject: [ :enemy | enemy == defeated ] ].
	mark := current ifNotNil: [ current activeMarkAt: anEvent time inMode: mode ].
	(mark notNil
		and: [ enemies size <= 1 or: [ (enemies identityIncludes: mark) not ] ])
		ifTrue: [ mark := nil ].
	expiry := mark ifNotNil: [ current expiresAt ].
	(mark isNil
		and: [ enemies size > 1
				and: [ self
						canMarkOn: anEvent
						in: aBuild
						among: enemies ] ])
		ifTrue: [ mark := anEvent target.
			expiry := anEvent time + (mode == #pvp ifTrue: [ 4 ] ifFalse: [ 15 ]) ].
	(current isNil and: [ enemies isEmpty ]) ifTrue: [ ^ nil ].
	(current notNil
		and: [ current combatMode == mode
				and: [ current enemies = enemies
						and: [ current markedEnemy == mark and: [ current expiresAt = expiry ] ] ] ])
		ifTrue: [ ^ current ].
	^ CGTGOstracizeState
		period: period
		mode: mode
		enemies: enemies
		mark: mark
		until: expiry
]

{ #category : 'gameplay' }
CGTGOstracizeRule >> statContributionsFor: aContext in: aBuild origin: kneepads [
	| state mode mark weapon |
	state := (aBuild ruleStateFor: self origin: kneepads) ifNil: [ ^ #() ].
	state period == (aBuild equipmentPeriodFor: kneepads) ifFalse: [ ^ #() ].
	mode := aContext effectiveCombatMode.
	mark := (state activeMarkAt: aBuild confirmedServerTime inMode: mode)
			ifNil: [ ^ #() ].
	aContext attackingActor == mark
		ifTrue: [ ^ {CGStatContribution
					amplifier: (mode == #pvp ifTrue: [ 3.20 ] ifFalse: [ 7 ])
					to: damageTaken
					scope: CGStatScope unrestricted} ].
	weapon := aContext weaponContext ifNil: [ ^ #() ].
	((aBuild includesEquippedWeapon: weapon sourceItem)
		and: [ weapon target ~~ mark and: [ state enemies identityIncludes: weapon target ] ])
		ifFalse: [ ^ #() ].
	^ {CGStatContribution
			amplifier: (mode == #pvp ifTrue: [ 1.22 ] ifFalse: [ 1.20 ])
			to: weaponDamage
			scope: CGStatScope unrestricted}
]

{ #category : 'initialization' }
CGTGOstracizeRule >> weaponDamage: aWeaponAttribute damageTaken: anIncomingAttribute [
	weaponDamage := aWeaponAttribute.
	damageTaken := anIncomingAttribute
]
