"
Starts a Total Weapon Damage bonus on confirmed gadget damage.
"
Class {
	#name : 'CGTGSparkRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'group',
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'testing' }
CGTGSparkRule >> canActivateOn: anEvent state: previousState in: aBuild [
	| expiry |
	(anEvent kind == #gadgetDamagedEnemy
		and: [ anEvent target notNil and: [ aBuild includesEquippedGadget: anEvent source ] ])
		ifFalse: [ ^ false ].
	expiry := self expiryIn: previousState for: anEvent combatMode.
	^ expiry isNil or: [ anEvent time >= expiry ]
]

{ #category : 'publishing' }
CGTGSparkRule >> catalogDependencies [
	^ {weaponDamage.
		group}
]

{ #category : 'gameplay' }
CGTGSparkRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| current profile |
	current := aBuild ruleStateFor: self origin: aVest.
	(self
		canActivateOn: anEvent
		state: current
		in: aBuild) ifFalse: [ ^ #() ].
	profile := self profileFor: anEvent combatMode.
	^ {(CGGameplayEffect
			kind: #sparkActivated
			target: aVest
			value: profile first) initializeDurationSeconds: profile second}
]

{ #category : 'encounter state' }
CGTGSparkRule >> expiryIn: someWindows for: aMode [
	^ someWindows ifNotNil: [ :windows | windows at: aMode ifAbsent: [ nil ] ]
]

{ #category : 'encounter state' }
CGTGSparkRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: aVest [
	| mode windows |
	(self
		canActivateOn: anEvent
		state: previousState
		in: aBuild) ifFalse: [ ^ previousState ].
	mode := anEvent combatMode.
	windows := previousState
			ifNil: [ Dictionary new ]
			ifNotNil: [ previousState copy ].
	windows at: mode put: anEvent time + (self profileFor: mode) second.
	^ windows
]

{ #category : 'profiles' }
CGTGSparkRule >> profileFor: aMode [
	^ aMode == #pvp ifTrue: [ pvp ] ifFalse: [ pve ]
]

{ #category : 'stat calculation' }
CGTGSparkRule >> statContributionsFor: aContext in: aBuild origin: aVest [
	| mode expiry |
	mode := aContext effectiveCombatMode.
	expiry := self expiryIn: (aBuild ruleStateFor: self origin: aVest) for: mode.
	(expiry notNil and: [ aBuild confirmedServerTime < expiry ]) ifFalse: [ ^ #() ].
	^ {CGStatContribution
			groupBonus: (self profileFor: mode) first
			to: weaponDamage
			group: group
			scope: CGStatScope unrestricted}
]

{ #category : 'configuring' }
CGTGSparkRule >> weaponDamage: anAttribute group: aGroup pve: pveProfile pvp: pvpProfile [
	self requireCatalogDraft.
	weaponDamage := anAttribute.
	group := aGroup.
	pve := pveProfile asArray copy.
	pvp := pvpProfile asArray copy
]
