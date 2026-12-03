Class {
	#name : 'CGTGCombatMedicRule',
	#superclass : 'CGTGTemporaryGadgetTierRule',
	#instVars : [
		'damageTaken'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'private' }
CGTGCombatMedicRule >> actionFor: anEvent attempt: anAttempt state: state [
	anEvent kind == #reviveStarted
		ifTrue: [ ^ (state includes: anAttempt) ifTrue: [ #none ] ifFalse: [ #start ] ].
	(state includes: anAttempt) ifFalse: [ ^ #none ].
	anEvent kind == #reviveSucceeded ifTrue: [ ^ #succeed ].
	anEvent kind == #reviveInterrupted ifTrue: [ ^ #interrupt ].
	^ #none
]

{ #category : 'validation' }
CGTGCombatMedicRule >> catalogDependencies [
	^ super catalogDependencies , {damageTaken}
]

{ #category : 'initialization' }
CGTGCombatMedicRule >> damageTaken: anAttribute [
	damageTaken := anAttribute
]

{ #category : 'gameplay' }
CGTGCombatMedicRule >> effectsFor: anEvent in: aBuild origin: aBag [
	| attempt state action until effects |
	attempt := (anEvent factAt: #reviveAttempt) ifNil: [ ^ #() ].
	state := (self stateIn: aBuild for: aBag) ifNil: [ ^ #() ].
	action := self
			actionFor: anEvent
			attempt: attempt
			state: state.
	action == #none ifTrue: [ ^ #() ].
	action == #interrupt
		ifTrue: [ ^ attempt participants
				collect: [ :actor | CGTGReviveResistanceEffect revokeFor: actor replacing: attempt ] ].
	action == #succeed
		ifTrue: [ until := anEvent time + (self resistanceEndsAfter: anEvent attempt: attempt) ].
	effects := self
			resistanceEffectsFor: anEvent
			attempt: attempt
			until: until.
	action == #start ifTrue: [ ^ effects ].
	^ effects
		, (self
				tierEffectsFor: anEvent
				to: (anEvent factAt: #wearer)
				tierSeconds: (self tierSecondsFor: anEvent)
				overchargeSeconds: 15)
]

{ #category : 'gameplay' }
CGTGCombatMedicRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aBag [
	| attempt state action until |
	attempt := (anEvent factAt: #reviveAttempt) ifNil: [ ^ previous ].
	state := (self stateIn: aBuild for: aBag) ifNil: [ ^ previous ].
	action := self
			actionFor: anEvent
			attempt: attempt
			state: state.
	action == #none ifTrue: [ ^ previous ].
	action == #start ifTrue: [ ^ state starting: attempt ].
	until := state tierUntil.
	(action == #succeed and: [ (anEvent factAt: #gadgetTier) < 6 ])
		ifTrue: [ until := anEvent time + (self tierSecondsFor: anEvent) ].
	^ state ending: attempt tierUntil: until
]

{ #category : 'private' }
CGTGCombatMedicRule >> resistanceEffectsFor: anEvent attempt: anAttempt until: aTime [
	| factor protection |
	factor := anEvent combatMode == #pvp ifTrue: [ 0.70 ] ifFalse: [ 0.50 ].
	protection := {CGStatContribution
				amplifier: factor
				to: damageTaken
				scope: CGStatScope unrestricted}.
	^ anAttempt participants
		collect: [ :actor | 
			CGTGReviveResistanceEffect
				grant: protection
				to: actor
				for: anAttempt
				until: aTime ]
]

{ #category : 'private' }
CGTGCombatMedicRule >> resistanceEndsAfter: anEvent attempt: anAttempt [
	| hive |
	hive := anAttempt reviveMethod == #hive.
	^ anEvent combatMode == #pvp
		ifTrue: [ hive ifTrue: [ 3 ] ifFalse: [ 5 ] ]
		ifFalse: [ hive ifTrue: [ 5 ] ifFalse: [ 10 ] ]
]

{ #category : 'stats' }
CGTGCombatMedicRule >> statContributionsFor: aContext in: aBuild origin: aBag [
	| state |
	state := (self stateIn: aBuild for: aBag) ifNil: [ ^ #() ].
	^ self tierBonusIn: aBuild until: state tierUntil
]

{ #category : 'private' }
CGTGCombatMedicRule >> stateIn: aBuild for: aBag [
	| state period |
	period := (aBuild equipmentPeriodFor: aBag) ifNil: [ ^ nil ].
	state := aBuild ruleStateFor: self origin: aBag.
	(state isNil or: [ state period ~~ period ])
		ifTrue: [ ^ CGTGCombatMedicState forPeriod: period ].
	^ state
]

{ #category : 'private' }
CGTGCombatMedicRule >> tierSecondsFor: anEvent [
	^ anEvent combatMode == #pvp ifTrue: [ 6 ] ifFalse: [ 5 ]
]
