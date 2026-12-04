Class {
	#name : 'CGTGSpontaneousCombustionRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'burnDamage',
		'flashpoint',
		'whiteHot'
	],
	#category : 'BVC-Gear-ThatGame-Classified-EmberEngine',
	#package : 'BVC-Gear-ThatGame-Classified-EmberEngine'
}

{ #category : 'initialization' }
CGTGSpontaneousCombustionRule >> burnDamage: anAttribute [
	burnDamage := anAttribute
]

{ #category : 'private' }
CGTGSpontaneousCombustionRule >> burnDebuffOn: anEvent mode: aMode origin: anActivation [
	| duration multiplier expires contribution |
	duration := (anEvent factAt: #statusDuration)
			ifNil: [ anEvent cause ifNotNil: [ :presentValue | presentValue durationSeconds ] ].
	duration ifNil: [ ^ nil ].
	(anActivation activeTalents identityIncludes: whiteHot)
		ifTrue: [ duration := duration * (aMode == #pvp ifTrue: [ 1.10 ] ifFalse: [ 1.50 ]) ].
	multiplier := aMode == #pvp ifTrue: [ 1.10 ] ifFalse: [ 1.25 ].
	expires := anEvent time + duration.
	contribution := CGStatContribution
			amplifier: multiplier
			to: burnDamage
			scope: CGStatScope unrestricted.
	^ (CGReplacingTimedStatEffect
		grant: {contribution}
		to: anEvent target
		expiresAt: expires
		replacing: anActivation itemSet)
		combatMode: aMode;
		yourself
]

{ #category : 'catalog support' }
CGTGSpontaneousCombustionRule >> catalogDependencies [
	^ {burnDamage.
		flashpoint.
		whiteHot}
]

{ #category : 'private' }
CGTGSpontaneousCombustionRule >> chanceInMode: aMode in: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: flashpoint.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 0.10 ] ifFalse: [ 0.06 ] ]
		ifFalse: [ upgraded ifTrue: [ 0.60 ] ifFalse: [ 0.40 ] ]
]

{ #category : 'initialization' }
CGTGSpontaneousCombustionRule >> chestTalent: chest backpackTalent: backpack [
	flashpoint := chest.
	whiteHot := backpack
]

{ #category : 'gameplay' }
CGTGSpontaneousCombustionRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| status mode observation effects |
	anEvent kind == #statusApplied ifFalse: [ ^ #() ].
	(anEvent factAt: #targetIsEnemy) == true ifFalse: [ ^ #() ].
	(anEvent cause notNil and: [ anEvent cause rule == self ]) ifTrue: [ ^ #() ].
	status := anEvent factAt: #status.
	mode := aBuild combatModeForEvent: anEvent.
	(mode == #pvp and: [ #(pulse pulsed) includes: status ]) ifTrue: [ ^ #() ].
	observation := anEvent factAt: #procObservation.
	(self
		isWearerApplication: anEvent
		observation: observation
		in: aBuild) ifFalse: [ ^ #() ].
	effects := OrderedCollection new.
	(observation notNil
		and: [ observation sample notNil
				and: [ observation sample < (self chanceInMode: mode in: anActivation) ] ])
		ifTrue: [ effects
				add: (self
						secondaryBurnOn: anEvent target
						observation: observation
						mode: mode) ].
	status == #burn
		ifTrue: [ (self
				burnDebuffOn: anEvent
				mode: mode
				origin: anActivation) ifNotNil: [ :debuff | effects add: debuff ] ].
	^ effects
]

{ #category : 'private' }
CGTGSpontaneousCombustionRule >> isWearerApplication: anEvent observation: anObservation in: aBuild [
	| wearer source |
	source := anEvent source.
	wearer := anEvent factAt: #wearer.
	^ (anObservation notNil
		and: [ wearer isNil or: [ anObservation creditedActor == wearer ] ])
		or: [ (wearer notNil and: [ source == wearer ])
				or: [ (aBuild includesEquippedWeapon: source)
						or: [ (aBuild includesEquippedGadget: source) or: [ anEvent cause notNil ] ] ] ]
]

{ #category : 'private' }
CGTGSpontaneousCombustionRule >> secondaryBurnOn: aTarget observation: anObservation mode: aMode [
	| effect |
	effect := CGGameplayEffect
			kind: #applyStatus
			target: aTarget
			value: #burn
			confirms: #statusApplied.
	anObservation secondaryStatusDuration
		ifNotNil: [ :duration | effect initializeDurationSeconds: duration ].
	effect combatMode: aMode.
	^ effect
]
