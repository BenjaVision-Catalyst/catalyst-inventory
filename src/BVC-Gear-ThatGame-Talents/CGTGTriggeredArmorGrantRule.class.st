"
Applies armor grants with a cooldown for each continuous equipment period.
"
Class {
	#name : 'CGTGTriggeredArmorGrantRule',
	#superclass : 'CGTGArmorGrantRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGTriggeredArmorGrantRule >> armorFor: anEvent in: aBuild [
	^ self subclassResponsibility
]

{ #category : 'testing' }
CGTGTriggeredArmorGrantRule >> canTriggerOn: anEvent previous: previous during: aPeriod [
	| readyAt |
	readyAt := self stateFrom: previous during: aPeriod.
	^ readyAt isNil or: [ anEvent time >= readyAt ]
]

{ #category : 'gameplay' }
CGTGTriggeredArmorGrantRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| period armor |
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ #() ].
	(self
		canTriggerOn: anEvent
		previous: (aBuild ruleStateFor: self origin: anItem)
		during: period) ifFalse: [ ^ #() ].
	armor := (self armorFor: anEvent in: aBuild) ifNil: [ ^ #() ].
	^ self
		grantsOn: anEvent
		armor: armor
		profile: (self profileFor: anEvent combatMode)
]

{ #category : 'gameplay' }
CGTGTriggeredArmorGrantRule >> grantsOn: anEvent armor: anArmorSnapshot profile: aProfile [
	^ self subclassResponsibility
]

{ #category : 'encounter state' }
CGTGTriggeredArmorGrantRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anItem [
	| period |
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ nil ].
	((self
		canTriggerOn: anEvent
		previous: previous
		during: period) and: [ (self armorFor: anEvent in: aBuild) notNil ])
		ifFalse: [ ^ previous ].
	^ period -> (anEvent time + (self profileFor: anEvent combatMode) third)
]
