"
Starts a damage bonus on a confirmed swap, or suppresses it if the bonus is already active.
"
Class {
	#name : 'CGTGGunslingerRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'group',
		'pveBonus',
		'pvpBonus',
		'pveSeconds',
		'pvpSeconds'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGGunslingerRule >> catalogDependencies [
	^ {weaponDamage.
		group}
]

{ #category : 'gameplay' }
CGTGGunslingerRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'testing' }
CGTGGunslingerRule >> isEquippedWeaponSwap: anEvent in: aBuild [
	| swapped equipment |
	swapped := anEvent weaponSwap ifNil: [ ^ false ].
	equipment := aBuild equippedItems.
	^ {swapped source.
		swapped target}
		allSatisfy: [ :instance | (equipment identityIncludes: instance) and: [ instance item isWeapon ] ]
]

{ #category : 'encounter state' }
CGTGGunslingerRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: aVest [
	| mode window expiry kind nextState |
	(self isEquippedWeaponSwap: anEvent in: aBuild) ifFalse: [ ^ previousState ].
	mode := anEvent combatMode.
	window := self
			windowIn: previousState
			mode: mode
			at: anEvent time.
	(window notNil and: [ window value == #suppressed ])
		ifTrue: [ ^ previousState ].
	kind := window ifNil: [ #active ] ifNotNil: [ #suppressed ].
	expiry := anEvent time
			+ (mode == #pvp ifTrue: [ pvpSeconds ] ifFalse: [ pveSeconds ]).
	nextState := previousState
			ifNil: [ Dictionary new ]
			ifNotNil: [ previousState copy ].
	nextState at: mode put: expiry -> kind.
	^ nextState
]

{ #category : 'stat calculation' }
CGTGGunslingerRule >> statContributionsFor: aContext in: aBuild origin: aVest [
	| mode window bonus |
	mode := aContext effectiveCombatMode.
	window := self
			windowIn: (aBuild ruleStateFor: self origin: aVest)
			mode: mode
			at: aBuild confirmedServerTime.
	(window notNil and: [ window value == #active ]) ifFalse: [ ^ #() ].
	bonus := mode == #pvp ifTrue: [ pvpBonus ] ifFalse: [ pveBonus ].
	^ {CGStatContribution
			groupBonus: bonus
			to: weaponDamage
			group: group
			scope: CGStatScope unrestricted}
]

{ #category : 'configuring' }
CGTGGunslingerRule >> weaponDamage: anAttribute group: aGroup pve: aPvEBonus for: aPvEDuration pvp: aPvPBonus for: aPvPDuration [
	self requireCatalogDraft.
	weaponDamage := anAttribute.
	group := aGroup.
	pveBonus := aPvEBonus.
	pvpBonus := aPvPBonus.
	pveSeconds := aPvEDuration.
	pvpSeconds := aPvPDuration
]

{ #category : 'encounter state' }
CGTGGunslingerRule >> windowIn: aState mode: aMode at: aTime [
	| window |
	window := aState ifNotNil: [ :windows | windows at: aMode ifAbsent: [ nil ] ].
	^ (window notNil and: [ aTime < window key ]) ifTrue: [ window ]
]
