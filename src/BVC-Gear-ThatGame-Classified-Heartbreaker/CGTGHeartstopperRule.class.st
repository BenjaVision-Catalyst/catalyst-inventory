Class {
	#name : 'CGTGHeartstopperRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'weaponDamage',
		'maxBpm',
		'cold'
	],
	#category : 'BVC-Gear-ThatGame-Classified-Heartbreaker',
	#package : 'BVC-Gear-ThatGame-Classified-Heartbreaker'
}

{ #category : 'gameplay' }
CGTGHeartstopperRule >> armorEffectsFrom: previous to: updated at: aTime [
	| oldArmor newArmor before gained points |
	oldArmor := previous ifNotNil: [ previous armor ].
	newArmor := updated ifNotNil: [ updated armor ].
	newArmor
		ifNil: [ ^ oldArmor
				ifNil: [ #() ]
				ifNotNil: [ {CGStackedBonusArmorEffect removeFrom: oldArmor wearer} ] ].
	before := (previous notNil and: [ previous combatMode == updated combatMode ])
			ifTrue: [ previous stacksAt: aTime ]
			ifFalse: [ 0 ].
	gained := (updated expiresAt = (aTime + 5) and: [ updated stacks > before ])
			ifTrue: [ 1 ]
			ifFalse: [ 0 ].
	(oldArmor notNil
		and: [ previous armorCapacity = updated armorCapacity
				and: [ previous expiresAt = updated expiresAt and: [ gained = 0 ] ] ])
		ifTrue: [ ^ #() ].
	points := gained * updated armorRate * newArmor maximum.
	^ {CGStackedBonusArmorEffect
			on: newArmor wearer
			capacity: updated armorCapacity
			adding: points
			stacks: updated stacks
			forSeconds: updated expiresAt - aTime}
]

{ #category : 'balance' }
CGTGHeartstopperRule >> armorRateIn: aMode origin: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: cold.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 0.014 ] ifFalse: [ 0.006 ] ]
		ifFalse: [ upgraded ifTrue: [ 0.02 ] ifFalse: [ 0.01 ] ]
]

{ #category : 'catalog' }
CGTGHeartstopperRule >> catalogDependencies [
	^ {weaponDamage.
		maxBpm.
		cold}
]

{ #category : 'gameplay' }
CGTGHeartstopperRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| effects previous updated |
	effects := OrderedCollection new.
	(anActivation pieceCount >= 4
		and: [ (self isQualifyingHit: anEvent in: aBuild) and: [ anEvent wasHeadshot ] ])
		ifTrue: [ effects
				add: (CGGameplayEffect
						applyStatus: #pulse
						to: anEvent target
						forSeconds: 5) ].
	previous := aBuild ruleStateFor: self origin: anActivation.
	updated := self
			nextStateAfter: anEvent
			state: previous
			in: aBuild
			origin: anActivation.
	effects
		addAll: (self
				armorEffectsFrom: previous
				to: updated
				at: anEvent time).
	^ effects
]

{ #category : 'testing' }
CGTGHeartstopperRule >> isQualifyingHit: anEvent in: aBuild [
	^ anEvent hitEnemy and: [ aBuild includesEquippedWeapon: anEvent source ]
]

{ #category : 'initialization' }
CGTGHeartstopperRule >> maxBpm: aChestTalent cold: aBackpackTalent [
	self requireCatalogDraft.
	maxBpm := aChestTalent.
	cold := aBackpackTalent
]

{ #category : 'gameplay' }
CGTGHeartstopperRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| mode state cap gain |
	anActivation pieceCount < 4 ifTrue: [ ^ nil ].
	mode := aBuild combatModeForEvent: anEvent.
	gain := (self isQualifyingHit: anEvent in: aBuild)
			and: [ (anEvent factAt: #targetPulsed) == true ].
	state := (previous notNil and: [ previous combatMode == mode ])
			ifTrue: [ previous copy ]
			ifFalse: [ gain ifFalse: [ ^ nil ].
				CGTGHeartstopperState mode: mode ].
	cap := self stackLimitIn: anActivation.
	state advanceTo: anEvent time cappedAt: cap.
	gain
		ifTrue: [ state
				recordHitAt: anEvent time
				cappedAt: cap
				armor: (anEvent factAt: #wearerArmor) ].
	state stacks = 0 ifTrue: [ ^ nil ].
	state armorRate: (self armorRateIn: mode origin: anActivation).
	^ state
]

{ #category : 'testing' }
CGTGHeartstopperRule >> receivesEventsWhileUnequipped [
	^ true
]

{ #category : 'balance' }
CGTGHeartstopperRule >> stackLimitIn: anActivation [
	^ (anActivation activeTalents identityIncludes: maxBpm)
		ifTrue: [ 100 ]
		ifFalse: [ 50 ]
]

{ #category : 'calculating' }
CGTGHeartstopperRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| state count mode cap |
	anActivation pieceCount < 4 ifTrue: [ ^ #() ].
	(aContext weaponContext notNil and: [ aContext targetHasStatus: #pulse ])
		ifFalse: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: anActivation) ifNil: [ ^ #() ].
	mode := aContext effectiveCombatMode.
	state combatMode == mode ifFalse: [ ^ #() ].
	cap := self stackLimitIn: anActivation.
	count := cap min: (state stacksAt: aBuild confirmedServerTime).
	count = 0 ifTrue: [ ^ #() ].
	^ {CGStatContribution
			amplifier: 1 + (count * (mode == #pvp ifTrue: [ 0.006 ] ifFalse: [ 0.011 ]))
			to: weaponDamage
			scope: CGStatScope unrestricted}
]

{ #category : 'initialization' }
CGTGHeartstopperRule >> weaponDamage: anAttribute [
	self requireCatalogDraft.
	weaponDamage := anAttribute
]
