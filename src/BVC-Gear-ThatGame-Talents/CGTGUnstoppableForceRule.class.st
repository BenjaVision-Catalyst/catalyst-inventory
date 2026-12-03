"
Tracks weapon damage stacks from confirmed defeats with one refreshing expiry.
"
Class {
	#name : 'CGTGUnstoppableForceRule',
	#superclass : 'CGTGWeaponDamageGearRule',
	#instVars : [
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGUnstoppableForceRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| period window |
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ #() ].
	window := (self
			windowAfter: anEvent
			state: (aBuild ruleStateFor: self origin: anItem)
			during: period
			in: aBuild) ifNil: [ ^ #() ].
	^ {(CGGameplayEffect
			kind: #talentBonusActivated
			target: anItem
			value: window value * (self profileFor: anEvent combatMode) first)
			initializeDurationSeconds: (self profileFor: anEvent combatMode) second}
]

{ #category : 'encounter state' }
CGTGUnstoppableForceRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anItem [
	| period window windows |
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ nil ].
	window := (self
			windowAfter: anEvent
			state: previous
			during: period
			in: aBuild) ifNil: [ ^ previous ].
	windows := (self windowsFrom: previous during: period) copy.
	windows at: anEvent combatMode put: window.
	^ period -> windows
]

{ #category : 'encounter state' }
CGTGUnstoppableForceRule >> profileFor: aMode [
	^ aMode == #pvp ifTrue: [ pvp ] ifFalse: [ pve ]
]

{ #category : 'configuring' }
CGTGUnstoppableForceRule >> pve: pveProfile pvp: pvpProfile [
	self requireCatalogDraft.
	pve := pveProfile asArray copy.
	pvp := pvpProfile asArray copy
]

{ #category : 'encounter state' }
CGTGUnstoppableForceRule >> stackCountIn: windows mode: aMode at: time [
	| window |
	window := windows at: aMode ifAbsent: [ ^ 0 ].
	^ time < window key ifTrue: [ window value ] ifFalse: [ 0 ]
]

{ #category : 'encounter state' }
CGTGUnstoppableForceRule >> stacksEarnedBy: anEvent in: aBuild profile: aProfile [
	anEvent kind == #grenadeResolved
		ifTrue: [ ^ ((anEvent factAt: #grenadeDefeats) ifNil: [ 0 ]) * aProfile fourth ].
	^ (anEvent isWearerDefeatIn: aBuild) ifTrue: [ 1 ] ifFalse: [ 0 ]
]

{ #category : 'stat calculation' }
CGTGUnstoppableForceRule >> statContributionsFor: aContext in: aBuild origin: anItem [
	| period mode windows stacks |
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ #() ].
	mode := aContext effectiveCombatMode.
	windows := self
			windowsFrom: (aBuild ruleStateFor: self origin: anItem)
			during: period.
	stacks := self
			stackCountIn: windows
			mode: mode
			at: aBuild confirmedServerTime.
	^ self damageBonus: stacks * (self profileFor: mode) first
]

{ #category : 'encounter state' }
CGTGUnstoppableForceRule >> windowAfter: anEvent state: previous during: aPeriod in: aBuild [
	| added mode profile windows stacks |
	mode := anEvent combatMode.
	profile := self profileFor: mode.
	added := self
			stacksEarnedBy: anEvent
			in: aBuild
			profile: profile.
	added = 0 ifTrue: [ ^ nil ].
	windows := self windowsFrom: previous during: aPeriod.
	stacks := self
			stackCountIn: windows
			mode: mode
			at: anEvent time.
	^ anEvent time + profile second -> (stacks + added min: profile third)
]

{ #category : 'encounter state' }
CGTGUnstoppableForceRule >> windowsFrom: previous during: aPeriod [
	^ (previous notNil and: [ previous key == aPeriod ])
		ifTrue: [ previous value ]
		ifFalse: [ Dictionary new ]
]
