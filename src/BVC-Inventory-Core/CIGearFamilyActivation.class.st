Class {
	#name : 'CIGearFamilyActivation',
	#superclass : 'Object',
	#instVars : [
		'family',
		'equippedCount',
		'mode',
		'activeTiers',
		'activeTalents'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIGearFamilyActivation class >> family: aFamily count: count mode: gameMode tiers: tiers talents: talents [
	^ self new
		initializeFamily: aFamily
		count: count
		mode: gameMode
		tiers: tiers
		talents: talents
]

{ #category : 'combat' }
CIGearFamilyActivation >> activeHuddleRule [
	| talent |
	talent := self family setTalent.
	(talent notNil and: [ self activeTalents includes: talent ]) ifFalse: [ ^ nil ].
	^ (talent gadgetTalentRule isKindOf: CIHuddleRule)
		ifTrue: [ talent gadgetTalentRule ]
		ifFalse: [ nil ]
]

{ #category : 'combat' }
CIGearFamilyActivation >> activeRiggerGadgetRule [
	| talent |
	talent := self family setTalent.
	(talent notNil and: [ self activeTalents includes: talent ]) ifFalse: [ ^ nil ].
	^ (talent gadgetTalentRule isKindOf: CIRiggerGadgetRule)
		ifTrue: [ talent gadgetTalentRule ]
		ifFalse: [ nil ]
]

{ #category : 'accessing' }
CIGearFamilyActivation >> activeTalents [
	^ activeTalents copy
]

{ #category : 'accessing' }
CIGearFamilyActivation >> activeTiers [
	^ activeTiers copy
]

{ #category : 'combat' }
CIGearFamilyActivation >> aggressiveReconEffectsOnSignatureWeaponKillNumber: killNumber [
	| parameters interval effects |
	parameters := self effectiveSetParameters.
	(parameters notNil
		and: [ parameters includesKey: #signatureKillDamageAmplification ])
		ifFalse: [ ^ Dictionary new ].
	effects := {#signatureWeaponDamageAmplification
				-> (parameters at: #signatureKillDamageAmplification).
			#damageDurationSeconds -> (parameters at: #signatureKillDamageSeconds).
			#nextReloadSpeedBonus -> (parameters at: #signatureNextReloadSpeedBonus).
			#stacks -> false} asDictionary.
	interval := parameters at: #signatureKillsPerAmmoGrant ifAbsent: [ nil ].
	(interval notNil and: [ killNumber > 0 and: [ killNumber \\ interval = 0 ] ])
		ifTrue: [ effects
				at: #ammoGenerationMultiplier
				put: (parameters at: #signatureAmmoGenerationMultiplier) ].
	^ effects
]

{ #category : 'combat' }
CIGearFamilyActivation >> aggressiveReconPeriodicAmmoRule [
	| parameters |
	parameters := self effectiveSetParameters.
	(parameters notNil
		and: [ parameters includesKey: #signatureAmmoRegenerationSeconds ])
		ifFalse: [ ^ Dictionary new ].
	^ {#intervalSeconds -> (parameters at: #signatureAmmoRegenerationSeconds).
		#ammoGenerationMultiplier
			-> (parameters at: #signatureAmmoGenerationMultiplier)} asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> apexPredatorEffectsOnKillWithWeapon: weaponKill targetDebuffed: debuffed [
	| parameters |
	(weaponKill and: [ debuffed ]) ifFalse: [ ^ Dictionary new ].
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #apexDisorientRadiusMetres ])
		ifFalse: [ ^ Dictionary new ].
	^ {#disorientRadiusMetres -> (parameters at: #apexDisorientRadiusMetres).
		#weaponDamageStack -> (parameters at: #apexKillStackAmplification).
		#maximumStacks -> (parameters at: #apexKillStackCap).
		#stackDurationSeconds -> (parameters at: #apexKillStackDurationSeconds)}
		asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> apexPredatorWeaponDamageMultiplierAt: distance activeStacks: stacks [
	| parameters near stackFactor |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #apexDebuffRadiusMetres ])
		ifFalse: [ ^ 1 ].
	near := (distance >= 0
			and: [ distance <= (parameters at: #apexDebuffRadiusMetres) ])
			ifTrue: [ 1 + (parameters at: #apexDebuffWeaponAmplification) ]
			ifFalse: [ 1 ].
	stackFactor := 1 + (parameters at: #apexKillStackAmplification)
			raisedTo: ((stacks max: 0) min: (parameters at: #apexKillStackCap)).
	^ near * stackFactor
]

{ #category : 'combat' }
CIGearFamilyActivation >> camaraderieBonusesAtStacks: stacks [
	| parameters count |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #camaraderieStackCap ])
		ifFalse: [ ^ Dictionary new ].
	count := (stacks max: 0) min: (parameters at: #camaraderieStackCap).
	^ {#additiveWeaponDamage
			-> (count * (parameters at: #camaraderieWeaponDamagePerStack)).
		#criticalHitDamage
			-> (count * (parameters at: #camaraderieCriticalHitDamagePerStack)).
		#stackDecayIntervalSeconds
			-> (parameters at: #camaraderieStackDecayIntervalSeconds)} asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> camaraderieNewMarkOnHitWithActiveMarkCount: markCount [
	| parameters |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #camaraderieMarkCap ])
		ifFalse: [ ^ Dictionary new ].
	markCount >= (parameters at: #camaraderieMarkCap) ifTrue: [ ^ Dictionary new ].
	^ {#durationSeconds -> (parameters at: #camaraderieMarkDurationSeconds)}
		asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> camaraderieStacksFrom: stacks onEnemyDeathMarked: marked contributorCount: contributors [
	| parameters |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #camaraderieStackCap ])
		ifFalse: [ ^ 0 ].
	marked ifFalse: [ ^ stacks ].
	^ stacks + contributors min: (parameters at: #camaraderieStackCap)
]

{ #category : 'combat' }
CIGearFamilyActivation >> cavalierChargedEffectsAtProtectionPoints: points hazardProtection: hazardProtection [
	| parameters cap |
	parameters := self effectiveSetParameters.
	(parameters notNil
		and: [ parameters includesKey: #cavalierMaximumProtectionPoints ])
		ifFalse: [ ^ Dictionary new ].
	cap := parameters at: #cavalierMaximumProtectionPoints.
	points < cap ifTrue: [ ^ Dictionary new ].
	^ {#movementSpeedDebuffImmunity -> true.
		#sharedWithAllies -> true.
		#sharedHazardProtection -> hazardProtection.
		#sharedGadgetDamageReduction -> (cap / 100.0).
		#durationSeconds -> (parameters at: #cavalierChargedDurationSeconds)}
		asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> cavalierProtectionPointsFrom: points afterCombatSecondsOutOfCover: seconds [
	| parameters |
	parameters := self effectiveSetParameters.
	(parameters notNil
		and: [ parameters includesKey: #cavalierMaximumProtectionPoints ])
		ifFalse: [ ^ 0 ].
	^ points + (seconds * (parameters at: #cavalierProtectionPointsPerSecond))
		min: (parameters at: #cavalierMaximumProtectionPoints)
]

{ #category : 'combat' }
CIGearFamilyActivation >> combustionEffectsForStatus: status roll: roll [
	| parameters chance |
	parameters := self effectiveSetParameters.
	parameters ifNil: [ ^ Dictionary new ].
	chance := parameters at: #burnApplicationChance ifAbsent: [ ^ Dictionary new ].
	((roll isNumber and: [ roll >= 0 ]) and: [ roll < 1 ])
		ifFalse: [ self error: 'Invalid chance roll' ].
	^ {#appliesBurn -> (roll < chance).
		#burnDamageDebuff
			-> (status = #burn ifTrue: [ parameters at: #burnDamageBonus ] ifFalse: [ 0 ]).
		#burnDamageDebuffDurationMultiplier
			-> (status = #burn
					ifTrue: [ parameters at: #burnDebuffDurationMultiplier ]
					ifFalse: [ nil ])} asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> coreExerciseOtherBonusesFor: core referenceCoreBonuses: coreBonuses [
	| parameters fraction result |
	parameters := self effectiveSetParameters.
	(parameters notNil
		and: [ parameters includesKey: #coreExerciseTransferFraction ])
		ifFalse: [ ^ Dictionary new ].
	fraction := parameters at: #coreExerciseTransferFraction.
	result := Dictionary new.
	coreBonuses
		keysAndValuesDo: [ :otherCore :amount | 
			otherCore = core
				ifFalse: [ otherCore = #utility
						ifTrue: [ result
								at: #skillEfficiency
								put: amount * (parameters at: #coreExerciseEfficiencyPerUtilityTier) * fraction ]
						ifFalse: [ result at: otherCore put: amount * fraction ] ] ].
	^ result
]

{ #category : 'combat' }
CIGearFamilyActivation >> damageRepairEffectsForDamageTo: recipient [
	| parameters effect |
	(#(wearer shield) includes: recipient) ifFalse: [ ^ Dictionary new ].
	parameters := self effectiveSetParameters.
	parameters ifNil: [ ^ Dictionary new ].
	(parameters includesKey: #damageRepairFraction) ifFalse: [ ^ Dictionary new ].
	effect := CIArmorRepairEffect
			fraction: (parameters at: #damageRepairFraction)
			durationSeconds: (parameters at: #damageRepairSeconds)
			talent: self family setTalent id.
	^ {#wearer -> effect.
		#shield -> effect} asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> deadMansHandBonusesForRevealedHand: hand [
	| parameters shotKey |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #deadMansHandCardsToReveal ])
		ifFalse: [ ^ Dictionary new ].
	shotKey := {#other -> #deadMansHandDefaultShots.
			#fourOfAKind -> #deadMansHandFourOfAKindShots.
			#fullHouse -> #deadMansHandFullHouseShots.
			#acesAndEights -> #deadMansHandAcesAndEightsShots} asDictionary
			at: hand
			ifAbsent: [ ^ Dictionary new ].
	^ {#damageAmplification -> (parameters at: #deadMansHandAmplification).
		#amplifiedShots
			-> ((parameters at: shotKey) + (parameters at: #deadMansHandExtraShots))}
		asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> deadMansHandCardProgressFrom: cards onHitWith: weaponClass headshot: headshot [
	| parameters flipped |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #deadMansHandCardsToReveal ])
		ifFalse: [ ^ Dictionary new ].
	flipped := 0.
	((parameters at: #deadMansHandWeaponClasses) includes: weaponClass)
		ifTrue: [ flipped := (parameters at: #deadMansHandCardsPerHit)
					+ (headshot
							ifTrue: [ parameters at: #deadMansHandExtraCardsOnHeadshot ]
							ifFalse: [ 0 ]) ].
	^ {#cardsFlipped -> flipped.
		#handReady
			-> (flipped > 0
					and: [ cards < (parameters at: #deadMansHandCardsToReveal)
							and: [ cards + flipped >= (parameters at: #deadMansHandCardsToReveal) ] ])}
		asDictionary
]

{ #category : 'accessing' }
CIGearFamilyActivation >> effectiveSetParameters [
	| base parameters |
	base := family setTalent.
	(base isNil or: [ (activeTalents includes: base) not ]) ifTrue: [ ^ nil ].
	parameters := base parameters.
	activeTalents
		do: [ :talent | 
			talent == base
				ifFalse: [ talent parameters
						keysAndValuesDo: [ :key :value | 
							(#(familyId requiredPieces) includes: key)
								ifFalse: [ parameters at: key put: value ] ] ] ].
	^ parameters
]

{ #category : 'accessing' }
CIGearFamilyActivation >> equippedCount [
	^ equippedCount
]

{ #category : 'accessing' }
CIGearFamilyActivation >> family [
	^ family
]

{ #category : 'combat' }
CIGearFamilyActivation >> feedbackLoopEffectsOn: event secondsSinceLastActivation: elapsed [
	| talent rule |
	talent := self family setTalent.
	(talent notNil and: [ self activeTalents includes: talent ])
		ifFalse: [ ^ Dictionary new ].
	rule := talent gadgetTalentRule.
	(rule isKindOf: CIHardWiredFeedbackLoopRule) ifFalse: [ ^ Dictionary new ].
	^ rule
		effectsOnGadgetEvent: event
		equippedPieces: self equippedCount
		secondsSinceLastActivation: elapsed
		positiveReinforcement: (self activeTalents
				includes: (self family upgradeAtSlot: 'Chest'))
		shortCircuit: (self activeTalents
				includes: (self family upgradeAtSlot: 'Backpack'))
]

{ #category : 'combat' }
CIGearFamilyActivation >> fullFlagEffectsOnDeathWithFlags: flags [
	| parameters |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #fullFlagRadiusMetres ])
		ifFalse: [ ^ Dictionary new ].
	(#(red white blue) allSatisfy: [ :flag | flags includes: flag ])
		ifFalse: [ ^ Dictionary new ].
	^ {#explosionRadiusMetres -> (parameters at: #fullFlagRadiusMetres).
		#reducedOnNamedDeath -> (parameters at: #fullFlagWeakerAgainstNamedDeaths)}
		asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> groundControlDamageBonusesAtFullArmor: atFullArmor [
	| parameters fraction |
	atFullArmor ifFalse: [ ^ Dictionary new ].
	parameters := self effectiveSetParameters.
	parameters ifNil: [ ^ Dictionary new ].
	fraction := parameters at: #fullArmorDamageBonus ifAbsent: [ ^ Dictionary new ].
	^ {#totalWeaponDamage -> fraction.
		#totalGadgetDamage -> fraction} asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> groundControlRepairAfterAllyRepair: amount recipientDistanceMetres: distance [
	| parameters fraction |
	parameters := self effectiveSetParameters.
	parameters ifNil: [ ^ 0 ].
	fraction := parameters at: #proximityRepairFraction ifAbsent: [ ^ 0 ].
	((distance isNumber and: [ distance >= 0 ])
		and: [ distance <= (parameters at: #proximityRepairRadiusMetres) ])
		ifFalse: [ ^ 0 ].
	^ amount * fraction
]

{ #category : 'combat' }
CIGearFamilyActivation >> hackstepDamageMultiplierForBonusArmorSteps: steps damageSource: source [
	| parameters |
	parameters := self effectiveSetParameters.
	(parameters notNil
		and: [ (parameters at: #hackstepDamageSources ifAbsent: [ #() ]) includes: source ])
		ifFalse: [ ^ 1 ].
	(steps isInteger and: [ steps >= 0 ])
		ifFalse: [ self error: 'Expected a nonnegative count of bonus armor steps' ].
	^ 1
		+ (steps * (parameters at: #hackstepDamageAmplificationPerStep)
				min: (parameters at: #hackstepMaximumDamageAmplification))
]

{ #category : 'combat' }
CIGearFamilyActivation >> hackstepEffectsSecondsSinceLastUse: elapsed [
	| parameters cooldown |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #hackstepCooldownSeconds ])
		ifFalse: [ ^ Dictionary new ].
	cooldown := parameters at: #hackstepCooldownSeconds.
	(elapsed notNil and: [ elapsed < cooldown ]) ifTrue: [ ^ Dictionary new ].
	^ {#replacesArmorKit -> true.
		#instant -> true.
		#unlimitedUses -> true.
		#cooldownSeconds -> cooldown.
		#bonusArmorFraction -> (parameters at: #hackstepBonusArmor).
		#bonusArmorSeconds -> (parameters at: #hackstepBonusArmorSeconds).
		#nameplateHiddenSeconds -> (parameters at: #hackstepNameplateHiddenSeconds).
		#armorRepairFraction -> (parameters at: #hackstepArmorRepair)} asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> huddleBaseInterceptionCooldownSeconds [
	^ self activeHuddleRule
		ifNotNil: [ :rule | 
			rule
				interceptionCooldownSecondsWithSmartCooperation: (self activeTalents includes: (self family upgradeAtSlot: 'Backpack')) ]
]

{ #category : 'combat' }
CIGearFamilyActivation >> huddleOverchargeSecondsAtUtility: utility secondsQualifying: qualifying secondsSinceLastActivation: elapsed [
	^ self activeHuddleRule
		ifNil: [ 0 ]
		ifNotNil: [ :rule | 
			rule
				overchargeSecondsAtGadgetTier: utility
				equippedPieces: self equippedCount
				secondsQualifying: qualifying
				secondsSinceLastActivation: elapsed
				hivemind: (self activeTalents includes: (self family upgradeAtSlot: 'Chest')) ]
]

{ #category : 'initialization' }
CIGearFamilyActivation >> initializeFamily: aFamily count: count mode: gameMode tiers: tiers talents: talents [
	family := aFamily.
	equippedCount := count.
	mode := gameMode.
	activeTiers := tiers asArray copy.
	activeTalents := talents asArray copy.
	^ self
]

{ #category : 'accessing' }
CIGearFamilyActivation >> mode [
	^ mode
]

{ #category : 'accessing' }
CIGearFamilyActivation >> modifiers [
	^ activeTiers flatCollect: [ :tier | tier modifiersForMode: mode ]
]

{ #category : 'combat' }
CIGearFamilyActivation >> onPointEffectsOnBonusExpiry [
	| parameters |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #onPointWeaponClasses ])
		ifFalse: [ ^ Dictionary new ].
	^ {#endBonus -> true.
		#refillMagazine -> true} asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> onPointEffectsOnReloadWithStacks: stacks bonusActive: active [
	| parameters |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #onPointWeaponClasses ])
		ifFalse: [ ^ Dictionary new ].
	active ifTrue: [ ^ {#endBonus -> true} asDictionary ].
	stacks <= 0 ifTrue: [ ^ Dictionary new ].
	^ {#consumeStacks -> stacks.
		#refillMagazine -> true.
		#durationSeconds -> (parameters at: #onPointDurationSeconds).
		#weaponHandling -> (stacks * (parameters at: #onPointHandlingPerStack)).
		#additiveWeaponDamage
			-> (stacks * (parameters at: #onPointWeaponDamagePerStack))} asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> onPointStacksFrom: stacks hitWith: weaponClass magazineCapacity: capacity bonusActive: active [
	| parameters |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #onPointWeaponClasses ])
		ifFalse: [ ^ 0 ].
	(active
		or: [ ((parameters at: #onPointWeaponClasses) includes: weaponClass) not ])
		ifTrue: [ ^ stacks ].
	^ stacks + 1 min: capacity
]

{ #category : 'combat' }
CIGearFamilyActivation >> ortizChainIgnitionTargetsAtDistances: targets ignitedByPrototype: prototypeBurn [
	| parameters radius |
	prototypeBurn ifFalse: [ ^ #() ].
	parameters := self effectiveSetParameters.
	parameters ifNil: [ ^ #() ].
	radius := parameters at: #chainIgnitionRadiusMetres ifAbsent: [ ^ #() ].
	^ (targets associations select: [ :entry | entry value between: 0 and: radius ])
		collect: #key
]

{ #category : 'combat' }
CIGearFamilyActivation >> ortizPrototypeTurretEffects [
	| parameters |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #rotationDegrees ])
		ifFalse: [ ^ Dictionary new ].
	^ {#rotationDegrees -> (parameters at: #rotationDegrees).
		#wearerImmuneToOwnTurretFire -> (parameters at: #wearerImmuneToOwnTurretFire).
		#explodesWhenDisabled -> (parameters at: #explodesWhenDisabled).
		#rangeMultiplier
			-> (1 + (parameters at: #prototypeTurretRangeIncrease ifAbsent: [ 0 ]))}
		asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> ortizWeaponDamageMultiplierAgainstPrototypeBurn: prototypeBurn [
	| parameters |
	prototypeBurn ifFalse: [ ^ 1 ].
	parameters := self effectiveSetParameters.
	parameters ifNil: [ ^ 1 ].
	^ 1
		+ (parameters at: #weaponDamageAmplificationAgainstPrototypeBurn ifAbsent: [ 0 ])
]

{ #category : 'combat' }
CIGearFamilyActivation >> reficereHealingGadgetModifiers [
	| parameters retained |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #healingEfficiencyIncrease ])
		ifFalse: [ ^ Dictionary new ].
	retained := 1 - (parameters at: #healingGadgetDurationAndRangeReduction).
	^ {#durationMultiplier -> retained.
		#rangeMultiplier -> retained.
		#healingEfficiencyIncrease -> (parameters at: #healingEfficiencyIncrease)}
		asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> reficereProtectionOnGadgetHealOfAllySecondsSinceLastGrant: elapsed [
	| parameters cooldown |
	parameters := self effectiveSetParameters.
	(parameters notNil
		and: [ parameters includesKey: #allyProtectionCooldownSeconds ])
		ifFalse: [ ^ Dictionary new ].
	cooldown := parameters at: #allyProtectionCooldownSeconds.
	(elapsed notNil and: [ elapsed < cooldown ]) ifTrue: [ ^ Dictionary new ].
	^ {#hazardProtectionBonus -> (parameters at: #allyHazardProtectionBonus).
		#durationSeconds -> (parameters at: #allyProtectionDurationSeconds).
		#cooldownPerAllySeconds -> cooldown} asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> returnToSenderOnGadgetDamage: damage wearerAtFullArmor: fullArmor totalArmor: totalArmor currentBonusArmor: bonusArmor [
	| parameters wearerRepair allyRepair cap |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #pveWearerRepairFraction ])
		ifFalse: [ ^ Dictionary new ].
	wearerRepair := damage
			* (parameters
					at: (self mode = #pvp
							ifTrue: [ #pvpWearerRepairFraction ]
							ifFalse: [ #pveWearerRepairFraction ])).
	allyRepair := damage
			* (parameters
					at: (self mode = #pvp
							ifTrue: [ #pvpAllyRepairFraction ]
							ifFalse: [ #pveAllyRepairFraction ])).
	cap := parameters at: #maximumWearerBonusArmorFraction ifAbsent: [ nil ].
	(fullArmor and: [ cap notNil ])
		ifTrue: [ ^ {#wearerBonusArmor
					-> (wearerRepair min: (totalArmor * cap - bonusArmor max: 0)).
				#allyRepair -> allyRepair} asDictionary ].
	^ {#wearerRepair -> wearerRepair.
		#allyRepair -> allyRepair} asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> riggerCooldownAfterGadgetEndsBy: reason remainingSeconds: remaining [
	^ self activeRiggerGadgetRule
		ifNil: [ remaining ]
		ifNotNil: [ :rule | 
			rule
				cooldownAfterGadgetEndsBy: reason
				remainingSeconds: remaining
				equippedPieces: self equippedCount
				completeUptime: (self activeTalents
						includes: (self family upgradeAtSlot: 'Backpack')) ]
]

{ #category : 'combat' }
CIGearFamilyActivation >> riggerDamageBuffOnGadgetInteraction: action buffActive: active [
	^ self activeRiggerGadgetRule
		ifNil: [ Dictionary new ]
		ifNotNil: [ :rule | 
			rule
				damageBuffOnGadgetInteraction: action
				equippedPieces: self equippedCount
				buffActive: active
				bestBuds: (self activeTalents includes: (self family upgradeAtSlot: 'Chest')) ]
]

{ #category : 'combat' }
CIGearFamilyActivation >> signatureMovesEffectsOnSignatureAmmoDepleted [
	| parameters |
	parameters := self effectiveSetParameters.
	(parameters notNil
		and: [ parameters includesKey: #totalWeaponDamageOnSignatureAmmoDepleted ])
		ifFalse: [ ^ Dictionary new ].
	^ {#totalWeaponDamage
			-> (parameters at: #totalWeaponDamageOnSignatureAmmoDepleted).
		#durationSeconds -> (parameters at: #signatureAmmoDepletedBonusSeconds)}
		asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> stoicResistanceAgainst: wearerAttackers decoyAttackers: decoyAttackers groupAgentCount: agentCount [
	| parameters attackers multiplier |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #stoicResistancePerEnemy ])
		ifFalse: [ ^ 0 ].
	attackers := Set withAll: wearerAttackers.
	(parameters at: #stoicCountsDecoyTargets)
		ifTrue: [ attackers addAll: decoyAttackers ].
	multiplier := ('1.' , agentCount printString) asNumber.
	^ attackers size * (parameters at: #stoicResistancePerEnemy) * multiplier
]

{ #category : 'combat' }
CIGearFamilyActivation >> symphonyBonusesFor: band multipliedBy: multiplier parameters: parameters [
	| close classes weaponFactor damage bonuses |
	close := band = #close.
	classes := parameters
			at: (close
					ifTrue: [ #symphonyCloseWeaponClasses ]
					ifFalse: [ #symphonyFarWeaponClasses ]).
	weaponFactor := multiplier * (parameters at: #symphonyWeaponDamageMultiplier).
	damage := Dictionary new.
	classes
		do: [ :weaponClass | 
			damage
				at: weaponClass
				put: weaponFactor * (parameters at: #symphonyRangeWeaponDamage) ].
	(parameters at: #symphonySharedWeaponClasses)
		do: [ :weaponClass | 
			damage
				at: weaponClass
				put: weaponFactor * (parameters at: #symphonySharedWeaponDamage) ].
	bonuses := {#weaponDamageByClass -> damage} asDictionary.
	close
		ifTrue: [ bonuses
				at: #headshotDamage
				put: multiplier * (parameters at: #symphonyCloseHeadshotDamage) ]
		ifFalse: [ bonuses
				at: #bonusArmor
				put: multiplier * (parameters at: #symphonyFarBonusArmor) ].
	^ bonuses
]

{ #category : 'combat' }
CIGearFamilyActivation >> symphonyOnKillAtMetres: distance stacks: stacks qualifiesForStack: qualifies talentActive: active [
	| parameters count combined bands multiplier profiles |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #symphonyRangeMetres ])
		ifFalse: [ ^ Dictionary new ].
	count := stacks
			+ ((qualifies and: [ active not ]) ifTrue: [ 1 ] ifFalse: [ 0 ]).
	combined := qualifies
			and: [ active not and: [ count >= (parameters at: #symphonyRequiredStacks) ] ].
	bands := combined
			ifTrue: [ #(close far) ]
			ifFalse: [ distance <= (parameters at: #symphonyRangeMetres)
					ifTrue: [ #(close) ]
					ifFalse: [ #(far) ] ].
	multiplier := combined
			ifTrue: [ parameters at: #symphonyCombinedMultiplier ]
			ifFalse: [ 1 ].
	profiles := (bands
			collect: [ :band | 
				band
					-> (self
							symphonyBonusesFor: band
							multipliedBy: multiplier
							parameters: parameters) ]) asDictionary.
	^ {#stacks -> count.
		#combinedTriggered -> combined.
		#durationSeconds -> (parameters at: #symphonyDurationSeconds).
		#profiles -> profiles} asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> throttleControlBonusesAtStacks: stacks [
	| parameters count |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #throttleStackCap ])
		ifFalse: [ ^ Dictionary new ].
	count := (stacks max: 0) min: (parameters at: #throttleStackCap).
	^ {#weaponHandling
			-> (count * (parameters at: #throttleWeaponHandlingPerStack)).
		#criticalHitDamage
			-> (count * (parameters at: #throttleCriticalHitDamagePerStack))}
		asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> throttleControlStacksFrom: stacks gainedWhileShooting: gained idleTicks: ticks enemySuppressed: suppressed [
	| parameters loss |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #throttleStackCap ])
		ifFalse: [ ^ 0 ].
	loss := suppressed
			ifTrue: [ 0 ]
			ifFalse: [ ticks * (parameters at: #throttleStackLossPerIdleSecond) ].
	^ (stacks + gained min: (parameters at: #throttleStackCap)) - loss max: 0
]

{ #category : 'combat' }
CIGearFamilyActivation >> truePatriotEffectsForFlags: flags secondsSinceLastWhiteRepair: elapsed [
	| parameters effects interval |
	parameters := self effectiveSetParameters.
	effects := Dictionary new.
	(parameters notNil and: [ parameters includesKey: #flagRotationSeconds ])
		ifFalse: [ ^ effects ].
	(flags includes: #red)
		ifTrue: [ effects
				at: #damageTakenAmplification
				put: (parameters at: #flagRedDamageTakenAmplification) ].
	(flags includes: #blue)
		ifTrue: [ effects
				at: #damageDealtReduction
				put: (parameters at: #flagBlueDamageDealtReduction) ].
	interval := parameters at: #flagWhiteRepairIntervalSeconds.
	((flags includes: #white) and: [ elapsed isNil or: [ elapsed >= interval ] ])
		ifTrue: [ effects
				at: #wearerAndAllyArmorRepair
				put: (parameters at: #flagWhiteArmorRepair) ].
	^ effects
]

{ #category : 'combat' }
CIGearFamilyActivation >> truePatriotFlagAtSecondsSinceRedPhase: elapsed [
	| parameters interval |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #flagRotationSeconds ])
		ifFalse: [ ^ nil ].
	interval := parameters at: #flagRotationSeconds.
	^ #(red white blue) at: elapsed // interval \\ 3 + 1
]

{ #category : 'combat' }
CIGearFamilyActivation >> umbraEffectsForOneSecondFromShadows: shadows light: light inCover: inCover inCombat: inCombat sprinting: sprinting [
	| parameters nextShadows nextLight consumed decay |
	parameters := self effectiveSetParameters.
	(parameters notNil and: [ parameters includesKey: #umbraLightCap ])
		ifFalse: [ ^ Dictionary new ].
	consumed := 0.
	nextShadows := shadows.
	inCover
		ifTrue: [ consumed := shadows min: (parameters at: #umbraShadowsConsumptionPerSecond).
			nextShadows := shadows - consumed.
			nextLight := light + (parameters at: #umbraLightGainPerSecond)
					min: (parameters at: #umbraLightCap) ]
		ifFalse: [ inCombat
				ifTrue: [ nextShadows := shadows + (parameters at: #umbraShadowsGainPerSecond)
							min: (parameters at: #umbraShadowsCap) ].
			decay := parameters
					at: (sprinting
							ifTrue: [ #umbraLightSprintDecayPerSecond ]
							ifFalse: [ #umbraLightDecayPerSecond ]).
			nextLight := light - decay max: 0 ].
	^ {#shadowsStacks -> nextShadows.
		#lightStacks -> nextLight.
		#armorRegen -> (consumed * (parameters at: #umbraArmorRegenPerStack))}
		asDictionary
]

{ #category : 'combat' }
CIGearFamilyActivation >> umbraWeaponBonusesAtLightStacks: stacks inCover: inCover [
	| parameters count |
	parameters := self effectiveSetParameters.
	(inCover
		or: [ parameters isNil or: [ (parameters includesKey: #umbraLightCap) not ] ])
		ifTrue: [ ^ Dictionary new ].
	count := (stacks max: 0) min: (parameters at: #umbraLightCap).
	^ {#criticalHitDamage
			-> (count * (parameters at: #umbraCriticalHitDamagePerStack)).
		#rateOfFire -> (count * (parameters at: #umbraRateOfFirePerStack))}
		asDictionary
]
