Class {
	#name : 'CGTGDeadMansHandRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'weaponDamage',
		'eligibleWeaponTypes',
		'chestTalent',
		'backpackTalent'
	],
	#category : 'BVC-Gear-ThatGame-Classified-AcesAndEights',
	#package : 'BVC-Gear-ThatGame-Classified-AcesAndEights'
}

{ #category : 'private' }
CGTGDeadMansHandRule >> amplifierInMode: aMode in: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: chestTalent.
	aMode == #pvp ifTrue: [ ^ upgraded ifTrue: [ 1.50 ] ifFalse: [ 1.30 ] ].
	^ upgraded ifTrue: [ 2 ] ifFalse: [ 1.75 ]
]

{ #category : 'private' }
CGTGDeadMansHandRule >> cardsFlippedOn: anEvent in: aBuild [
	(anEvent hitEnemy
		and: [ (aBuild includesEquippedWeapon: anEvent source)
				and: [ eligibleWeaponTypes identityIncludes: anEvent source type ] ])
		ifFalse: [ ^ 0 ].
	^ anEvent wasHeadshot ifTrue: [ 2 ] ifFalse: [ 1 ]
]

{ #category : 'catalog support' }
CGTGDeadMansHandRule >> catalogDependencies [
	^ {weaponDamage.
		chestTalent.
		backpackTalent} , eligibleWeaponTypes
]

{ #category : 'private' }
CGTGDeadMansHandRule >> confirmsReveal: anEvent pending: pending [
	^ pending notNil
		and: [ anEvent kind == #deadMansHandRevealed
				and: [ anEvent cause notNil
						and: [ anEvent cause event == pending and: [ anEvent cause rule == self ] ] ] ]
]

{ #category : 'gameplay' }
CGTGDeadMansHandRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| mode state flipped |
	mode := aBuild combatModeForEvent: anEvent.
	state := aBuild ruleStateFor: self origin: anActivation.
	(state notNil and: [ state combatMode == mode ]) ifFalse: [ state := nil ].
	(state notNil
		and: [ self confirmsReveal: anEvent pending: state pendingReveal ])
		ifTrue: [ ^ {CGGameplayEffect
					kind: #deadMansHandReady
					target: anActivation itemSet
					value: (self shotsFor: anEvent in: anActivation)} ].
	(state notNil
		and: [ state amplifiedShots > 0 and: [ self spendsShotOn: anEvent in: aBuild ] ])
		ifTrue: [ ^ {CGGameplayEffect
					modifyShotDamageOf: anEvent source
					with: (CGStatContribution
							amplifier: (self amplifierInMode: mode in: anActivation)
							to: weaponDamage
							scope: CGStatScope unrestricted)} ].
	(state notNil and: [ state pendingReveal notNil ]) ifTrue: [ ^ #() ].
	flipped := self cardsFlippedOn: anEvent in: aBuild.
	flipped
		+ (state ifNil: [ 0 ] ifNotNil: [ :presentValue | presentValue cardCount ])
		< 5 ifTrue: [ ^ #() ].
	^ {(CGTGRevealCardHandEffect
			kind: #revealDeadMansHand
			target: anActivation itemSet
			value: nil
			confirms: #deadMansHandRevealed)
			combatMode: mode;
			yourself}
]

{ #category : 'initialization' }
CGTGDeadMansHandRule >> eligibleWeapons: weaponTypes chestTalent: aChestTalent backpackTalent: aBackpackTalent [
	eligibleWeaponTypes := weaponTypes asArray copy.
	chestTalent := aChestTalent.
	backpackTalent := aBackpackTalent
]

{ #category : 'gameplay' }
CGTGDeadMansHandRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| mode state cards pending shots flipped |
	mode := aBuild combatModeForEvent: anEvent.
	state := (previous notNil and: [ previous combatMode == mode ])
			ifTrue: [ previous ].
	cards := state
			ifNil: [ 0 ]
			ifNotNil: [ :presentValue | presentValue cardCount ].
	pending := state ifNotNil: [ :presentValue | presentValue pendingReveal ].
	shots := state
			ifNil: [ 0 ]
			ifNotNil: [ :presentValue | presentValue amplifiedShots ].
	(self confirmsReveal: anEvent pending: pending)
		ifTrue: [ ^ CGTGDeadMansHandState
				cards: 0
				pending: nil
				shots: (self shotsFor: anEvent in: anActivation)
				mode: mode ].
	(shots > 0 and: [ self spendsShotOn: anEvent in: aBuild ])
		ifTrue: [ ^ CGTGDeadMansHandState
				cards: cards
				pending: pending
				shots: shots - 1
				mode: mode ].
	pending ifNotNil: [ ^ state ].
	flipped := self cardsFlippedOn: anEvent in: aBuild.
	flipped = 0 ifTrue: [ ^ state ].
	cards := cards + flipped.
	cards >= 5
		ifTrue: [ ^ CGTGDeadMansHandState
				cards: 5
				pending: anEvent
				shots: shots
				mode: mode ].
	^ CGTGDeadMansHandState
		cards: cards
		pending: nil
		shots: shots
		mode: mode
]

{ #category : 'private' }
CGTGDeadMansHandRule >> shotsFor: anEvent in: anActivation [
	| rank shots |
	rank := anEvent factAt: #revealedCardHand.
	shots := #(#fourOfAKind #fullHouse #acesAndEights #other) indexOf: rank.
	shots = 0 ifTrue: [ self error: 'Expected a confirmed hand rank' ].
	^ 5 - shots
		+ ((anActivation activeTalents identityIncludes: backpackTalent)
				ifTrue: [ 1 ]
				ifFalse: [ 0 ])
]

{ #category : 'private' }
CGTGDeadMansHandRule >> spendsShotOn: anEvent in: aBuild [
	^ anEvent kind == #weaponShot
		and: [ aBuild includesEquippedWeapon: anEvent source ]
]

{ #category : 'initialization' }
CGTGDeadMansHandRule >> weaponDamage: anAttribute [
	weaponDamage := anAttribute
]
