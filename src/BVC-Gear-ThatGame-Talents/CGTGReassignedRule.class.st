"
Requests and grants special ammunition for the wearer’s equipped auxiliary weapon.
"
Class {
	#name : 'CGTGReassignedRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGReassignedRule >> ammoOn: anEvent state: state in: aBuild [
	^ state sidearm == aBuild auxiliaryWeapon
		ifTrue: [ anEvent factAt: #selectedSpecialAmmo ]
]

{ #category : 'gameplay' }
CGTGReassignedRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| state sidearm rounds ammo |
	state := aBuild ruleStateFor: self origin: aVest.
	(self respondsToChoice: anEvent state: state)
		ifTrue: [ ammo := (self
					ammoOn: anEvent
					state: state
					in: aBuild) ifNil: [ ^ #() ].
			rounds := state pendingEvent combatMode == #pvp ifTrue: [ 2 ] ifFalse: [ 1 ].
			^ {CGSpecialAmmoGrant
					to: state sidearm
					ammo: ammo
					rounds: rounds} ].
	sidearm := (self
			sidearmForRequestOn: anEvent
			state: state
			in: aBuild) ifNil: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #chooseSpecialAmmo
			target: sidearm
			value: nil
			confirms: #specialAmmoSelected}
]

{ #category : 'encounter state' }
CGTGReassignedRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: aVest [
	| sidearm delay |
	(self respondsToChoice: anEvent state: previousState)
		ifTrue: [ (self
				ammoOn: anEvent
				state: previousState
				in: aBuild) ifNil: [ ^ nil ].
			delay := previousState pendingEvent combatMode == #pvp
					ifTrue: [ 8 ]
					ifFalse: [ 15 ].
			^ CGTGReassignedState readyAt: anEvent time + delay ].
	sidearm := (self
			sidearmForRequestOn: anEvent
			state: previousState
			in: aBuild) ifNil: [ ^ previousState ].
	^ CGTGReassignedState awaitingChoiceFrom: anEvent for: sidearm
]

{ #category : 'testing' }
CGTGReassignedRule >> respondsToChoice: anEvent state: state [
	^ state notNil
		and: [ state pendingEvent notNil
				and: [ anEvent kind == #specialAmmoSelected
						and: [ anEvent cause notNil
								and: [ anEvent cause event == state pendingEvent
										and: [ anEvent source == state sidearm ] ] ] ] ]
]

{ #category : 'gameplay' }
CGTGReassignedRule >> sidearmForRequestOn: anEvent state: state in: aBuild [
	| sidearm |
	(anEvent isWearerDefeatIn: aBuild) ifFalse: [ ^ nil ].
	sidearm := aBuild auxiliaryWeapon ifNil: [ ^ nil ].
	state
		ifNotNil: [ (state pendingEvent notNil and: [ sidearm == state sidearm ])
				ifTrue: [ ^ nil ].
			(state readyAt notNil and: [ anEvent time < state readyAt ])
				ifTrue: [ ^ nil ] ].
	^ sidearm
]
