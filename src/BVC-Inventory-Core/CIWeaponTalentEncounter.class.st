Class {
	#name : 'CIWeaponTalentEncounter',
	#superclass : 'Object',
	#instVars : [
		'weaponIdentifier',
		'talent',
		'mechanic',
		'parameters',
		'criticalStacks',
		'skillDamageUntil',
		'weaponDamageUntil',
		'lastTime',
		'statusTriggerKills',
		'unwaveringSwapState',
		'criticalHitDamageUntil',
		'frenzyBonus',
		'stabilizeShots',
		'stabilizeResetAt',
		'strainedFiringStartedAt',
		'precisionStrikeStacks',
		'streamlineBlocked',
		'riflemanStacks',
		'boomerangArmed',
		'determinedArmed',
		'weaponHandlingUntil',
		'overflowingEmptyReloads',
		'headshotDamageUntil',
		'firstBloodShotsRemaining',
		'outsiderUntil',
		'weaponDamageStackExpiries',
		'pummelKills',
		'brazenPellets',
		'finisherKillAt',
		'finisherUntil',
		'breadbasketExpiries',
		'vindictiveUntil',
		'vindictiveAllies',
		'steadyHandedStacks',
		'gadgetRepairUntil',
		'hiddenRockReadyAt',
		'refreshingByAlly',
		'perpetuationPending',
		'perpetuationReadyAt',
		'sledgehammerMarksByTarget'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIWeaponTalentEncounter class >> weapon: itemId talent: aTalent [
	^ self new initializeWeapon: itemId talent: aTalent
]

{ #category : 'private' }
CIWeaponTalentEncounter >> addTimedWeaponDamageStackAt: seconds [
	weaponDamageStackExpiries := (weaponDamageStackExpiries ifNil: [ #() ])
			select: [ :expiry | seconds < expiry ].
	weaponDamageStackExpiries size < (parameters at: #maxStacks)
		ifTrue: [ weaponDamageStackExpiries := weaponDamageStackExpiries
					copyWith: seconds + (parameters at: #durationSeconds) ]
]

{ #category : 'private' }
CIWeaponTalentEncounter >> advanceTo: seconds [
	(seconds isNumber
		and: [ seconds >= 0 and: [ lastTime isNil or: [ seconds >= lastTime ] ] ])
		ifFalse: [ self error: 'Weapon talent time must advance monotonically' ].
	lastTime := seconds.
	(stabilizeResetAt notNil and: [ seconds >= stabilizeResetAt ])
		ifTrue: [ stabilizeShots := 0.
			stabilizeResetAt := nil ]
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> armorRepairOnKillFrom: itemId headshot: headshot [
	| fraction |
	(mechanic = #preservation and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ nil ].
	fraction := (parameters at: #armorRepairOnKill)
			+ (headshot
					ifTrue: [ parameters at: #extraArmorRepairOnHeadshotKill ]
					ifFalse: [ 0 ]).
	^ CIArmorRepairEffect
		fraction: fraction
		durationSeconds: (parameters at: #repairSeconds)
		talent: talent id
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> blossomHarvestMultiplierOnHitFrom: itemId combinedArmorAndHealthRemaining: remaining maximum: maximum at: seconds [
	| steps |
	self advanceTo: seconds.
	(mechanic = #blossomHarvest and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ 1 ].
	(maximum isNumber
		and: [ maximum > 0
				and: [ remaining isNumber and: [ remaining between: 0 and: maximum ] ] ])
		ifFalse: [ ^ nil ].
	steps := remaining * 100
			// (maximum * (parameters at: #remainingPoolStepPercent)).
	^ 1 + (steps * (parameters at: #amplificationPerStep))
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> burnResistanceReductionOnEnemyDamageFrom: itemId [
	(mechanic = #primerRounds and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ nil ].
	^ CICombatStatReduction
		stat: #burnResistance
		fraction: (parameters at: #burnResistanceReduction)
		durationSeconds: (parameters at: #durationSeconds)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> consumeBoomerangShotDamageFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #boomerang
		and: [ itemId = weaponIdentifier and: [ boomerangArmed = true ] ])
		ifFalse: [ ^ 0 ].
	boomerangArmed := false.
	^ parameters at: #nextShotDamageBonus
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> consumeBrazenShotMultiplierFrom: itemId mode: mode at: seconds [
	| rate pellets |
	self advanceTo: seconds.
	(mechanic = #brazen
		and: [ itemId = weaponIdentifier and: [ brazenPellets notNil ] ])
		ifFalse: [ ^ 1 ].
	rate := parameters
			at: (mode = #pve
					ifTrue: [ #pveAmplificationPerPellet ]
					ifFalse: [ mode = #pvp ifFalse: [ self error: 'Invalid combat mode' ].
						#pvpAmplificationPerPellet ]).
	^ 1
		+ (rate
				* (brazenPellets
						ifNotNil: [ :pellets | 
							brazenPellets := nil.
							pellets ]))
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> consumeBreadbasketHeadshotDamageFrom: itemId at: seconds [
	| stacks |
	self advanceTo: seconds.
	(mechanic = #breadbasket and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ 0 ].
	stacks := (breadbasketExpiries ifNil: [ #() ])
			count: [ :expiry | seconds < expiry ].
	breadbasketExpiries := #().
	^ stacks * (parameters at: #headshotDamagePerStack)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> consumeDeterminedHitFrom: itemId landed: landed at: seconds [
	| result |
	self advanceTo: seconds.
	(mechanic = #determined
		and: [ itemId = weaponIdentifier and: [ landed and: [ determinedArmed = true ] ] ])
		ifFalse: [ ^ nil ].
	determinedArmed := false.
	result := {#headshot -> true} asDictionary.
	(parameters at: #guaranteesCritical ifAbsent: [ false ])
		ifTrue: [ result at: #critical put: true ].
	^ result
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> consumeFirstBloodShotFrom: itemId scoped: scoped magnification: magnification at: seconds [
	self advanceTo: seconds.
	(mechanic = #firstBlood
		and: [ itemId = weaponIdentifier and: [ (firstBloodShotsRemaining ifNil: [ 0 ]) > 0 ] ])
		ifFalse: [ ^ false ].
	firstBloodShotsRemaining := firstBloodShotsRemaining - 1.
	^ scoped
		and: [ magnification isNumber
				and: [ magnification >= (parameters at: #minimumScopeMagnification) ] ]
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> consumeStatusOnEnemyHitFrom: itemId at: seconds [
	self advanceTo: seconds.
	((parameters includesKey: #killThreshold)
		and: [ itemId = weaponIdentifier
				and: [ statusTriggerKills = (parameters at: #killThreshold) ] ])
		ifFalse: [ ^ nil ].
	statusTriggerKills := 0.
	^ parameters at: #status
]

{ #category : 'accessing' }
CIWeaponTalentEncounter >> damageBonusesAt: seconds [
	| weaponBonus skillBonus scale |
	self advanceTo: seconds.
	mechanic = #strained
		ifTrue: [ | stacks |
			stacks := strainedFiringStartedAt
					ifNil: [ 0 ]
					ifNotNil: [ :started | 
						(seconds - started) // (parameters at: #secondsPerStack)
							min: (parameters at: #maxStacks) ].
			^ {#weaponDamage -> 0.
				#skillDamage -> 0.
				#criticalHitDamage -> (stacks * (parameters at: #criticalHitDamagePerStack))}
				asDictionary ].
	mechanic = #frenzy
		ifTrue: [ weaponBonus := (weaponDamageUntil notNil and: [ seconds < weaponDamageUntil ])
					ifTrue: [ frenzyBonus ]
					ifFalse: [ 0 ].
			^ {#weaponDamage -> weaponBonus.
				#skillDamage -> 0.
				#rateOfFire -> weaponBonus} asDictionary ].
	mechanic = #killer
		ifTrue: [ ^ {#weaponDamage -> 0.
				#skillDamage -> 0.
				#criticalHitDamage
					-> ((criticalHitDamageUntil notNil and: [ seconds < criticalHitDamageUntil ])
							ifTrue: [ parameters at: #criticalHitDamage ]
							ifFalse: [ 0 ])} asDictionary ].
	weaponBonus := 0.
	(#(overwhelm pumpedUp) includes: mechanic)
		ifTrue: [ weaponBonus := ((weaponDamageStackExpiries ifNil: [ #() ])
					count: [ :expiry | seconds < expiry ])
					* (parameters at: #weaponDamagePerStack) ].
	(mechanic = #rifleman
		and: [ weaponDamageUntil notNil and: [ seconds < weaponDamageUntil ] ])
		ifTrue: [ weaponBonus := riflemanStacks * (parameters at: #weaponDamagePerStack) ].
	((#(softSpot pummel closeAndPersonal swift) includes: mechanic)
		and: [ weaponDamageUntil notNil and: [ seconds < weaponDamageUntil ] ])
		ifTrue: [ weaponBonus := parameters at: #weaponDamageBonus ].
	skillBonus := 0.
	mechanic = #inSync
		ifTrue: [ (weaponDamageUntil notNil and: [ seconds < weaponDamageUntil ])
				ifTrue: [ weaponBonus := parameters at: #weaponDamageOnSkillUseOrHit ].
			(skillDamageUntil notNil and: [ seconds < skillDamageUntil ])
				ifTrue: [ skillBonus := parameters at: #skillDamageOnWeaponHit ] ].
	(mechanic = #spike
		and: [ skillDamageUntil notNil and: [ seconds < skillDamageUntil ] ])
		ifTrue: [ skillBonus := parameters at: #gadgetDamage ].
	scale := (weaponBonus > 0 and: [ skillBonus > 0 ])
			ifTrue: [ parameters at: #dualBuffMultiplier ]
			ifFalse: [ 1 ].
	^ {#weaponDamage -> (weaponBonus * scale).
		#skillDamage -> (skillBonus * scale)} asDictionary
]

{ #category : 'accessing' }
CIWeaponTalentEncounter >> evidence [
	^ (parameters at: #evidence) copy
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> finisherBonusesAt: seconds [
	self advanceTo: seconds.
	(mechanic = #finisher
		and: [ finisherUntil notNil and: [ seconds < finisherUntil ] ])
		ifFalse: [ ^ {#criticalHitChance -> 0.
				#criticalHitDamage -> 0} asDictionary ].
	^ {#criticalHitChance -> (parameters at: #criticalHitChance).
		#criticalHitDamage -> (parameters at: #criticalHitDamage)} asDictionary
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> gadgetRepairBonusAt: seconds [
	self advanceTo: seconds.
	(mechanic = #reformation
		and: [ gadgetRepairUntil notNil and: [ seconds < gadgetRepairUntil ] ])
		ifFalse: [ ^ 0 ].
	^ parameters at: #gadgetRepairBonus
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> headshotDamageBonusAt: seconds [
	self advanceTo: seconds.
	(mechanic = #naked
		and: [ headshotDamageUntil notNil and: [ seconds < headshotDamageUntil ] ])
		ifFalse: [ ^ 0 ].
	^ parameters at: #headshotDamageBonus
]

{ #category : 'initialization' }
CIWeaponTalentEncounter >> initializeWeapon: itemId talent: aTalent [
	| rule |
	weaponIdentifier := itemId copy.
	talent := aTalent.
	parameters := aTalent parameters.
	mechanic := parameters
			at: #weaponMechanic
			ifAbsent: [ rule := #(#(optimist 'optimist' 'perfectOptimist' 'Weapon Talents!B5:D5') #(ranger 'ranger' 'perfectRanger' 'Weapon Talents!B13:D13') #(preservation 'preservation' 'perfectPreservation' 'Weapon Talents!B4:D4') #(fastHands 'fastHands' 'perfectFastHands' 'Weapon Talents!B8:D8') #(inSync 'inSync' 'perfectInSync' 'Weapon Talents!B22:D22') #(optimist 'perfectOptimist.dicerosSpecial' 'perfectOptimist.dicerosSpecial' 'Weapons Named + Exotics!E99') #(preservation 'perfectPreservation.p320XCompact' 'perfectPreservation.p320XCompact' 'Weapons Named + Exotics!E95') #(unwavering 'unwavering' 'unwavering' 'Weapon Talents!B54:D54') #(unwavering 'perfectUnwavering.swapChain' 'perfectUnwavering.swapChain' 'Weapons Named + Exotics!E42') #(unwavering 'perfectUnwavering.sharpshooter93r' 'perfectUnwavering.sharpshooter93r' 'Weapons Named + Exotics!E90') #(sadist 'perfectSadist.survivalistD50' 'perfectSadist.survivalistD50' 'Weapons Named + Exotics!E91') #(spike 'perfectSpike.maxim9' 'perfectSpike.maxim9' 'Weapons Named + Exotics!E94') #(primerRounds 'primerRounds.firestarter' 'primerRounds.firestarter' 'Weapons Named + Exotics!E60'))
						detect: [ :spec | aTalent id = spec second or: [ aTalent id = spec third ] ]
						ifNone: [ self error: 'Unsupported weapon talent' ].
				parameters at: #evidence put: rule fourth.
				rule first ].
	criticalStacks := 0.
	statusTriggerKills := 0.
	mechanic = #unwavering
		ifTrue: [ self useUnwaveringSwapState: CIUnwaveringSwapState new ].
	mechanic = #sledgehammer
		ifTrue: [ sledgehammerMarksByTarget := Dictionary new ].
	^ self
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> luckyShotMagazineCapacityFrom: capacity [
	capacity ifNil: [ ^ nil ].
	mechanic = #luckyShot ifFalse: [ ^ capacity ].
	^ capacity * (100 + (parameters at: #magazineCapacityBonusPercent)) / 100
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> luckyShotRoundsReturnedFrom: itemId missed: missed inCover: inCover at: seconds [
	self advanceTo: seconds.
	(mechanic = #luckyShot
		and: [ itemId = weaponIdentifier and: [ missed and: [ inCover ] ] ])
		ifTrue: [ ^ 1 ].
	^ 0
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> outsiderBonusesAt: seconds [
	self advanceTo: seconds.
	(mechanic = #outsider
		and: [ outsiderUntil notNil and: [ seconds < outsiderUntil ] ])
		ifFalse: [ ^ {#optimalRange -> 0.
				#accuracy -> 0} asDictionary ].
	^ {#optimalRange -> (parameters at: #optimalRangeBonus).
		#accuracy -> (parameters at: #accuracyBonus)} asDictionary
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> perpetuationBonusOnOwnerStatusAppliedAt: seconds [
	"Return the common Damage and Duration bonus on an applied status."

	self advanceTo: seconds.
	(mechanic = #perpetuation and: [ self perpetuationPending ]) ifFalse: [ ^ 0 ].
	perpetuationPending := false.
	^ parameters at: #statusEffectBonus
]

{ #category : 'accessing' }
CIWeaponTalentEncounter >> perpetuationPending [
	^ perpetuationPending == true
]

{ #category : 'descriptions' }
CIWeaponTalentEncounter >> perpetuationPendingDescription [
	<magritteDescription>
	^ MABooleanDescription new
		accessor: #perpetuationPending;
		label: 'Perpetuation status bonus pending';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponTalentEncounter >> perpetuationReadyAt [
	^ perpetuationReadyAt
]

{ #category : 'descriptions' }
CIWeaponTalentEncounter >> perpetuationReadyAtDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #perpetuationReadyAt;
		label: 'Perpetuation ready at (seconds)';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> precisionStrikeDamageMultiplierAgainstEnemyAtMetres: distance at: seconds [
	self advanceTo: seconds.
	(mechanic = #precisionStrike
		and: [ weaponDamageUntil notNil
				and: [ seconds < weaponDamageUntil
						and: [ distance between: 0 and: (parameters at: #rangeMetres) ] ] ])
		ifFalse: [ ^ 1 ].
	^ 1 + (parameters at: #damageAmplification)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordBoomerangHitFrom: itemId critical: critical at: seconds using: sample [
	self advanceTo: seconds.
	(mechanic = #boomerang and: [ itemId = weaponIdentifier and: [ critical ] ])
		ifFalse: [ ^ 0 ].
	sample value < (parameters at: #returnChance) ifFalse: [ ^ 0 ].
	boomerangArmed := true.
	^ 1
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordBrazenPelletHitsFrom: itemId pelletsOnTarget: pellets at: seconds [
	self advanceTo: seconds.
	(mechanic = #brazen
		and: [ itemId = weaponIdentifier and: [ pellets >= (parameters at: #minimumPellets) ] ])
		ifFalse: [ ^ self ].
	brazenPellets := pellets min: (parameters at: #maximumPellets)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordBreadbasketBodyHitFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #breadbasket and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ self ].
	breadbasketExpiries := (breadbasketExpiries ifNil: [ #() ])
			select: [ :expiry | seconds < expiry ].
	breadbasketExpiries size < (parameters at: #maxStacks)
		ifTrue: [ breadbasketExpiries := breadbasketExpiries
					copyWith: seconds + (parameters at: #durationSeconds) ]
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordCoverToCoverMoveWithWeapon: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #swift
		and: [ itemId = weaponIdentifier
				and: [ weaponDamageUntil isNil or: [ seconds >= weaponDamageUntil ] ] ])
		ifTrue: [ weaponDamageUntil := seconds + (parameters at: #durationSeconds) ]
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordDeterminedKillFrom: itemId headshot: headshot usedDetermined: usedDetermined at: seconds [
	self advanceTo: seconds.
	(mechanic = #determined and: [ itemId = weaponIdentifier and: [ headshot ] ])
		ifFalse: [ ^ self ].
	((parameters at: #blocksRetriggerWhileActive ifAbsent: [ false ])
		and: [ determinedArmed = true or: [ usedDetermined ] ]) ifTrue: [ ^ self ].
	determinedArmed := true
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordEnemyHitFrom: itemId critical: critical at: seconds [
	^ self
		recordEnemyHitFrom: itemId
		critical: critical
		headshot: false
		at: seconds
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordEnemyHitFrom: itemId critical: critical headshot: headshot at: seconds [
	self advanceTo: seconds.
	mechanic = #hiddenRock
		ifTrue: [ (itemId = weaponIdentifier
				and: [ headshot and: [ hiddenRockReadyAt isNil or: [ seconds >= hiddenRockReadyAt ] ] ])
				ifFalse: [ ^ nil ].
			hiddenRockReadyAt := seconds + (parameters at: #cooldownSeconds).
			^ parameters at: #status ].
	itemId = weaponIdentifier ifFalse: [ ^ self ].
	(mechanic = #reformation
		and: [ headshot and: [ gadgetRepairUntil isNil or: [ seconds >= gadgetRepairUntil ] ] ])
		ifTrue: [ gadgetRepairUntil := seconds + (parameters at: #durationSeconds) ].
	mechanic = #steadyHanded
		ifTrue: [ steadyHandedStacks := (steadyHandedStacks ifNil: [ 0 ]) + 1.
			steadyHandedStacks < (parameters at: #refillStacks) ifTrue: [ ^ nil ].
			steadyHandedStacks := 0.
			^ {#refillMagazine -> true} asDictionary ].
	(mechanic = #rifleman and: [ headshot ])
		ifTrue: [ (weaponDamageUntil isNil or: [ seconds >= weaponDamageUntil ])
				ifTrue: [ riflemanStacks := 0 ].
			riflemanStacks := riflemanStacks + 1 min: (parameters at: #maxStacks).
			weaponDamageUntil := seconds + (parameters at: #durationSeconds) ].
	(mechanic = #fastHands and: [ critical ])
		ifTrue: [ criticalStacks := criticalStacks + 1 min: (parameters at: #maxStacks) ].
	mechanic = #inSync
		ifTrue: [ skillDamageUntil := seconds + (parameters at: #durationSeconds) ].
	(mechanic = #spike and: [ headshot ])
		ifTrue: [ skillDamageUntil := seconds + (parameters at: #durationSeconds) ]
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordEnemyHitFrom: itemId distanceMetres: distance at: seconds [
	| consumed |
	self advanceTo: seconds.
	(mechanic = #precisionStrike
		and: [ itemId = weaponIdentifier
				and: [ distance between: 0 and: (parameters at: #rangeMetres) ] ])
		ifFalse: [ ^ 0 ].
	(weaponDamageUntil notNil and: [ seconds < weaponDamageUntil ]) ifTrue: [ ^ 0 ].
	consumed := precisionStrikeStacks ifNil: [ 0 ].
	consumed = 0 ifTrue: [ ^ 0 ].
	precisionStrikeStacks := 0.
	weaponDamageUntil := seconds + (parameters at: #durationSeconds).
	^ consumed
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordEnemyHitFrom: itemId targetHasArmor: armored at: seconds [
	self advanceTo: seconds.
	(mechanic = #naked
		and: [ itemId = weaponIdentifier
				and: [ armored = false
						and: [ headshotDamageUntil isNil or: [ seconds >= headshotDamageUntil ] ] ] ])
		ifTrue: [ headshotDamageUntil := seconds + (parameters at: #durationSeconds) ]
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordEnemyKillFrom: itemId at: seconds [
	^ self
		recordEnemyKillFrom: itemId
		critical: false
		at: seconds
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordEnemyKillFrom: itemId critical: critical at: seconds [
	self advanceTo: seconds.
	mechanic = #pummel ifTrue: [ ^ self recordPummelKillFrom: itemId at: seconds ].
	itemId = weaponIdentifier ifFalse: [ ^ self ].
	mechanic = #finisher ifTrue: [ finisherKillAt := seconds ].
	(mechanic = #outsider
		and: [ outsiderUntil isNil or: [ seconds >= outsiderUntil ] ])
		ifTrue: [ outsiderUntil := seconds + (parameters at: #durationSeconds) ].
	(mechanic = #killer
		and: [ critical
				and: [ criticalHitDamageUntil isNil or: [ seconds >= criticalHitDamageUntil ] ] ])
		ifTrue: [ criticalHitDamageUntil := seconds + (parameters at: #durationSeconds) ].
	(parameters includesKey: #killThreshold)
		ifTrue: [ statusTriggerKills := statusTriggerKills + 1
					min: (parameters at: #killThreshold) ].
	unwaveringSwapState
		ifNotNil: [ unwaveringSwapState recordKillFrom: itemId at: seconds ]
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordEnemyKillFrom: itemId distanceMetres: distance at: seconds [
	self recordEnemyKillFrom: itemId at: seconds.
	(mechanic = #closeAndPersonal
		and: [ itemId = weaponIdentifier
				and: [ distance between: 0 and: (parameters at: #rangeMetres) ] ])
		ifTrue: [ (weaponDamageUntil isNil or: [ seconds >= weaponDamageUntil ])
				ifTrue: [ weaponDamageUntil := seconds + (parameters at: #durationSeconds) ].
			^ self ].
	(mechanic = #precisionStrike
		and: [ itemId = weaponIdentifier and: [ distance > (parameters at: #rangeMetres) ] ])
		ifFalse: [ ^ self ].
	precisionStrikeStacks := (precisionStrikeStacks ifNil: [ 0 ]) + 1
			min: (parameters at: #maxStacks)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordEnemySuppressedFrom: itemId previouslySuppressed: alreadySuppressed at: seconds [
	self advanceTo: seconds.
	(mechanic = #overwhelm
		and: [ itemId = weaponIdentifier and: [ alreadySuppressed = false ] ])
		ifFalse: [ ^ self ].
	self addTimedWeaponDamageStackAt: seconds
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordFirstBloodOutOfCombatFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #firstBlood and: [ itemId = weaponIdentifier ])
		ifTrue: [ firstBloodShotsRemaining := parameters at: #firstBloodShots ]
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordFirstBloodReloadFrom: itemId capacity: capacity roundsBefore: before roundsAfter: after at: seconds [
	self advanceTo: seconds.
	(mechanic = #firstBlood
		and: [ itemId = weaponIdentifier
				and: [ before = 0
						and: [ capacity isInteger and: [ capacity > 0 and: [ after = capacity ] ] ] ] ])
		ifTrue: [ firstBloodShotsRemaining := parameters at: #firstBloodShots ]
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordGadgetAvailabilityWithAnyDeployed: deployed anyCoolingDown: coolingDown at: seconds [
	self advanceTo: seconds.
	mechanic = #streamline
		ifTrue: [ streamlineBlocked := deployed or: [ coolingDown ] ]
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordGadgetUseOrDamageAt: seconds [
	self advanceTo: seconds.
	mechanic = #inSync
		ifTrue: [ weaponDamageUntil := seconds + (parameters at: #durationSeconds) ]
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordGrenadeDamage: damage toEnemy: target from: itemId at: seconds [
	| mark |
	self advanceTo: seconds.
	(mechanic = #sledgehammer
		and: [ itemId = weaponIdentifier and: [ target notNil and: [ damage > 0 ] ] ])
		ifFalse: [ ^ nil ].
	mark := {#target -> target.
			#damageToArmorTakenMultiplier
				-> (1 + (parameters at: #damageToArmorTakenIncrease)).
			#movementSpeedMultiplier -> (1 - (parameters at: #movementSpeedReduction))}
			asDictionary.
	parameters
		at: #durationSeconds
		ifPresent: [ :duration | 
			mark at: #durationSeconds put: duration.
			sledgehammerMarksByTarget
				at: target copy
				put: seconds + duration -> mark copy ].
	^ mark
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordPerpetuationHeadshotFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #perpetuation and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ false ].
	(self perpetuationPending
		or: [ perpetuationReadyAt notNil and: [ seconds < perpetuationReadyAt ] ])
		ifTrue: [ ^ false ].
	perpetuationPending := true.
	perpetuationReadyAt := seconds + (parameters at: #cooldownSeconds).
	^ true
]

{ #category : 'private' }
CIWeaponTalentEncounter >> recordPummelKillFrom: itemId at: seconds [
	itemId = weaponIdentifier
		ifFalse: [ pummelKills := 0.
			^ nil ].
	pummelKills := (pummelKills ifNil: [ 0 ]) + 1.
	pummelKills < (parameters at: #consecutiveKillsRequired) ifTrue: [ ^ nil ].
	pummelKills := 0.
	(weaponDamageUntil isNil or: [ seconds >= weaponDamageUntil ])
		ifTrue: [ weaponDamageUntil := seconds + (parameters at: #durationSeconds) ].
	^ {#refillMagazine -> true} asDictionary
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordRefreshingAllyHitFrom: itemId ally: ally at: seconds [
	| state |
	self advanceTo: seconds.
	(mechanic = #refreshing and: [ itemId = weaponIdentifier and: [ ally notNil ] ])
		ifFalse: [ ^ self ].
	refreshingByAlly ifNil: [ refreshingByAlly := Dictionary new ].
	state := self refreshingStateFor: ally at: seconds.
	state
		ifNil: [ refreshingByAlly
				at: ally
				put: {1.
						seconds + (parameters at: #stackDecaySeconds)}.
			^ self ].
	state at: 1 put: (state first + 1 min: (parameters at: #maxStacks))
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordReloadFrom: itemId magazineCapacity: capacity roundsBeforeReload: remaining at: seconds [
	self advanceTo: seconds.
	mechanic = #jazzHands
		ifTrue: [ (itemId = weaponIdentifier
				and: [ remaining >= 0 and: [ remaining < capacity ] ]) ifFalse: [ ^ nil ].
			^ {#reloadSpeed -> (parameters at: #reloadSpeedBonus ifAbsent: [ nil ])}
				asDictionary ].
	mechanic = #pumpedUp
		ifTrue: [ itemId = weaponIdentifier
				ifTrue: [ self addTimedWeaponDamageStackAt: seconds ].
			^ self ].
	mechanic = #overflowing
		ifTrue: [ (itemId = weaponIdentifier and: [ remaining = 0 ]) ifFalse: [ ^ nil ].
			overflowingEmptyReloads := (overflowingEmptyReloads ifNil: [ 0 ]) + 1.
			overflowingEmptyReloads < (parameters at: #emptyReloadsPerGrant)
				ifTrue: [ ^ nil ].
			overflowingEmptyReloads := 0.
			^ {#baseMagazineCapacityMultiplier
					-> (1 + (parameters at: #baseMagazineCapacityIncrease))} asDictionary ].
	(mechanic = #onEmpty and: [ itemId = weaponIdentifier and: [ remaining = 0 ] ])
		ifTrue: [ (weaponHandlingUntil isNil or: [ seconds >= weaponHandlingUntil ])
				ifTrue: [ weaponHandlingUntil := seconds + (parameters at: #durationSeconds) ].
			^ self ].
	(mechanic = #frenzy and: [ itemId = weaponIdentifier and: [ remaining = 0 ] ])
		ifFalse: [ ^ self ].
	(capacity isInteger and: [ capacity > 0 ])
		ifFalse: [ self error: 'Invalid magazine capacity' ].
	(weaponDamageUntil notNil and: [ seconds < weaponDamageUntil ])
		ifTrue: [ ^ self ].
	frenzyBonus := capacity // (parameters at: #roundsPerStep)
			* (parameters at: #bonusPerStep).
	weaponDamageUntil := seconds + (parameters at: #durationSeconds)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordSalvageKillFrom: itemId at: seconds using: sample [
	self advanceTo: seconds.
	(mechanic = #salvage and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ nil ].
	sample value < (parameters at: #magazineRefillChance) ifFalse: [ ^ nil ].
	^ {#refillMagazine -> true} asDictionary
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordVindictiveKillFrom: itemId targetStatusAffected: affected allyDistances: distances at: seconds [
	self advanceTo: seconds.
	(mechanic = #vindictive
		and: [ itemId = weaponIdentifier and: [ affected = true ] ])
		ifFalse: [ ^ self ].
	(vindictiveUntil notNil and: [ seconds < vindictiveUntil ]) ifTrue: [ ^ self ].
	vindictiveAllies := Set new.
	distances
		keysAndValuesDo: [ :ally :distance | 
			(distance isNumber
				and: [ distance between: 0 and: (parameters at: #allyRangeMetres) ])
				ifTrue: [ vindictiveAllies add: ally ] ].
	vindictiveUntil := seconds + (parameters at: #durationSeconds)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordWeakpointDestroyedFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #softSpot
		and: [ itemId = weaponIdentifier
				and: [ weaponDamageUntil isNil or: [ seconds >= weaponDamageUntil ] ] ])
		ifTrue: [ weaponDamageUntil := seconds + (parameters at: #durationSeconds) ]
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordWeaponShotFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #stabilize and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ self ].
	stabilizeShots := (stabilizeShots ifNil: [ 0 ]) + 1
			min: (parameters at: #maxStacks)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordWeaponShotFrom: itemId magazineCapacity: capacity roundsBeforeShot: remaining at: seconds [
	| doubledRemaining boundary |
	self recordWeaponShotFrom: itemId at: seconds.
	(mechanic = #allegro and: [ itemId = weaponIdentifier and: [ remaining > 0 ] ])
		ifTrue: [ ^ {#rateOfFire -> (parameters at: #rateOfFireBonus ifAbsent: [ nil ])}
				asDictionary ].
	(mechanic = #accurate and: [ itemId = weaponIdentifier and: [ remaining > 0 ] ])
		ifTrue: [ ^ {#accuracy -> (parameters at: #accuracyBonus ifAbsent: [ nil ])}
				asDictionary ].
	(mechanic = #optimized
		and: [ itemId = weaponIdentifier and: [ remaining > 0 ] ])
		ifTrue: [ ^ {#weaponHandling -> (parameters at: #weaponHandling ifAbsent: [ nil ])}
				asDictionary ].
	(mechanic = #distance and: [ itemId = weaponIdentifier and: [ remaining > 0 ] ])
		ifTrue: [ ^ {#optimalRange -> (parameters at: #optimalRangeBonus ifAbsent: [ nil ])}
				asDictionary ].
	(mechanic = #nearSighted
		and: [ itemId = weaponIdentifier and: [ remaining > 0 ] ])
		ifTrue: [ ^ {#stability -> (parameters at: #stabilityBonus).
				#optimalRange -> (parameters at: #optimalRangePenalty) negated} asDictionary ].
	(mechanic = #unhinged and: [ itemId = weaponIdentifier and: [ remaining > 0 ] ])
		ifTrue: [ ^ {#weaponDamage -> (parameters at: #weaponDamageBonus).
				#stability -> (parameters at: #stabilityPenalty) negated.
				#accuracy -> (parameters at: #accuracyPenalty) negated} asDictionary ].
	(mechanic = #measured and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ nil ].
	(capacity isInteger
		and: [ capacity > 0
				and: [ remaining isInteger and: [ remaining between: 0 and: capacity ] ] ])
		ifFalse: [ self error: 'Invalid magazine state' ].
	remaining = 0 ifTrue: [ ^ nil ].
	doubledRemaining := remaining * 2.
	boundary := capacity + 1.
	doubledRemaining = boundary ifTrue: [ ^ nil ].
	doubledRemaining > boundary
		ifTrue: [ ^ {#rateOfFire -> (parameters at: #firstHalfRateOfFire).
				#weaponDamage -> (parameters at: #firstHalfWeaponDamage)} asDictionary ].
	^ {#rateOfFire -> (parameters at: #secondHalfRateOfFire).
		(parameters at: #secondHalfDamageStat ifAbsent: [ #weaponDamage ])
			-> (parameters at: #secondHalfWeaponDamage)} asDictionary
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordWeaponStartedShootingFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #strained
		and: [ itemId = weaponIdentifier and: [ strainedFiringStartedAt isNil ] ])
		ifTrue: [ strainedFiringStartedAt := seconds ]
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordWeaponStoppedShootingFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #strained and: [ itemId = weaponIdentifier ])
		ifTrue: [ strainedFiringStartedAt := nil.
			^ self ].
	(mechanic = #stabilize
		and: [ itemId = weaponIdentifier
				and: [ stabilizeResetAt isNil and: [ (stabilizeShots ifNil: [ 0 ]) > 0 ] ] ])
		ifFalse: [ ^ self ].
	stabilizeResetAt := seconds + (parameters at: #resetDelaySeconds)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> recordWeaponSwapFrom: previous to: next at: seconds [
	self advanceTo: seconds.
	(mechanic = #finisher
		and: [ previous = weaponIdentifier
				and: [ next notNil
						and: [ next ~= previous
								and: [ finisherKillAt notNil
										and: [ seconds - finisherKillAt < (parameters at: #killWindowSeconds) ] ] ] ] ])
		ifTrue: [ finisherKillAt := nil.
			(finisherUntil isNil or: [ seconds >= finisherUntil ])
				ifTrue: [ finisherUntil := seconds + (parameters at: #durationSeconds) ] ].
	unwaveringSwapState
		ifNotNil: [ unwaveringSwapState
				recordSwapFrom: previous
				to: next
				at: seconds ]
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> refreshingBonusesFor: ally at: seconds [
	| state |
	self advanceTo: seconds.
	mechanic = #refreshing ifFalse: [ ^ Dictionary new ].
	state := self refreshingStateFor: ally at: seconds.
	state
		ifNil: [ ^ {#stacks -> 0.
				#hazardProtection -> 0} asDictionary ].
	^ {#stacks -> state first.
		#hazardProtection -> (parameters at: #hazardProtectionBonus)} asDictionary
]

{ #category : 'private' }
CIWeaponTalentEncounter >> refreshingStateFor: ally at: seconds [
	| state interval elapsedStacks |
	refreshingByAlly ifNil: [ ^ nil ].
	state := refreshingByAlly at: ally ifAbsent: [ ^ nil ].
	seconds < state second ifTrue: [ ^ state ].
	interval := parameters at: #stackDecaySeconds.
	elapsedStacks := (seconds - state second) // interval + 1.
	elapsedStacks >= state first
		ifTrue: [ refreshingByAlly removeKey: ally.
			^ nil ].
	state at: 1 put: state first - elapsedStacks.
	state at: 2 put: state second + (elapsedStacks * interval).
	^ state
]

{ #category : 'accessing' }
CIWeaponTalentEncounter >> reloadSpeedBonus [
	mechanic = #fastHands ifFalse: [ ^ 0 ].
	^ criticalStacks * (parameters at: #reloadSpeedPerCriticalHit)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> sledgehammerDamageMultiplierOn: target layer: layer at: seconds [
	"Apply the target mark regardless of who dealt the damage."

	| mark |
	mark := self sledgehammerMarkOn: target at: seconds.
	(mark notNil and: [ #(armor armorPlating) includes: layer ]) ifFalse: [ ^ 1 ].
	^ mark at: #damageToArmorTakenMultiplier
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> sledgehammerMarkOn: target at: seconds [
	self advanceTo: seconds.
	mechanic = #sledgehammer ifFalse: [ ^ nil ].
	^ (sledgehammerMarksByTarget at: target ifAbsent: [ ^ nil ])
		in: [ :entry | 
			seconds < entry key
				ifTrue: [ entry value copy ]
				ifFalse: [ sledgehammerMarksByTarget removeKey: target.
					nil ] ]
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> sportModeMovementBonusFrom: itemId otherMovementBonusActive: otherActive at: seconds [
	self advanceTo: seconds.
	(mechanic = #sportMode and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ 0 ].
	otherActive = false ifFalse: [ ^ nil ].
	^ parameters at: #movementSpeedBonus
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> stabilizeBonusesAt: seconds [
	| bonus |
	self advanceTo: seconds.
	mechanic = #stabilize ifFalse: [ ^ Dictionary new ].
	bonus := (stabilizeShots ifNil: [ 0 ]) * (parameters at: #bonusPerShot).
	^ {#accuracy -> bonus.
		#stability -> bonus} asDictionary
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> steadyHandedBonuses [
	| bonus |
	mechanic = #steadyHanded ifFalse: [ ^ Dictionary new ].
	bonus := (steadyHandedStacks ifNil: [ 0 ])
			* (parameters at: #handlingBonusPerStack).
	^ {#accuracy -> bonus.
		#stability -> bonus} asDictionary
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> streamlineWeaponDamageBonusAt: seconds mode: mode [
	self advanceTo: seconds.
	mechanic = #streamline ifFalse: [ ^ 0 ].
	streamlineBlocked ifNil: [ ^ nil ].
	streamlineBlocked ifTrue: [ ^ 0 ].
	^ parameters
		at: (mode = #pve
				ifTrue: [ #pveWeaponDamage ]
				ifFalse: [ mode = #pvp ifFalse: [ self error: 'Invalid combat mode' ].
					#pvpWeaponDamage ])
]

{ #category : 'initialization' }
CIWeaponTalentEncounter >> useUnwaveringSwapState: state [
	mechanic = #unwavering
		ifFalse: [ self error: 'This talent does not use Unwavering swap state' ].
	unwaveringSwapState := state.
	state registerWeapon: weaponIdentifier parameters: parameters
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> vindictiveBonusesAt: seconds [
	| bonus |
	self advanceTo: seconds.
	(mechanic = #vindictive
		and: [ vindictiveUntil notNil and: [ seconds < vindictiveUntil ] ])
		ifFalse: [ ^ Dictionary new ].
	bonus := parameters at: #criticalHitBonus.
	^ {#criticalHitChance -> bonus.
		#criticalHitDamage -> bonus.
		#allyIdentifiers -> vindictiveAllies copy} asDictionary
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> weaponDamageBonusAgainstBleeding: bleeding [
	(mechanic = #sadist and: [ bleeding ]) ifFalse: [ ^ 0 ].
	^ parameters at: #damageAgainstBleeding
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> weaponDamageBonusForMagazine: capacity remaining: remaining [
	| stepPercent steps |
	mechanic = #optimist ifFalse: [ ^ 0 ].
	(capacity isInteger
		and: [ capacity > 0
				and: [ remaining isInteger and: [ remaining between: 0 and: capacity ] ] ])
		ifFalse: [ self error: 'Invalid magazine state' ].
	stepPercent := ((parameters at: #magazineStep) * 100) rounded.
	steps := (capacity - remaining) * 100 // (capacity * stepPercent).
	^ steps * (parameters at: #damagePerStep)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> weaponDamageMultiplierAtDistance: metres [
	| intervals |
	mechanic = #ranger ifFalse: [ ^ 1 ].
	(metres isNumber and: [ metres >= 0 ])
		ifFalse: [ self error: 'Invalid target distance' ].
	intervals := (metres / (parameters at: #distanceStepMetres)) floor.
	^ 1 + (intervals * (parameters at: #damageAmplificationPerStep))
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> weaponDamageMultiplierOnHitFrom: itemId targetAimingAtWearer: targeting at: seconds [
	self advanceTo: seconds.
	(mechanic = #behindYou
		and: [ itemId = weaponIdentifier and: [ targeting = false ] ])
		ifFalse: [ ^ 1 ].
	^ 1 + (parameters at: #unfocusedTargetDamageAmplification)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> weaponDamageMultiplierOnHitFrom: itemId targetBlinded: blinded at: seconds [
	self advanceTo: seconds.
	(mechanic = #eyeless and: [ itemId = weaponIdentifier and: [ blinded ] ])
		ifFalse: [ ^ 1 ].
	^ 1 + (parameters at: #blindedTargetDamageAmplification)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> weaponDamageMultiplierOnHitFrom: itemId targetBurning: burning at: seconds [
	self advanceTo: seconds.
	(mechanic = #ignited and: [ itemId = weaponIdentifier and: [ burning ] ])
		ifFalse: [ ^ 1 ].
	^ 1 + (parameters at: #burningTargetDamageAmplification)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> weaponDamageMultiplierOnHitFrom: itemId targetConfused: confused at: seconds [
	self advanceTo: seconds.
	(mechanic = #headScratcher and: [ itemId = weaponIdentifier and: [ confused ] ])
		ifFalse: [ ^ 1 ].
	^ 1 + (parameters at: #confusedTargetDamageAmplification)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> weaponDamageMultiplierOnHitFrom: itemId targetEnsnared: ensnared at: seconds [
	self advanceTo: seconds.
	(mechanic = #immobilize and: [ itemId = weaponIdentifier and: [ ensnared ] ])
		ifFalse: [ ^ 1 ].
	^ 1 + (parameters at: #ensnaredTargetDamageAmplification)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> weaponDamageMultiplierOnHitFrom: itemId targetPulsed: pulsed at: seconds [
	self advanceTo: seconds.
	(mechanic = #flatline and: [ itemId = weaponIdentifier and: [ pulsed ] ])
		ifFalse: [ ^ 1 ].
	^ 1 + (parameters at: #pulsedTargetDamageAmplification)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> weaponDamageMultiplierOnHitFrom: itemId targetShocked: shocked at: seconds [
	self advanceTo: seconds.
	(mechanic = #thunderStrike and: [ itemId = weaponIdentifier and: [ shocked ] ])
		ifFalse: [ ^ 1 ].
	^ 1 + (parameters at: #shockedTargetDamageBonus)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> weaponDamageMultiplierOnHitFrom: itemId targetStatusAffected: affected at: seconds [
	self advanceTo: seconds.
	(mechanic = #pressurePoint and: [ itemId = weaponIdentifier and: [ affected ] ])
		ifFalse: [ ^ 1 ].
	^ 1 + (parameters at: #statusTargetDamageAmplification)
]

{ #category : 'combat' }
CIWeaponTalentEncounter >> weaponHandlingBonusAt: seconds [
	self advanceTo: seconds.
	mechanic = #onEmpty
		ifTrue: [ ^ (weaponHandlingUntil notNil and: [ seconds < weaponHandlingUntil ])
				ifTrue: [ parameters at: #weaponHandling ]
				ifFalse: [ 0 ] ].
	^ unwaveringSwapState
		ifNil: [ 0 ]
		ifNotNil: [ unwaveringSwapState handlingBonusFor: weaponIdentifier at: seconds ]
]
