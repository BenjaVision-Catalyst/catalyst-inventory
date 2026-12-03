"
Refreshes one timed contribution window per combat mode and equipment period.
"
Class {
	#name : 'CGTGTimedGearBonusRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'attributes',
		'groups',
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'testing' }
CGTGTimedGearBonusRule >> activatesOn: anEvent in: aBuild [
	^ self subclassResponsibility
]

{ #category : 'configuring' }
CGTGTimedGearBonusRule >> attributes: someAttributes groups: someGroups pve: pveProfile pvp: pvpProfile [
	self requireCatalogDraft.
	attributes := someAttributes asArray copy.
	groups := someGroups asArray copy.
	pve := pveProfile asArray copy.
	pvp := pvpProfile asArray copy
]

{ #category : 'publishing' }
CGTGTimedGearBonusRule >> catalogDependencies [
	^ attributes , groups
]

{ #category : 'gameplay' }
CGTGTimedGearBonusRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| profile |
	(self activatesOn: anEvent in: aBuild) ifFalse: [ ^ #() ].
	profile := self profileFor: anEvent combatMode.
	^ {(CGGameplayEffect
			kind: #talentBonusActivated
			target: anItem
			value: profile first) initializeDurationSeconds: profile second}
]

{ #category : 'encounter state' }
CGTGTimedGearBonusRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: anItem [
	| period windows mode |
	(self activatesOn: anEvent in: aBuild) ifFalse: [ ^ previousState ].
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ nil ].
	windows := (self windowsFrom: previousState during: period) copy.
	mode := anEvent combatMode.
	windows at: mode put: anEvent time + (self profileFor: mode) second.
	^ period -> windows
]

{ #category : 'profiles' }
CGTGTimedGearBonusRule >> profileFor: aMode [
	^ aMode == #pvp ifTrue: [ pvp ] ifFalse: [ pve ]
]

{ #category : 'stat calculation' }
CGTGTimedGearBonusRule >> statContributionsFor: aContext in: aBuild origin: anItem [
	| period mode windows expiry fraction |
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ #() ].
	mode := aContext effectiveCombatMode.
	windows := self
			windowsFrom: (aBuild ruleStateFor: self origin: anItem)
			during: period.
	expiry := windows at: mode ifAbsent: [ ^ #() ].
	aBuild confirmedServerTime >= expiry ifTrue: [ ^ #() ].
	fraction := (self profileFor: mode) first.
	^ attributes
		with: groups
		collect: [ :attribute :group | 
			CGStatContribution
				groupBonus: fraction
				to: attribute
				group: group
				scope: CGStatScope unrestricted ]
]

{ #category : 'encounter state' }
CGTGTimedGearBonusRule >> windowsFrom: aState during: aPeriod [
	^ (aState notNil and: [ aState key == aPeriod ])
		ifTrue: [ aState value ]
		ifFalse: [ Dictionary new ]
]
