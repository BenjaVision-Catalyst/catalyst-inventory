Class {
	#name : 'CGTGHeadacheRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'marksmanRifle',
		'weaponDamage',
		'standTall',
		'lucky'
	],
	#category : 'BVC-Gear-ThatGame-Classified-Hotshot',
	#package : 'BVC-Gear-ThatGame-Classified-Hotshot'
}

{ #category : 'balance' }
CGTGHeadacheRule >> armorCapIn: aMode origin: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: standTall.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 0.60 ] ifFalse: [ 0.30 ] ]
		ifFalse: [ upgraded ifTrue: [ 1 ] ifFalse: [ 0.50 ] ]
]

{ #category : 'gameplay' }
CGTGHeadacheRule >> armorEffectFor: armor mode: aMode in: anActivation [
	| fraction points |
	fraction := self armorRewardIn: aMode.
	armor current = armor maximum
		ifTrue: [ ^ CGBonusArmorEffect
				on: armor wearer
				armorFraction: fraction
				cappedAt: (self armorCapIn: aMode origin: anActivation) ].
	points := armor maximum - armor current min: fraction * armor maximum.
	^ CGGameplayEffect
		kind: #repairArmor
		target: armor wearer
		value: points
		confirms: #armorRepaired
]

{ #category : 'balance' }
CGTGHeadacheRule >> armorRewardIn: aMode [
	^ aMode == #pvp ifTrue: [ 0.06 ] ifFalse: [ 0.10 ]
]

{ #category : 'catalog' }
CGTGHeadacheRule >> catalogDependencies [
	^ {marksmanRifle.
		weaponDamage.
		standTall.
		lucky}
]

{ #category : 'balance' }
CGTGHeadacheRule >> damageFactorIn: aMode [
	^ aMode == #pvp ifTrue: [ 1.2 ] ifFalse: [ 1.8 ]
]

{ #category : 'gameplay' }
CGTGHeadacheRule >> earnsAllRewardsOn: anEvent headshotNumber: aCount [
	^ aCount = 4 and: [ anEvent defeatedEnemy notNil ]
]

{ #category : 'gameplay' }
CGTGHeadacheRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| mode state number allRewards effects |
	(self isMarksmanRifle: anEvent source in: aBuild) ifFalse: [ ^ #() ].
	mode := aBuild combatModeForEvent: anEvent.
	state := aBuild ruleStateFor: self origin: anActivation.
	(state notNil and: [ state combatMode ~~ mode ]) ifTrue: [ state := nil ].
	(self isConfirmedHeadshot: anEvent)
		ifFalse: [ (state notNil
				and: [ (self isMissedHeadshot: anEvent)
						and: [ state misses >= (self missLimitIn: anActivation) ] ])
				ifTrue: [ ^ {self progressEffect: 0 in: anActivation} ].
			^ #() ].
	number := self headshotNumberAfter: state.
	allRewards := self earnsAllRewardsOn: anEvent headshotNumber: number.
	effects := OrderedCollection
			with: (self progressEffect: number in: anActivation).
	(number = 2 or: [ allRewards ])
		ifTrue: [ (anEvent factAt: #wearerArmor)
				ifNotNil: [ :armor | 
					effects
						add: (self
								armorEffectFor: armor
								mode: mode
								in: anActivation) ] ].
	(number = 3 or: [ allRewards ])
		ifTrue: [ effects add: (CGGameplayEffect refillMagazineOf: anEvent source) ].
	^ effects
]

{ #category : 'gameplay' }
CGTGHeadacheRule >> headshotNumberAfter: aState [
	^ 4 min: (aState ifNil: [ 1 ] ifNotNil: [ aState headshots + 1 ])
]

{ #category : 'testing' }
CGTGHeadacheRule >> isConfirmedHeadshot: anEvent [
	^ anEvent hitEnemy and: [ anEvent wasHeadshot ]
]

{ #category : 'testing' }
CGTGHeadacheRule >> isMarksmanRifle: aWeapon in: aBuild [
	^ aWeapon notNil
		and: [ (aBuild includesEquippedWeapon: aWeapon)
				and: [ aWeapon type == marksmanRifle ] ]
]

{ #category : 'testing' }
CGTGHeadacheRule >> isMissedHeadshot: anEvent [
	^ anEvent missedShot
		or: [ anEvent kind == #weaponHit and: [ (self isConfirmedHeadshot: anEvent) not ] ]
]

{ #category : 'initialization' }
CGTGHeadacheRule >> marksmanRifle: aType standTall: aChestTalent lucky: aBackpackTalent [
	self requireCatalogDraft.
	marksmanRifle := aType.
	standTall := aChestTalent.
	lucky := aBackpackTalent
]

{ #category : 'balance' }
CGTGHeadacheRule >> missLimitIn: anActivation [
	^ (anActivation activeTalents identityIncludes: lucky)
		ifTrue: [ 1 ]
		ifFalse: [ 0 ]
]

{ #category : 'gameplay' }
CGTGHeadacheRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| mode state number misses prepared |
	mode := aBuild combatModeForEvent: anEvent.
	state := (previous notNil and: [ previous combatMode == mode ])
			ifTrue: [ previous ].
	(self isMarksmanRifle: anEvent source in: aBuild) ifFalse: [ ^ state ].
	(self isMissedHeadshot: anEvent)
		ifTrue: [ state ifNil: [ ^ nil ].
			misses := state misses + 1.
			misses > (self missLimitIn: anActivation) ifTrue: [ ^ nil ].
			^ CGTGHeadacheState
				headshots: state headshots
				misses: misses
				prepared: state prepared
				mode: mode ].
	(self isConfirmedHeadshot: anEvent) ifFalse: [ ^ state ].
	number := self headshotNumberAfter: state.
	misses := state ifNil: [ 0 ] ifNotNil: [ :presentValue | presentValue misses ].
	prepared := number = 1
			or: [ self earnsAllRewardsOn: anEvent headshotNumber: number ].
	^ CGTGHeadacheState
		headshots: number
		misses: misses
		prepared: prepared
		mode: mode
]

{ #category : 'gameplay' }
CGTGHeadacheRule >> progressEffect: aCount in: anActivation [
	^ CGGameplayEffect
		kind: #headacheProgress
		target: anActivation itemSet
		value: aCount
]

{ #category : 'calculating' }
CGTGHeadacheRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| weaponContext mode state |
	weaponContext := aContext weaponContext.
	(weaponContext notNil
		and: [ weaponContext headshot == true
				and: [ self isMarksmanRifle: aContext sourceItem in: aBuild ] ])
		ifFalse: [ ^ #() ].
	mode := aContext effectiveCombatMode.
	state := aBuild ruleStateFor: self origin: anActivation.
	(state notNil and: [ state combatMode == mode and: [ state prepared ] ])
		ifFalse: [ ^ #() ].
	^ {CGStatContribution
			amplifier: (self damageFactorIn: mode)
			to: weaponDamage
			scope: CGStatScope unrestricted}
]

{ #category : 'initialization' }
CGTGHeadacheRule >> weaponDamage: aDamage [
	self requireCatalogDraft.
	weaponDamage := aDamage
]
