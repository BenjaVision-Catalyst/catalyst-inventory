Class {
	#name : 'CGTGOnPointRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'weaponDamage',
		'weaponHandling',
		'damageGroup',
		'eligibleWeaponTypes',
		'chestTalent',
		'backpackTalent'
	],
	#category : 'BVC-Gear-ThatGame-Classified-BreakingPoint',
	#package : 'BVC-Gear-ThatGame-Classified-BreakingPoint'
}

{ #category : 'private' }
CGTGOnPointRule >> actionFor: anEvent state: state mode: aMode in: aBuild [
	| weapon capacity |
	weapon := anEvent source.
	(aMode == #pvp
		and: [ anEvent weaponSwap notNil and: [ self isEligible: weapon in: aBuild ] ])
		ifTrue: [ ^ #swap ].
	(state notNil
		and: [ anEvent kind == #weaponReloaded and: [ weapon == state weapon ] ])
		ifTrue: [ state hasBonus ifTrue: [ ^ #cancel ].
			^ (self stacksOnReload: anEvent state: state) > 0 ifTrue: [ #activate ] ].
	(state notNil and: [ state hasBonus ]) ifTrue: [ ^ nil ].
	(anEvent hitEnemy and: [ self isEligible: weapon in: aBuild ])
		ifFalse: [ ^ nil ].
	capacity := anEvent factAt: #magazineCapacity.
	(capacity notNil and: [ capacity > 0 ]) ifFalse: [ ^ nil ].
	^ (state isNil
		or: [ state weapon ~~ weapon
				or: [ state stacks ~= (self stacksAfterHit: anEvent state: state) ] ])
		ifTrue: [ #stack ]
]

{ #category : 'catalog support' }
CGTGOnPointRule >> catalogDependencies [
	^ {weaponDamage.
		weaponHandling.
		damageGroup.
		chestTalent.
		backpackTalent} , eligibleWeaponTypes
]

{ #category : 'private' }
CGTGOnPointRule >> damagePerStackInMode: aMode in: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: backpackTalent.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 0.06 ] ifFalse: [ 0.035 ] ]
		ifFalse: [ upgraded ifTrue: [ 0.09 ] ifFalse: [ 0.04 ] ]
]

{ #category : 'private' }
CGTGOnPointRule >> durationInMode: aMode in: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: chestTalent.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 18 ] ifFalse: [ 10 ] ]
		ifFalse: [ upgraded ifTrue: [ 40 ] ifFalse: [ 20 ] ]
]

{ #category : 'gameplay' }
CGTGOnPointRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| mode state effects action expired |
	mode := aBuild combatModeForEvent: anEvent.
	state := aBuild ruleStateFor: self origin: anActivation.
	(state notNil and: [ state combatMode ~~ mode ]) ifTrue: [ state := nil ].
	effects := OrderedCollection new.
	expired := (state notNil and: [ state expiresBy: anEvent time ])
			ifTrue: [ state weapon ].
	expired
		ifNotNil: [ effects
				add: (CGGameplayEffect
						kind: #onPointEnded
						target: expired
						value: nil).
			(aBuild includesEquippedWeapon: expired)
				ifTrue: [ effects add: (CGGameplayEffect refillMagazineOf: expired) ].
			state := nil ].
	action := self
			actionFor: anEvent
			state: state
			mode: mode
			in: aBuild.
	action == #activate
		ifTrue: [ effects
				add: ((CGGameplayEffect
						kind: #onPointActivated
						target: anEvent source
						value: (self stacksOnReload: anEvent state: state))
						initializeDurationSeconds: (self durationInMode: mode in: anActivation);
						yourself).
			mode == #pve
				ifTrue: [ effects add: (CGGameplayEffect refillMagazineOf: anEvent source) ] ].
	(action == #cancel
		or: [ action == #swap
				and: [ state notNil and: [ state hasBonus and: [ state weapon == anEvent source ] ] ] ])
		ifTrue: [ effects
				add: (CGGameplayEffect
						kind: #onPointEnded
						target: anEvent source
						value: nil) ].
	(action == #swap and: [ anEvent source ~~ expired ])
		ifTrue: [ effects add: (CGGameplayEffect refillMagazineOf: anEvent source) ].
	action == #stack
		ifTrue: [ effects
				add: (CGGameplayEffect
						kind: #onPointStacksChanged
						target: anEvent source
						value: (self stacksAfterHit: anEvent state: state)) ].
	^ effects
]

{ #category : 'initialization' }
CGTGOnPointRule >> eligibleWeapons: someTypes chestTalent: aChestTalent backpackTalent: aBackpackTalent [
	eligibleWeaponTypes := someTypes asArray copy.
	chestTalent := aChestTalent.
	backpackTalent := aBackpackTalent
]

{ #category : 'private' }
CGTGOnPointRule >> isEligible: aWeapon in: aBuild [
	^ (aBuild includesEquippedWeapon: aWeapon)
		and: [ eligibleWeaponTypes identityIncludes: aWeapon type ]
]

{ #category : 'gameplay' }
CGTGOnPointRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| mode state action |
	mode := aBuild combatModeForEvent: anEvent.
	state := (previous notNil
			and: [ previous combatMode == mode and: [ (previous expiresBy: anEvent time) not ] ])
			ifTrue: [ previous ].
	action := self
			actionFor: anEvent
			state: state
			mode: mode
			in: aBuild.
	action == #activate
		ifTrue: [ ^ CGTGOnPointState
				weapon: anEvent source
				stacks: (self stacksOnReload: anEvent state: state)
				activeUntil: anEvent time + (self durationInMode: mode in: anActivation)
				mode: mode ].
	action == #stack
		ifTrue: [ ^ CGTGOnPointState
				weapon: anEvent source
				stacks: (self stacksAfterHit: anEvent state: state)
				activeUntil: nil
				mode: mode ].
	(action == #cancel
		or: [ action == #swap and: [ state notNil and: [ state weapon == anEvent source ] ] ])
		ifTrue: [ ^ nil ].
	^ state
]

{ #category : 'private' }
CGTGOnPointRule >> stacksAfterHit: anEvent state: state [
	| count |
	count := (state notNil and: [ state weapon == anEvent source ])
			ifTrue: [ state stacks ]
			ifFalse: [ 0 ].
	^ (anEvent factAt: #magazineCapacity) min: count + 1
]

{ #category : 'private' }
CGTGOnPointRule >> stacksOnReload: anEvent state: state [
	^ state stacks
		min: ((anEvent factAt: #magazineCapacity) ifNil: [ state stacks ])
]

{ #category : 'gameplay' }
CGTGOnPointRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| state mode handling damage |
	state := (aBuild ruleStateFor: self origin: anActivation) ifNil: [ ^ #() ].
	mode := aContext effectiveCombatMode.
	(state hasBonus
		and: [ state combatMode == mode
				and: [ aContext sourceItem == state weapon
						and: [ (state expiresBy: aBuild confirmedServerTime) not ] ] ])
		ifFalse: [ ^ #() ].
	handling := state stacks * (mode == #pvp ifTrue: [ 0.025 ] ifFalse: [ 0.02 ]).
	damage := state stacks * (self damagePerStackInMode: mode in: anActivation).
	^ {CGStatContribution
			flat: handling
			to: weaponHandling
			scope: CGStatScope unrestricted.
		CGStatContribution
			groupBonus: damage
			to: weaponDamage
			group: damageGroup
			scope: CGStatScope unrestricted}
]

{ #category : 'gameplay' }
CGTGOnPointRule >> triggersOnWeaponSwap [
	^ true
]

{ #category : 'initialization' }
CGTGOnPointRule >> weaponDamage: aDamage weaponHandling: handling group: aGroup [
	weaponDamage := aDamage.
	weaponHandling := handling.
	damageGroup := aGroup
]
