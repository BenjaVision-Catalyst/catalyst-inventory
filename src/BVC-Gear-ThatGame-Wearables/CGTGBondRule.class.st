Class {
	#name : 'CGTGBondRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'criticalDamage',
		'armorRegen',
		'efficiency'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'validation' }
CGTGBondRule >> catalogDependencies [
	^ {criticalDamage.
		armorRegen} , efficiency catalogDependencies
]

{ #category : 'private' }
CGTGBondRule >> contributionsFor: state [
	| values scope |
	values := self valuesFor: state.
	scope := CGStatScope unrestricted.
	^ {CGStatContribution
			flat: values first
			to: criticalDamage
			scope: scope.
		CGStatContribution
			flat: values third
			to: armorRegen
			scope: scope} , (efficiency contributionsFor: values second)
]

{ #category : 'initialization' }
CGTGBondRule >> criticalDamage: critical armorRegen: regeneration efficiency: aProfile [
	criticalDamage := critical.
	armorRegen := regeneration.
	efficiency := aProfile
]

{ #category : 'gameplay' }
CGTGBondRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| previous next before after removed added bonuses |
	previous := aBuild ruleStateFor: self origin: aVest.
	next := self
			nextStateAfter: anEvent
			state: previous
			in: aBuild
			origin: aVest.
	next == previous ifTrue: [ ^ #() ].
	before := previous
			ifNil: [ #() ]
			ifNotNil: [ :presentValue | presentValue recipients ].
	after := next
			ifNil: [ #() ]
			ifNotNil: [ :presentValue | presentValue recipients ].
	removed := before reject: [ :actor | after identityIncludes: actor ].
	(next notNil
		and: [ previous notNil
				and: [ next mode ~~ previous mode or: [ next period ~~ previous period ] ] ])
		ifTrue: [ removed := before ].
	added := (next notNil and: [ next hasSameProfileAs: previous ])
			ifTrue: [ after reject: [ :actor | before identityIncludes: actor ] ]
			ifFalse: [ after ].
	bonuses := added ifNotEmpty: [ self contributionsFor: next ].
	^ (removed
		collect: [ :actor | CGSustainedStatEffect revokeFor: actor replacing: aVest ])
		, (added
				collect: [ :actor | 
					(CGSustainedStatEffect
						grant: bonuses
						to: actor
						replacing: aVest)
						combatMode: next mode;
						yourself ])
]

{ #category : 'gameplay' }
CGTGBondRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aVest [
	| period mode snapshot candidate |
	period := (aBuild equipmentPeriodFor: aVest) ifNil: [ ^ nil ].
	mode := aBuild combatModeForEvent: anEvent.
	anEvent kind == #proximityChanged
		ifTrue: [ snapshot := anEvent ]
		ifFalse: [ mode == aBuild confirmedCombatMode
				ifTrue: [ ^ (previous notNil and: [ previous period == period ]) ifTrue: [ previous ] ].
			snapshot := aBuild proximityObservation ].
	candidate := (self
			stateFrom: snapshot
			mode: mode
			during: period) ifNil: [ ^ nil ].
	((candidate hasSameProfileAs: previous)
		and: [ candidate hasSameRecipientsAs: previous ]) ifTrue: [ ^ previous ].
	^ candidate
]

{ #category : 'private' }
CGTGBondRule >> profileAt: observation combatMode: aMode [
	| ally gadget radius |
	ally := observation factAt: #nearestAllyMetres.
	gadget := observation factAt: #nearestEligibleGadgetMetres.
	radius := aMode == #pvp ifTrue: [ 6 ] ifFalse: [ 10 ].
	(ally notNil and: [ ally <= radius ]) ifTrue: [ ^ #ally ].
	(gadget notNil and: [ gadget <= radius ]) ifTrue: [ ^ #gadget ].
	^ nil
]

{ #category : 'gameplay' }
CGTGBondRule >> receivesEventsWhileUnequipped [
	^ true
]

{ #category : 'private' }
CGTGBondRule >> stateFrom: observation mode: aMode during: period [
	| profile recipients |
	(observation isNil
		or: [ period startedAt notNil and: [ observation time < period startedAt ] ])
		ifTrue: [ ^ nil ].
	profile := (self profileAt: observation combatMode: aMode) ifNil: [ ^ nil ].
	recipients := {observation source}.
	profile == #ally
		ifTrue: [ recipients := recipients
					, (((observation factAt: #alliedDistances) ifNil: [ #() ]) collect: #key) ].
	^ CGTGBondState
		period: period
		mode: aMode
		profile: profile
		recipients: recipients
]

{ #category : 'private' }
CGTGBondRule >> valuesFor: state [
	state mode == #pvp
		ifTrue: [ ^ state profile == #ally
				ifTrue: [ #(0.25 0.06 0.005) ]
				ifFalse: [ #(0.10 0.08 0.005) ] ].
	^ state profile == #ally
		ifTrue: [ #(0.30 0.15 0.02) ]
		ifFalse: [ #(0.15 0.075 0.01) ]
]
