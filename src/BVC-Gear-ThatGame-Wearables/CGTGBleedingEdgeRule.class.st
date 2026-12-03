Class {
	#name : 'CGTGBleedingEdgeRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'armorRegen'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'initialization' }
CGTGBleedingEdgeRule >> armorRegen: anAttribute [
	armorRegen := anAttribute
]

{ #category : 'gameplay' }
CGTGBleedingEdgeRule >> bleedEffectsFor: anEvent in: aBuild origin: aVest [
	| distance |
	((aBuild equipmentPeriodFor: aVest) notNil
		and: [ anEvent hitEnemy and: [ aBuild includesEquippedWeapon: anEvent source ] ])
		ifFalse: [ ^ #() ].
	distance := (anEvent factAt: #distanceMetres) ifNil: [ ^ #() ].
	distance > (self radiusIn: (aBuild combatModeForEvent: anEvent))
		ifTrue: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #applyStatus
			target: anEvent target
			value: #bleed
			confirms: #statusApplied}
]

{ #category : 'validation' }
CGTGBleedingEdgeRule >> catalogDependencies [
	^ {armorRegen}
]

{ #category : 'gameplay' }
CGTGBleedingEdgeRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| previous next beforeRate afterRate wearer effects |
	effects := self
			bleedEffectsFor: anEvent
			in: aBuild
			origin: aVest.
	previous := aBuild ruleStateFor: self origin: aVest.
	next := self
			nextStateAfter: anEvent
			state: previous
			in: aBuild
			origin: aVest.
	beforeRate := previous
			ifNil: [ 0 ]
			ifNotNil: [ self repairRateFrom: previous value combatMode: aBuild confirmedCombatMode ].
	afterRate := next
			ifNil: [ 0 ]
			ifNotNil: [ self
					repairRateFrom: next value
					combatMode: (aBuild combatModeForEvent: anEvent) ].
	beforeRate = afterRate ifTrue: [ ^ effects ].
	wearer := next ifNil: [ previous value target ] ifNotNil: [ next value target ].
	^ effects
		, {CGGameplayEffect
					kind: #bleedingEdgeArmorRepairRate
					target: wearer
					value: afterRate}
]

{ #category : 'gameplay' }
CGTGBleedingEdgeRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aVest [
	| period |
	period := (aBuild equipmentPeriodFor: aVest) ifNil: [ ^ nil ].
	anEvent kind == #statusExposureChanged ifTrue: [ ^ period -> anEvent ].
	^ (previous notNil and: [ previous key == period ]) ifTrue: [ previous ]
]

{ #category : 'private' }
CGTGBleedingEdgeRule >> radiusIn: aMode [
	^ aMode == #pvp ifTrue: [ 12 ] ifFalse: [ 15 ]
]

{ #category : 'gameplay' }
CGTGBleedingEdgeRule >> receivesEventsWhileUnequipped [
	^ true
]

{ #category : 'private' }
CGTGBleedingEdgeRule >> repairRateFrom: anObservation combatMode: aMode [
	| count steps |
	count := anObservation
			enemiesAffectedByAny: #(bleed)
			within: (self radiusIn: aMode).
	count = 0 ifTrue: [ ^ 0 ].
	steps := aMode == #pvp
			ifTrue: [ #(0.02 0.04 0.08 0.16 0.32) ]
			ifFalse: [ #(0.03 0.06 0.12 0.24 0.48) ].
	^ steps at: (count min: steps size)
]

{ #category : 'stats' }
CGTGBleedingEdgeRule >> statContributionsFor: aContext in: aBuild origin: aVest [
	| state rate recipient |
	state := (aBuild ruleStateFor: self origin: aVest) ifNil: [ ^ #() ].
	state key == (aBuild equipmentPeriodFor: aVest) ifFalse: [ ^ #() ].
	recipient := aContext recipient.
	(recipient notNil and: [ recipient ~~ state value target ]) ifTrue: [ ^ #() ].
	rate := self
			repairRateFrom: state value
			combatMode: aContext effectiveCombatMode.
	rate = 0 ifTrue: [ ^ #() ].
	^ {CGStatContribution
			flat: rate
			to: armorRegen
			scope: CGStatScope unrestricted}
]
