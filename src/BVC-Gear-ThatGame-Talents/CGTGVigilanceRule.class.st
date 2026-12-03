"
Suppresses the equipped item's passive damage bonus after confirmed damage to its wearer.
"
Class {
	#name : 'CGTGVigilanceRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'damage',
		'group',
		'suppressionSeconds'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGVigilanceRule >> catalogDependencies [
	^ {damage.
		group}
]

{ #category : 'configuring' }
CGTGVigilanceRule >> damage: anAttribute group: aGroup suppressionSeconds: seconds [
	self requireCatalogDraft.
	damage := anAttribute.
	group := aGroup.
	suppressionSeconds := seconds
]

{ #category : 'gameplay' }
CGTGVigilanceRule >> effectsFor: anEvent in: aBuild origin: aBackpack [
	(self isDamageToWearer: anEvent) ifFalse: [ ^ #() ].
	^ {(CGGameplayEffect
			kind: #talentBonusSuppressed
			target: aBackpack
			value: 0.25) initializeDurationSeconds: suppressionSeconds}
]

{ #category : 'testing' }
CGTGVigilanceRule >> isDamageToWearer: anEvent [
	^ anEvent kind == #wearerDamaged
		and: [ ((anEvent factAt: #damage) ifNil: [ 0 ]) > 0 ]
]

{ #category : 'encounter state' }
CGTGVigilanceRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: aBackpack [
	| period |
	(self isDamageToWearer: anEvent) ifFalse: [ ^ previousState ].
	period := (aBuild equipmentPeriodFor: aBackpack) ifNil: [ ^ nil ].
	^ period -> (anEvent time + suppressionSeconds)
]

{ #category : 'stat calculation' }
CGTGVigilanceRule >> statContributionsFor: aContext in: aBuild origin: aBackpack [
	| period state |
	period := (aBuild equipmentPeriodFor: aBackpack) ifNil: [ ^ #() ].
	state := aBuild ruleStateFor: self origin: aBackpack.
	(state notNil
		and: [ state key == period and: [ aBuild confirmedServerTime < state value ] ])
		ifTrue: [ ^ #() ].
	^ {CGStatContribution
			groupBonus: 0.25
			to: damage
			group: group
			scope: CGStatScope unrestricted}
]
