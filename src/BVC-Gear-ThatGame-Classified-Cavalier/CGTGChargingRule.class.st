Class {
	#name : 'CGTGChargingRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'damageTaken',
		'hazardProtectionRule',
		'movementDebuffImmunity',
		'chestTalent',
		'backpackTalent'
	],
	#category : 'BVC-Gear-ThatGame-Classified-Cavalier',
	#package : 'BVC-Gear-ThatGame-Classified-Cavalier'
}

{ #category : 'catalog support' }
CGTGChargingRule >> catalogDependencies [
	^ {damageTaken.
		hazardProtectionRule.
		movementDebuffImmunity.
		chestTalent.
		backpackTalent}
]

{ #category : 'initialization' }
CGTGChargingRule >> chestTalent: aChestTalent backpackTalent: aBackpackTalent [
	chestTalent := aChestTalent.
	backpackTalent := aBackpackTalent
]

{ #category : 'initialization' }
CGTGChargingRule >> damageTaken: damage hazardProtectionRule: protection movementDebuffImmunity: immunity [
	damageTaken := damage.
	hazardProtectionRule := protection.
	movementDebuffImmunity := immunity
]

{ #category : 'gameplay' }
CGTGChargingRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| previous state position wearer duration allies protection effects contributions |
	previous := aBuild ruleStateFor: self origin: anActivation.
	state := (self
			nextStateAfter: anEvent
			state: previous
			in: aBuild
			origin: anActivation) ifNil: [ ^ #() ].
	((state isChargedAt: anEvent time)
		and: [ previous isNil
				or: [ previous chargedUntil ~= state chargedUntil
						or: [ previous combatMode ~~ state combatMode ] ] ]) ifFalse: [ ^ #() ].
	position := state position.
	wearer := position source.
	duration := state chargedUntil - anEvent time.
	effects := OrderedCollection
			with: ((CGGameplayEffect
					kind: #cavalierCharged
					target: wearer
					value: state points / 100)
					initializeDurationSeconds: duration;
					combatMode: state combatMode;
					yourself).
	(state combatMode == #pvp and: [ (position factAt: #premadeParty) == false ])
		ifTrue: [ ^ effects ].
	allies := (position factAt: #coverRecipients)
			reject: [ :actor | actor == wearer ].
	allies ifEmpty: [ ^ effects ].
	protection := (aBuild
			calculateStat: hazardProtectionRule
			base: 0
			context: ((CGStatContext sourceItem: nil recipient: wearer)
					combatMode: state combatMode;
					yourself)) value.
	contributions := {self protectionFor: state points.
			self movementImmunity.
			CGStatContribution
				flat: protection
				to: hazardProtectionRule attribute
				scope: CGStatScope unrestricted}.
	allies
		do: [ :actor | 
			effects
				add: ((CGTimedStatEffect
						grant: contributions
						to: actor
						expiresAt: state chargedUntil)
						combatMode: state combatMode;
						yourself) ].
	^ effects
]

{ #category : 'private' }
CGTGChargingRule >> maximumInMode: aMode in: anActivation [
	| upgrade |
	upgrade := anActivation activeTalents identityIncludes: chestTalent.
	^ aMode == #pvp
		ifTrue: [ upgrade ifTrue: [ 72 ] ifFalse: [ 48 ] ]
		ifFalse: [ upgrade ifTrue: [ 70 ] ifFalse: [ 50 ] ]
]

{ #category : 'private' }
CGTGChargingRule >> movementImmunity [
	^ CGStatContribution
		flat: 1
		to: movementDebuffImmunity
		scope: CGStatScope unrestricted
]

{ #category : 'gameplay' }
CGTGChargingRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| mode observation state |
	mode := aBuild combatModeForEvent: anEvent.
	observation := (anEvent kind == #coverChanged
			and: [ (anEvent factAt: #inCombat) notNil ]) ifTrue: [ anEvent ].
	(previous isNil and: [ observation isNil ]) ifTrue: [ ^ nil ].
	(previous notNil
		and: [ previous combatMode == mode
				and: [ previous recordedAt = anEvent time and: [ observation isNil ] ] ])
		ifTrue: [ ^ previous ].
	state := (previous notNil and: [ previous combatMode == mode ])
			ifTrue: [ previous copy ]
			ifFalse: [ (CGTGCavalierCharge mode: mode at: anEvent time)
					position: (previous ifNotNil: [ :presentValue | presentValue position ]);
					yourself ].
	state
		advanceTo: anEvent time
		rate: (self rateInMode: mode in: anActivation)
		maximum: (self maximumInMode: mode in: anActivation)
		duration: (self secondsInMode: mode).
	observation ifNotNil: [ state position: observation ].
	^ state
]

{ #category : 'private' }
CGTGChargingRule >> protectionFor: points [
	^ CGStatContribution
		amplifier: 1 - (points / 100)
		to: damageTaken
		scope: CGIncomingGadgetDamageScope new
]

{ #category : 'private' }
CGTGChargingRule >> rateInMode: aMode in: anActivation [
	| upgrade |
	upgrade := anActivation activeTalents identityIncludes: backpackTalent.
	^ aMode == #pvp
		ifTrue: [ upgrade ifTrue: [ 12 ] ifFalse: [ 8 ] ]
		ifFalse: [ upgrade ifTrue: [ 10 ] ifFalse: [ 5 ] ]
]

{ #category : 'private' }
CGTGChargingRule >> secondsInMode: aMode [
	^ aMode == #pvp ifTrue: [ 18 ] ifFalse: [ 10 ]
]

{ #category : 'gameplay' }
CGTGChargingRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| state mode points |
	state := (aBuild ruleStateFor: self origin: anActivation) ifNil: [ ^ #() ].
	mode := aContext effectiveCombatMode.
	(state combatMode ~~ mode
		or: [ aContext recipient notNil and: [ aContext recipient ~~ state position source ] ])
		ifTrue: [ ^ #() ].
	points := state points min: (self maximumInMode: mode in: anActivation).
	(state isChargedAt: aBuild confirmedServerTime)
		ifTrue: [ ^ {self protectionFor: points.
				self movementImmunity} ].
	^ points > 0 ifTrue: [ {self protectionFor: points} ] ifFalse: [ #() ]
]
