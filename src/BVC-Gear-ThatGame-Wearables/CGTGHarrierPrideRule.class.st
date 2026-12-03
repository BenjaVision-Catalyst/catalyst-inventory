Class {
	#name : 'CGTGHarrierPrideRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'weaponDamageGroup',
		'damageTaken'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'validation' }
CGTGHarrierPrideRule >> catalogDependencies [
	^ {weaponDamage.
		weaponDamageGroup.
		damageTaken}
]

{ #category : 'private' }
CGTGHarrierPrideRule >> dealtHit: anEvent in: aBuild [
	(anEvent hitEnemy or: [ anEvent kind == #weaponMeleeHit ])
		ifTrue: [ ^ aBuild includesEquippedWeapon: anEvent source ].
	^ anEvent kind == #gadgetHit
		and: [ anEvent target notNil and: [ aBuild includesEquippedGadget: anEvent source ] ]
]

{ #category : 'gameplay' }
CGTGHarrierPrideRule >> effectsFor: anEvent in: aBuild origin: aBag [
	| before after |
	before := (self
			stateIn: aBuild
			from: aBag
			mode: anEvent combatMode) ifNil: [ ^ #() ].
	after := self
			stateAfter: anEvent
			from: before
			in: aBuild.
	before displayCounts = after displayCounts ifTrue: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #harrierStacks
			target: aBag
			value: after displayCounts}
]

{ #category : 'gameplay' }
CGTGHarrierPrideRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aBag [
	| before after |
	before := (self
			stateIn: aBuild
			from: aBag
			mode: anEvent combatMode) ifNil: [ ^ previous ].
	after := self
			stateAfter: anEvent
			from: before
			in: aBuild.
	^ before == after ifTrue: [ previous ] ifFalse: [ after ]
]

{ #category : 'stats' }
CGTGHarrierPrideRule >> statContributionsFor: aContext in: aBuild origin: aBag [
	| state weapon resistance bonuses scope |
	state := (self
			stateIn: aBuild
			from: aBag
			mode: aContext effectiveCombatMode) ifNil: [ ^ #() ].
	weapon := state weaponDamageBonus.
	resistance := state damageResistance.
	bonuses := OrderedCollection new.
	scope := CGStatScope unrestricted.
	weapon > 0
		ifTrue: [ bonuses
				add: (CGStatContribution
						groupBonus: weapon
						to: weaponDamage
						group: weaponDamageGroup
						scope: scope) ].
	resistance > 0
		ifTrue: [ bonuses
				add: (CGStatContribution
						amplifier: 1 - resistance
						to: damageTaken
						scope: scope) ].
	^ bonuses
]

{ #category : 'private' }
CGTGHarrierPrideRule >> stateAfter: anEvent from: state in: aBuild [
	| dealt taken defeats |
	dealt := self dealtHit: anEvent in: aBuild.
	taken := anEvent kind == #wearerDamaged and: [ (anEvent factAt: #damage) > 0 ].
	defeats := anEvent defeatCountIn: aBuild.
	(dealt or: [ taken or: [ defeats > 0 ] ]) ifFalse: [ ^ state ].
	^ state
		countingHitDealt: dealt
		hitTaken: taken
		defeatCount: defeats
]

{ #category : 'private' }
CGTGHarrierPrideRule >> stateIn: aBuild from: aBag mode: mode [
	| previous period |
	period := (aBuild equipmentPeriodFor: aBag) ifNil: [ ^ nil ].
	previous := aBuild ruleStateFor: self origin: aBag.
	^ (previous notNil
		and: [ previous period == period and: [ previous combatMode == mode ] ])
		ifTrue: [ previous ]
		ifFalse: [ CGTGHarrierStacks forPeriod: period combatMode: mode ]
]

{ #category : 'initialization' }
CGTGHarrierPrideRule >> weaponDamage: damage group: group damageTaken: incoming [
	weaponDamage := damage.
	weaponDamageGroup := group.
	damageTaken := incoming
]
