Class {
	#name : 'CGTGRulesOfEngagement',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'weaponDamage',
		'magazineCapacity',
		'bleedDamage',
		'bleedDuration',
		'parabellumRounds',
		'traumaSpecialist'
	],
	#category : 'BVC-Gear-ThatGame-Classified-OngoingDirective',
	#package : 'BVC-Gear-ThatGame-Classified-OngoingDirective'
}

{ #category : 'gameplay' }
CGTGRulesOfEngagement >> activeMarksFrom: previous at: aTime mode: aMode [
	| active |
	active := (previous notNil and: [ previous combatMode == aMode ])
			ifTrue: [ previous copy ]
			ifFalse: [ CGTGOngoingDirectiveMarks mode: aMode ].
	active expireAt: aTime.
	^ active
]

{ #category : 'gameplay' }
CGTGRulesOfEngagement >> ammoEffectsFor: anEvent in: aBuild origin: anActivation mode: aMode [
	| weapon numRounds effects wearerAmmo partyAmmo loadouts |
	weapon := anEvent source.
	numRounds := ((anEvent factAt: #magazineCapacity)
			ifNil: [ aBuild fittedMagazineCapacityFor: weapon rule: magazineCapacity ])
			floor.
	effects := OrderedCollection new.
	wearerAmmo := self
			ammoInMode: aMode
			upgraded: (anActivation activeTalents identityIncludes: parabellumRounds).
	numRounds > 0
		ifTrue: [ effects
				add: (CGSpecialAmmoGrant
						to: weapon
						ammo: wearerAmmo
						rounds: numRounds) ].
	partyAmmo := self ammoInMode: aMode upgraded: false.
	loadouts := (anEvent factAt: #partyWeaponLoadouts) ifNil: [ #() ].
	loadouts
		do: [ :loadout | 
			| rounds |
			rounds := (loadout magazineCapacity / 2) floor.
			(loadout weapon ~~ weapon and: [ rounds > 0 ])
				ifTrue: [ effects
						add: (CGSpecialAmmoGrant
								to: loadout weapon
								ammo: partyAmmo
								rounds: rounds) ] ].
	^ effects
]

{ #category : 'balance' }
CGTGRulesOfEngagement >> ammoFactorInMode: aMode upgraded: upgraded [
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 1.38 ] ifFalse: [ 1.20 ] ]
		ifFalse: [ upgraded ifTrue: [ 1.60 ] ifFalse: [ 1.40 ] ]
]

{ #category : 'gameplay' }
CGTGRulesOfEngagement >> ammoInMode: aMode upgraded: upgraded [
	^ CGHollowPointAmmo
		weaponDamage: weaponDamage
		factor: (self ammoFactorInMode: aMode upgraded: upgraded)
		combatMode: aMode
]

{ #category : 'catalog' }
CGTGRulesOfEngagement >> catalogDependencies [
	^ {weaponDamage.
		magazineCapacity.
		bleedDamage.
		bleedDuration.
		parabellumRounds.
		traumaSpecialist}
]

{ #category : 'gameplay' }
CGTGRulesOfEngagement >> effectsFor: anEvent in: aBuild origin: anActivation [
	| mode active defeat isMarkHit |
	mode := aBuild combatModeForEvent: anEvent.
	active := self
			activeMarksFrom: (aBuild ruleStateFor: self origin: anActivation)
			at: anEvent time
			mode: mode.
	defeat := anEvent defeatedEnemy.
	isMarkHit := self marksHit: anEvent in: aBuild.
	defeat
		ifNotNil: [ ((aBuild includesEquippedWeapon: anEvent source)
				and: [ isMarkHit or: [ active hasMarked: defeat ] ])
				ifTrue: [ ^ self
						ammoEffectsFor: anEvent
						in: aBuild
						origin: anActivation
						mode: mode ].
			^ #() ].
	(isMarkHit and: [ (active hasMarked: anEvent target) not ]) ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #ongoingDirectiveMarked
			target: anEvent target
			value: 10}
]

{ #category : 'testing' }
CGTGRulesOfEngagement >> marksHit: anEvent in: aBuild [
	^ anEvent hitEnemy
		and: [ (anEvent factAt: #targetStatusAffected) == true
				and: [ aBuild includesEquippedWeapon: anEvent source ] ]
]

{ #category : 'gameplay' }
CGTGRulesOfEngagement >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| active defeat |
	active := self
			activeMarksFrom: previous
			at: anEvent time
			mode: (aBuild combatModeForEvent: anEvent).
	defeat := anEvent defeatedEnemy.
	defeat
		ifNotNil: [ active remove: defeat ]
		ifNil: [ (self marksHit: anEvent in: aBuild)
				ifTrue: [ active mark: anEvent target until: anEvent time + 10 ] ].
	^ active isEmpty ifFalse: [ active ]
]

{ #category : 'initialization' }
CGTGRulesOfEngagement >> parabellumRounds: aChestTalent traumaSpecialist: aBackpackTalent [
	self requireCatalogDraft.
	parabellumRounds := aChestTalent.
	traumaSpecialist := aBackpackTalent
]

{ #category : 'calculating' }
CGTGRulesOfEngagement >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| pvp |
	(anActivation activeTalents identityIncludes: traumaSpecialist)
		ifFalse: [ ^ #() ].
	pvp := aContext effectiveCombatMode == #pvp.
	^ {CGStatContribution
			amplifier: (pvp ifTrue: [ 1.50 ] ifFalse: [ 2 ])
			to: bleedDamage
			scope: CGStatScope unrestricted.
		CGStatContribution
			amplifier: (pvp ifTrue: [ 1.20 ] ifFalse: [ 1.50 ])
			to: bleedDuration
			scope: CGStatScope unrestricted}
]

{ #category : 'initialization' }
CGTGRulesOfEngagement >> weaponDamage: damage magazineCapacity: magazineStat bleedDamage: bleeding bleedDuration: duration [
	self requireCatalogDraft.
	weaponDamage := damage.
	magazineCapacity := magazineStat.
	bleedDamage := bleeding.
	bleedDuration := duration
]
