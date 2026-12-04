Class {
	#name : 'CGTGImperviousRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'hazardProtection'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'gameplay' }
CGTGImperviousRule >> effectsFor: anEvent in: aBuild origin: kneepads [
	| previous next before after removed added contribution |
	previous := aBuild ruleStateFor: self origin: kneepads.
	next := self
			nextStateAfter: anEvent
			state: previous
			in: aBuild
			origin: kneepads.
	next == previous ifTrue: [ ^ #() ].
	before := previous
			ifNil: [ #() ]
			ifNotNil: [ :presentValue | presentValue recipients ].
	after := next
			ifNil: [ #() ]
			ifNotNil: [ :presentValue | presentValue recipients ].
	(previous notNil
		and: [ next notNil
				and: [ previous combatMode == next combatMode and: [ previous period == next period ] ] ])
		ifTrue: [ removed := before reject: [ :actor | after identityIncludes: actor ].
			added := after reject: [ :actor | before identityIncludes: actor ] ]
		ifFalse: [ removed := before.
			added := after ].
	contribution := CGStatContribution
			flat: 0.40
			to: hazardProtection
			scope: CGStatScope unrestricted.
	^ (removed
		collect: [ :actor | CGSustainedStatEffect revokeFor: actor replacing: kneepads ])
		, (added
				collect: [ :actor | 
					(CGSustainedStatEffect
						grant: {contribution}
						to: actor
						replacing: kneepads)
						combatMode: next combatMode;
						yourself ])
]

{ #category : 'initialization' }
CGTGImperviousRule >> hazardProtection: anAttribute [
	hazardProtection := anAttribute
]

{ #category : 'gameplay' }
CGTGImperviousRule >> nextStateAfter: anEvent state: previous in: aBuild origin: kneepads [
	| period mode observation maximum recipients |
	period := (aBuild equipmentPeriodFor: kneepads) ifNil: [ ^ nil ].
	mode := aBuild combatModeForEvent: anEvent.
	(anEvent kind ~~ #proximityChanged
		and: [ previous notNil
				and: [ previous period == period and: [ previous combatMode == mode ] ] ])
		ifTrue: [ ^ previous ].
	observation := anEvent kind == #proximityChanged
			ifTrue: [ anEvent ]
			ifFalse: [ aBuild proximityObservation ].
	(observation isNil
		or: [ period startedAt notNil and: [ observation time < period startedAt ] ])
		ifTrue: [ ^ nil ].
	maximum := mode == #pvp ifTrue: [ 30 ] ifFalse: [ 10 ].
	recipients := {observation source}
			, (((observation factAt: #alliedDistances)
					select: [ :entry | entry value <= maximum ]) collect: #key).
	(previous notNil
		and: [ mode == previous combatMode
				and: [ period == previous period and: [ recipients = previous recipients ] ] ])
		ifTrue: [ ^ previous ].
	^ CGTGImperviousState
		period: period
		mode: mode
		recipients: recipients
]

{ #category : 'gameplay' }
CGTGImperviousRule >> receivesEventsWhileUnequipped [
	^ true
]
