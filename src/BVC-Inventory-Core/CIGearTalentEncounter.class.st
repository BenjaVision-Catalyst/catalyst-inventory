Class {
	#name : 'CIGearTalentEncounter',
	#superclass : 'Object',
	#instVars : [
		'mechanic',
		'parameters',
		'evidence',
		'lastTime',
		'criticalExpiries',
		'coverState',
		'coverSince',
		'overwatchPrimed',
		'buffUntil',
		'cooldownUntil',
		'markedEnemyIdentifier',
		'bankedGadgetReset',
		'tamperProofReadyAt',
		'explosiveDeliveryNextByDeployment',
		'kineticStacksByGadget',
		'focusAimSince',
		'energizeRule',
		'energizeLastActivation',
		'intimidateBonusArmorSince',
		'headhunterPendingDamage',
		'empathicResolveByRecipient',
		'traumaReadyAtByHitRegion',
		'versatileReadyAtByWeaponClass',
		'versatileWeaponIdentifier',
		'versatileWeaponClass',
		'unstoppableForceStacks',
		'concussionKillBonusUntil',
		'opportunisticExpiryByEnemy',
		'bloodsuckerStacks',
		'adrenalineRushByEnemy',
		'packInstinctsLastHitDistance',
		'slottedMinorIdentifiers',
		'ablativeReadyAtByRecipient',
		'viciousCycleStacks',
		'movementStationarySince',
		'sawyerMovingSince',
		'sawyerBaseStacks',
		'escapePlanStationaryBonusAt',
		'escapePlanVaultUntil',
		'escapePlanStatusUntil',
		'chemicalAgentStacks',
		'chemicalAgentLastTick',
		'chemicalAgentDecaySince',
		'harrierRed',
		'harrierBlue',
		'harrierHitsDealt',
		'harrierHitsTaken',
		'harrierThresholdBonuses'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIGearTalentEncounter class >> talent: aTalent [
	^ self new initializeTalent: aTalent
]

{ #category : 'instance creation' }
CIGearTalentEncounter class >> talent: aTalent mode: mode [
	^ (self talent: aTalent) configureTalent: aTalent mode: mode
]

{ #category : 'combat' }
CIGearTalentEncounter >> abridgedTalentFromSecondary: talent weaponType: secondaryType kind: secondaryKind toPrimaryWeaponType: primaryType kind: primaryKind requiresWeaponSwap: swapTalent [
	| excluded |
	(mechanic = #abridged and: [ talent isKindOf: CIItemTalent ])
		ifFalse: [ ^ nil ].
	(secondaryType isNil or: [ primaryType ~= secondaryType ]) ifTrue: [ ^ nil ].
	(secondaryKind isNil or: [ primaryKind isNil or: [ swapTalent ] ])
		ifTrue: [ ^ nil ].
	excluded := parameters at: #excludedWeaponKinds.
	((excluded includes: secondaryKind) or: [ excluded includes: primaryKind ])
		ifTrue: [ ^ nil ].
	^ talent
]

{ #category : 'private' }
CIGearTalentEncounter >> adrenalineRushActiveStackCount [
	| duration |
	duration := parameters at: #durationSeconds.
	^ adrenalineRushByEnemy values
		count: [ :start | lastTime < (start + duration) ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> adrenalineRushBonusArmorFractionAt: seconds [
	self advanceTo: seconds.
	^ mechanic = #adrenalineRush
		ifTrue: [ self adrenalineRushActiveStackCount * (parameters at: #bonusArmorPerStack) ]
		ifFalse: [ 0 ]
]

{ #category : 'private' }
CIGearTalentEncounter >> advanceTo: seconds [
	(seconds isNumber
		and: [ seconds >= 0 and: [ lastTime isNil or: [ seconds >= lastTime ] ] ])
		ifFalse: [ self error: 'Gear talent time must advance monotonically' ].
	lastTime := seconds.
	mechanic = #obliterate
		ifTrue: [ criticalExpiries := criticalExpiries select: [ :expiry | expiry > seconds ] ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> armorRepairFractionOnDepletionAt: seconds [
	self advanceTo: seconds.
	(mechanic = #unbreakable and: [ self beginCooldownAt: seconds ])
		ifTrue: [ ^ parameters at: #armorRepairOnDepletion ].
	^ 0
]

{ #category : 'private' }
CIGearTalentEncounter >> beginCooldownAt: seconds [
	(cooldownUntil notNil and: [ seconds < cooldownUntil ]) ifTrue: [ ^ false ].
	cooldownUntil := seconds + (parameters at: #cooldownSeconds).
	^ true
]

{ #category : 'combat' }
CIGearTalentEncounter >> bewilderedWeaponDamage: damage to: enemyId armorPlates: armorPlates orderedOtherEnemiesAtDistances: candidates [
	| secondary redirected |
	(mechanic = #bewildered and: [ armorPlates not and: [ enemyId notNil ] ])
		ifFalse: [ ^ {enemyId -> damage} asDictionary ].
	secondary := candidates
			detect: [ :entry | 
				entry key notNil
					and: [ entry key ~= enemyId
							and: [ entry value isNumber
									and: [ entry value between: 0 and: (parameters at: #maximumDistanceMetres) ] ] ] ]
			ifNone: [ ^ {enemyId -> damage} asDictionary ].
	redirected := damage * (parameters at: #redirectFraction).
	^ {enemyId -> (damage - redirected).
		secondary key -> redirected} asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> bleedingEdgeRepairArmorFractionPerSecondForBleedingEnemyDistances: distances [
	| count radius |
	mechanic = #bleedingEdge ifFalse: [ ^ 0 ].
	radius := parameters at: #repairRadiusMetres.
	count := distances
			count: [ :distance | distance isNumber and: [ distance between: 0 and: radius ] ].
	count = 0 ifTrue: [ ^ 0 ].
	^ (parameters at: #repairArmorFractionPerSecondByBleedingEnemyCount)
		at: count
		ifAbsent: [ nil ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> bleedingEdgeStatusOnEnemyWeaponHit: enemyId distanceMetres: distance [
	(mechanic = #bleedingEdge
		and: [ enemyId notNil
				and: [ distance isNumber
						and: [ distance between: 0 and: (parameters at: #bleedRadiusMetres) ] ] ])
		ifFalse: [ ^ nil ].
	^ CICombatStatusApplication status: #bleed target: enemyId
]

{ #category : 'combat' }
CIGearTalentEncounter >> bloodsuckerBonusArmorFractionAt: seconds [
	self advanceTo: seconds.
	^ (mechanic = #bloodsucker
		and: [ buffUntil notNil and: [ seconds < buffUntil ] ])
		ifTrue: [ bloodsuckerStacks * (parameters at: #bonusArmorPerStack) ]
		ifFalse: [ 0 ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> bondBonusesFor: recipient allyDistanceMetres: allyDistance ownedGadgetDistanceMetres: gadgetDistance [
	(mechanic = #bond and: [ #(self ally) includes: recipient ])
		ifFalse: [ ^ Dictionary new ].
	(allyDistance isNumber
		and: [ allyDistance between: 0 and: (parameters at: #allyRadiusMetres) ])
		ifTrue: [ ^ {#criticalHitDamage -> (parameters at: #allyGroupCriticalHitDamage).
				#gadgetEfficiency -> (parameters at: #allyGroupGadgetEfficiency).
				#armorRegeneration -> (parameters at: #allyGroupArmorRegeneration)}
				asDictionary ].
	(recipient = #self
		and: [ gadgetDistance isNumber
				and: [ gadgetDistance between: 0 and: (parameters at: #ownedGadgetRadiusMetres) ] ])
		ifTrue: [ ^ {#criticalHitDamage -> (parameters at: #gadgetGroupCriticalHitDamage).
				#gadgetEfficiency -> (parameters at: #gadgetGroupGadgetEfficiency).
				#armorRegeneration -> (parameters at: #gadgetGroupArmorRegeneration)}
				asDictionary ].
	^ Dictionary new
]

{ #category : 'combat' }
CIGearTalentEncounter >> bracedWeaponHandlingBonusAt: seconds [
	self advanceTo: seconds.
	^ (mechanic = #braced and: [ coverState = #inCover ])
		ifTrue: [ parameters at: #weaponHandlingIncrease ]
		ifFalse: [ 0 ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> challengerDamageTakenMultiplierFromEnemy: enemy distanceMetres: distance [
	^ (mechanic = #challenger
		and: [ enemy
				and: [ distance isNumber
						and: [ distance between: 0 and: (parameters at: #enemyRadiusMetres) ] ] ])
		ifTrue: [ 1 - (parameters at: #damageResistance) ]
		ifFalse: [ 1 ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> chemicalAgentBonusesAt: seconds [
	self advanceTo: seconds.
	mechanic = #chemicalAgent ifFalse: [ ^ Dictionary new ].
	^ {#weaponDamage
			-> (chemicalAgentStacks * (parameters at: #weaponDamagePerStack)).
		#statusEffects
			-> (chemicalAgentStacks * (parameters at: #statusEffectsPerStack)).
		#reloadSpeed
			-> ((buffUntil notNil and: [ seconds < buffUntil ])
					ifTrue: [ parameters at: #reactantReloadSpeed ]
					ifFalse: [ 0 ])} asDictionary
]

{ #category : 'private' }
CIGearTalentEncounter >> chemicalAgentIncludesStatusFrom: statuses [
	^ statuses
		anySatisfy: [ :status | (parameters at: #eligibleStatuses) includes: status ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> chemicalAgentMaintainsAimWithStatuses: statuses [
	^ mechanic = #chemicalAgent
		and: [ (parameters at: #maintainsAimDownSightsWhileBurning)
				and: [ statuses includes: #burn ] ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> clutchArmorRepairFractionOnWeaponHitCritical: critical armorFraction: armorFraction at: seconds [
	self advanceTo: seconds.
	(mechanic = #clutch and: [ critical ]) ifFalse: [ ^ 0 ].
	(armorFraction isNumber
		and: [ armorFraction between: (parameters at: #minimumArmorFraction) and: 1 ])
		ifFalse: [ self error: 'Invalid armor fraction' ].
	(armorFraction < (parameters at: #armorFractionBelow)
		or: [ buffUntil notNil and: [ seconds < buffUntil ] ])
		ifTrue: [ ^ (1 - armorFraction) * (parameters at: #missingArmorRepairFraction) ].
	^ 0
]

{ #category : 'combat' }
CIGearTalentEncounter >> companionWeaponDamageBonusAtAllyDistanceMetres: allyDistance gadgetDistanceMetres: gadgetDistance [
	| radius |
	mechanic = #companion ifFalse: [ ^ 0 ].
	radius := parameters at: #radiusMetres.
	({allyDistance.
		gadgetDistance}
		anySatisfy: [ :distance | distance isNumber and: [ distance between: 0 and: radius ] ])
		ifTrue: [ ^ parameters at: #totalWeaponDamage ].
	^ 0
]

{ #category : 'initialization' }
CIGearTalentEncounter >> configureTalent: aTalent mode: mode [
	| profile resolved |
	(#(pve pvp) includes: mode) ifFalse: [ self error: 'Unknown talent mode' ].
	mode = #pve ifTrue: [ ^ self ].
	profile := aTalent modeProfileFor: mode.
	resolved := aTalent parametersForMode: mode.
	resolved
		ifNil: [ self
				error: 'Unresolved PvP gear talent: '
						, (profile ifNil: [ 'unspecified' ] ifNotNil: [ profile status asString ]) ].
	parameters := resolved.
	evidence := ', ' join: profile sources keys sorted.
	^ self
]

{ #category : 'combat' }
CIGearTalentEncounter >> coverState: state at: seconds [
	(#(inCover coverMove exposed) includes: state)
		ifFalse: [ self error: 'Invalid cover state' ].
	self advanceTo: seconds.
	state = coverState ifTrue: [ ^ self ].
	overwatchPrimed := mechanic = #overwatch
			and: [ state ~= #exposed and: [ self overwatchActiveAtCurrentTime ] ].
	coverSince := state = #inCover ifTrue: [ seconds ].
	coverState := state
]

{ #category : 'combat' }
CIGearTalentEncounter >> empathicResolveDamageBonusRangeFor: recipientId at: seconds [
	"Fractional bounds apply to both total Weapon Damage and total Gadget Damage."

	| active |
	self advanceTo: seconds.
	mechanic = #empathicResolve ifFalse: [ ^ #(0 0) ].
	active := empathicResolveByRecipient at: recipientId ifAbsent: [ ^ #(0 0) ].
	seconds >= active key
		ifTrue: [ empathicResolveByRecipient removeKey: recipientId.
			^ #(0 0) ].
	^ active value copy
]

{ #category : 'combat' }
CIGearTalentEncounter >> energizeUtilityBonusAt: seconds [
	self advanceTo: seconds.
	^ (mechanic = #energize and: [ buffUntil notNil and: [ seconds < buffUntil ] ])
		ifTrue: [ parameters at: #gadgetTierIncrease ]
		ifFalse: [ 0 ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> entrenchArmorRepairFractionOnWeaponHitHeadshot: headshot armorFraction: armorFraction at: seconds [
	self advanceTo: seconds.
	(mechanic = #entrench and: [ headshot and: [ coverState = #inCover ] ])
		ifFalse: [ ^ 0 ].
	(armorFraction isNumber and: [ armorFraction between: 0 and: 1 ])
		ifFalse: [ self error: 'Invalid armor fraction' ].
	(armorFraction < (parameters at: #armorFractionBelow)
		and: [ self beginCooldownAt: seconds ])
		ifTrue: [ ^ parameters at: #armorRepairFraction ].
	^ 0
]

{ #category : 'combat' }
CIGearTalentEncounter >> escapePlanMovementSpeedBonusAt: seconds [
	| bonus |
	self advanceTo: seconds.
	mechanic = #escapePlan ifFalse: [ ^ 0 ].
	(parameters includesKey: #flatMovementSpeedBonus)
		ifTrue: [ ^ parameters at: #flatMovementSpeedBonus ].
	bonus := 0.
	(escapePlanVaultUntil notNil and: [ seconds < escapePlanVaultUntil ])
		ifTrue: [ bonus := bonus max: (parameters at: #vaultMovementSpeedBonus) ].
	(escapePlanStatusUntil notNil and: [ seconds < escapePlanStatusUntil ])
		ifTrue: [ bonus := bonus max: (parameters at: #statusAppliedMovementSpeedBonus) ].
	(escapePlanStationaryBonusAt notNil
		and: [ seconds >= escapePlanStationaryBonusAt
				and: [ seconds
						< (escapePlanStationaryBonusAt + (parameters at: #stationaryBonusSeconds)) ] ])
		ifTrue: [ bonus := bonus max: (parameters at: #stationaryMovementSpeedBonus) ].
	^ bonus min: (parameters at: #maximumMovementSpeedBonus)
]

{ #category : 'combat' }
CIGearTalentEncounter >> escapePlanStatusMovementImpairmentPenaltyMultiplier [
	^ mechanic = #escapePlan
		ifTrue: [ 1 - (parameters at: #statusMovementImpairmentPenaltyReduction) ]
		ifFalse: [ 1 ]
]

{ #category : 'accessing' }
CIGearTalentEncounter >> evidence [
	^ evidence copy
]

{ #category : 'private' }
CIGearTalentEncounter >> explosiveDeliveryAllows: variant [
	| family |
	family := variant familyName.
	^ (#('Turret' 'Hive' 'Decoy' 'Trap') includes: family)
		or: [ (family = 'Pulse' and: [ variant name = 'Remote' ])
				or: [ family = 'Seeker'
						and: [ #('Explosive' 'Cluster' 'Mender') includes: variant name ] ] ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> explosiveDeliveryPulsesFor: deploymentId through: seconds [
	| next pulses |
	self advanceTo: seconds.
	mechanic = #explosiveDelivery ifFalse: [ ^ #() ].
	next := explosiveDeliveryNextByDeployment at: deploymentId ifAbsent: [ ^ #() ].
	pulses := OrderedCollection new.
	[ next <= seconds ]
		whileTrue: [ pulses
				add: (CIExplosiveDeliveryPulse
						deployment: deploymentId
						scheduledAt: next
						radiusMetres: (parameters at: #radiusMetres)
						damageFractionRange: (parameters at: #damageFractionRange)).
			next := next + (parameters at: #repeatSeconds) ].
	explosiveDeliveryNextByDeployment at: deploymentId put: next.
	^ pulses asArray
]

{ #category : 'private' }
CIGearTalentEncounter >> fireworksShowExplosionEffectsFor: targets [
	| result |
	result := {#otherEnemyIdentifiers -> targets asArray} asDictionary.
	(parameters includesKey: #explosionDamageFraction)
		ifTrue: [ result
				at: #explosionDamageFraction
				put: (parameters at: #explosionDamageFraction) ].
	^ result
]

{ #category : 'combat' }
CIGearTalentEncounter >> fireworksShowExplosionsOnGrenade: grenade hitEnemy: enemyId orderedOtherEnemiesAtDistances: candidates [
	| radius targets count |
	(mechanic = #fireworksShow
		and: [ enemyId notNil and: [ grenade = (parameters at: #replacementGrenade) ] ])
		ifFalse: [ ^ Dictionary new ].
	radius := parameters at: #radiusMetres.
	count := parameters at: #otherEnemyCount.
	targets := OrderedCollection new.
	candidates
		do: [ :entry | 
			(entry key notNil
				and: [ entry key ~= enemyId
						and: [ (targets includes: entry key) not
								and: [ entry value isNumber and: [ entry value between: 0 and: radius ] ] ] ])
				ifTrue: [ targets add: entry key copy.
					targets size = count
						ifTrue: [ ^ self fireworksShowExplosionEffectsFor: targets ] ] ].
	^ self fireworksShowExplosionEffectsFor: targets
]

{ #category : 'combat' }
CIGearTalentEncounter >> fireworksShowGrenadeFor: grenade [
	^ (mechanic = #fireworksShow
		and: [ grenade = (parameters at: #replacesGrenade) ])
		ifTrue: [ parameters at: #replacementGrenade ]
		ifFalse: [ grenade ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> flurryEffectOnStatusAppliedTo: targetIdentifier [
	(mechanic = #flurry and: [ targetIdentifier notNil ])
		ifFalse: [ ^ Dictionary new ].
	^ {#effect -> (parameters at: #effect).
		#targetIdentifier -> targetIdentifier copy} asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> gadgetCooldownOnStart: duration at: seconds [
	"Apply a banked Skilled reset to the Gadget starting a cooldown."

	self advanceTo: seconds.
	(mechanic = #skilled and: [ bankedGadgetReset and: [ duration > 0 ] ])
		ifFalse: [ ^ duration ].
	bankedGadgetReset := false.
	^ 0
]

{ #category : 'combat' }
CIGearTalentEncounter >> gadgetCooldownReductionFractionOnEnemyKillAt: seconds [
	"Answers the documented reduction fraction. The cooldown basis is unspecified."

	self advanceTo: seconds.
	^ (mechanic = #calculated and: [ coverState = #inCover ])
		ifTrue: [ parameters at: #cooldownReductionFraction ]
		ifFalse: [ 0 ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> glassCannonDealtDamageMultiplier [
	^ mechanic = #glassCannon
		ifTrue: [ 1 + (parameters at: #allDamageDealtAmplification) ]
		ifFalse: [ 1 ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> glassCannonTakenDamageMultiplier [
	^ mechanic = #glassCannon
		ifTrue: [ 1 + (parameters at: #allDamageTakenAmplification) ]
		ifFalse: [ 1 ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> harrierPrideBonuses [
	| bonuses |
	mechanic = #harrierPride ifFalse: [ ^ Dictionary new ].
	bonuses := harrierThresholdBonuses
			ifNil: [ {#thresholdWeaponDamage -> 0.
					#thresholdDamageResistance -> 0} asDictionary ]
			ifNotNil: [ harrierThresholdBonuses copy ].
	bonuses
		at: #weaponDamage
		put: harrierRed * (parameters at: #weaponDamagePerRedStack).
	bonuses
		at: #damageResistance
		put: harrierBlue * (parameters at: #damageResistancePerBlueStack).
	^ bonuses
]

{ #category : 'combat' }
CIGearTalentEncounter >> headhunterBonusOnWeaponHitWithWeaponDamage: weaponDamage headshotDamageFraction: headshotDamage at: seconds [
	| cap bonus |
	self advanceTo: seconds.
	(mechanic = #headhunter
		and: [ headhunterPendingDamage notNil and: [ seconds < buffUntil ] ])
		ifFalse: [ ^ 0 ].
	((weaponDamage isNumber and: [ weaponDamage >= 0 ])
		and: [ headshotDamage isNumber and: [ headshotDamage >= 0 ] ])
		ifFalse: [ self error: 'Invalid weapon or headshot damage' ].
	cap := headshotDamage > (parameters at: #highHeadshotDamageThreshold)
			ifTrue: [ parameters at: #highHeadshotWeaponDamageCapMultiplier ]
			ifFalse: [ parameters at: #weaponDamageCapMultiplier ].
	bonus := headhunterPendingDamage min: weaponDamage * cap.
	headhunterPendingDamage := nil.
	^ bonus
]

{ #category : 'combat' }
CIGearTalentEncounter >> hoarderGrenadeBonusesForExtraEnemyCount: extraEnemies [
	mechanic = #hoarder ifFalse: [ ^ Dictionary new ].
	(extraEnemies isInteger and: [ extraEnemies >= 0 ])
		ifFalse: [ self error: 'Invalid extra enemy count' ].
	^ {#capacityBonus -> (parameters at: #grenadeCapacityBonus).
		#radiusMultiplier -> (1 + (parameters at: #grenadeRadiusIncrease)).
		#damageMultiplier
			-> (1 + (parameters at: #grenadeDamageIncrease)
					+ (extraEnemies * (parameters at: #grenadeDamageIncreasePerExtraEnemy)))}
		asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> hoarderGrenadesRegeneratedForInventoryCount: count at: seconds [
	| interval |
	self advanceTo: seconds.
	mechanic = #hoarder ifFalse: [ ^ 0 ].
	(count isInteger and: [ count >= 0 ])
		ifFalse: [ self error: 'Invalid grenade inventory count' ].
	count >= (parameters at: #regenerationBelowGrenadeCount)
		ifTrue: [ cooldownUntil := nil.
			^ 0 ].
	interval := parameters at: #regenerationIntervalSeconds.
	cooldownUntil
		ifNil: [ cooldownUntil := seconds + interval.
			^ 0 ].
	seconds < cooldownUntil ifTrue: [ ^ 0 ].
	cooldownUntil := seconds + interval.
	^ 1
]

{ #category : 'combat' }
CIGearTalentEncounter >> imperviousHazardProtectionBonusFor: recipient distanceMetres: distance [
	^ (mechanic = #impervious
		and: [ recipient = #self
				or: [ recipient = #ally
						and: [ distance isNumber
								and: [ distance between: 0 and: (parameters at: #allyRadiusMetres) ] ] ] ])
		ifTrue: [ parameters at: #hazardProtectionBonus ]
		ifFalse: [ 0 ]
]

{ #category : 'initialization' }
CIGearTalentEncounter >> initializeTalent: aTalent [
	| rule |
	rule := #(#(chemicalAgent 'chemicalAgent' 'chemicalAgent' 'Gear Named + Exotics!D74:G74') #(harrierPride 'harrierPride' 'harrierPride' 'Gear Named + Exotics!F87:G87') #(abridged 'abridged' 'abridged' 'Gear Named + Exotics!F76:G76') #(weakestLink 'weakestLink' 'weakestLink' 'Gear Named + Exotics!F105:K105') #(ostracize 'ostracize' 'ostracize' 'Gear Named + Exotics!D125:G125') #(bewildered 'bewildered' 'bewildered' 'Gear Named + Exotics!D63:G63') #(standYourGround 'standYourGround' 'standYourGround' 'Gear Named + Exotics!F121:K121') #(escapePlan 'escapePlan' 'escapePlan' 'Gear Named + Exotics!D123:K123') #(parkour 'parkour' 'parkour' 'Gear Named + Exotics!F129:K129') #(flurry 'flurry' 'flurry' 'Gear Named + Exotics!D62:K62') #(hoarder 'hoarder' 'hoarder' 'Gear Named + Exotics!F89:K89') #(fireworksShow 'fireworksShow' 'fireworksShow' 'Gear Named + Exotics!D27:G27') #(overTheTop 'overTheTop' 'overTheTop' 'Gear Named + Exotics!F99:K99') #(toxicDelivery 'toxicDelivery' 'toxicDelivery' 'Gear Named + Exotics!F68:K68') #(ablativeNanoPlating 'ablativeNanoPlating' 'ablativeNanoPlating' 'Gear Named + Exotics!F95:K95') #(smokeScreen 'smokeScreen' 'smokeScreen' 'Gear Named + Exotics!F103:K103') #(viciousCycle 'viciousCycle' 'viciousCycle' 'Gear Named + Exotics!F70:K71') #(bleedingEdge 'bleedingEdge' 'bleedingEdge' 'Gear Named + Exotics!F97:K97') #(packInstincts 'packInstincts' 'packInstincts' 'Gear Named + Exotics!F72:K72') #(bond 'bond' 'bond' 'Gear Named + Exotics!F93:K93') #(slotted 'slotted' 'slotted' 'Gear Named + Exotics!F78:I78') #(challenger 'challenger' 'challenger' 'Gear Named + Exotics!F91:K91') #(ironGrip 'ironGrip' 'ironGrip' 'Gear Named + Exotics!F107:K107') #(impervious 'impervious' 'impervious' 'Gear Named + Exotics!F127:K127') #(galvanize 'galvanize' 'perfectGalvanize' 'Gear Talents!D43:F43') #(adrenalineRush 'adrenalineRush' 'perfectAdrenalineRush' 'Gear Talents!D42:F42') #(protector 'protector' 'protector' 'Gear Talents!D41:F41') #(leadership 'leadership' 'perfectLeadership' 'Gear Talents!D40:F40') #(bloodsucker 'bloodsucker' 'perfectBloodsucker' 'Gear Talents!D39:F39') #(safeguard 'safeguard' 'perfectSafeguard' 'Gear Talents!D38:F38') #(clutch 'clutch' 'perfectClutch' 'Gear Talents!D37:F37') #(opportunistic 'opportunistic' 'perfectlyOpportunistic' 'Gear Talents!D36:F36') #(wicked 'wicked' 'perfectlyWicked' 'Gear Talents!D35:F35') #(concussion 'concussion' 'perfectConcussion' 'Gear Talents!D34:F34') #(companion 'companion' 'perfectCompanion' 'Gear Talents!D32:F32') #(unstoppableForce 'unstoppableForce' 'perfectlyUnstoppableForce' 'Gear Talents!D31:F31') #(versatile 'versatile' 'perfectVersatile' 'Gear Talents!D30:F30') #(vigilance 'vigilance' 'perfectVigilance' 'Gear Talents!D29:F29') #(shockAndAwe 'shockAndAwe' 'perfectShockAndAwe' 'Gear Talents!D28:F28') #(reassigned 'reassigned' 'reassigned' 'Gear Talents!D25:F25') #(trauma 'trauma' 'perfectTrauma' 'Gear Talents!D23:F23') #(madBomber 'madBomber' 'perfectlyMadBomber' 'Gear Talents!D19:F19') #(efficient 'efficient' 'perfectlyEfficient' 'Gear Talents!D18:F18') #(entrench 'entrench' 'perfectEntrench' 'Gear Talents!D17:F17') #(protectedReload 'protectedReload' 'perfectProtectedReload' 'Gear Talents!D16:F16') #(vanguard 'vanguard' 'perfectVanguard' 'Gear Talents!D15:F15') #(empathicResolve 'empathicResolve' 'perfectEmpathicResolve' 'Gear Talents!D10:G10') #(headhunter 'headhunter' 'perfectHeadhunter' 'Gear Talents!D9:F9') #(intimidate 'intimidate' 'perfectIntimidate' 'Gear Talents!D8:G8') #(spark 'spark' 'perfectSpark' 'Gear Talents!D6:F6') #(energize 'energize' 'perfectEnergize' 'Gear Talents!D44:F44') #(focus 'focus' 'perfectFocus' 'Gear Talents!D5:F5') #(gunslinger 'gunslinger' 'perfectGunslinger' 'Gear Talents!D4:F4, Gear Named + Exotics!F47:G47') #(kineticMomentum 'kineticMomentum' 'perfectKineticMomentum' 'Gear Talents!D3:F3') #(explosiveDelivery 'explosiveDelivery' 'perfectlyExplosiveDelivery' 'Gear Talents!D2:F2') #(glassCannon 'glassCannon' 'perfectGlassCannon' 'Gear Talents!D12:F12') #(spotter 'spotter' 'perfectSpotter' 'Gear Talents!D13:F13') #(braced 'braced' 'perfectBraced' 'Gear Talents!D20:F20') #(obliterate 'obliterate' 'perfectObliterate' 'Gear Talents!D7:F7') #(unbreakable 'unbreakable' 'perfectUnbreakable' 'Gear Talents!D14:F14') #(overwatch 'overwatch' 'perfectOverwatch' 'Gear Talents!D11:F11') #(composure 'composure' 'perfectComposure' 'Gear Talents!D33:F33, Gear Named + Exotics!F25:G25') #(combinedArms 'combinedArms' 'perfectCombinedArms' 'Gear Talents!D26:F26') #(calculated 'calculated' 'perfectlyCalculated' 'Gear Talents!D45:F45, Gear Named + Exotics!F19:G19') #(techSupport 'techSupport' 'perfectTechSupport' 'Gear Talents!D27:F27, Gear Named + Exotics!F16:G16') #(overclock 'overclock' 'perfectOverclock' 'Gear Talents!D46:F46, Gear Named + Exotics!F8:G8') #(skilled 'skilled' 'perfectlySkilled' 'Gear Talents!D21:F21, Gear Named + Exotics!F38:G38') #(tamperProof 'tamperProof' 'perfectlyTamperProof' 'Gear Talents!D24:I24, Gear Named + Exotics!F22:G22') #(tagTeam 'tagTeam' 'tagTeam' 'Gear Talents!D22:F22') #(creepingDeath 'creepingDeath' 'perfectCreepingDeath' 'Gear Talents!D47:F47'))
			detect: [ :spec | aTalent id = spec second or: [ aTalent id = spec third ] ]
			ifNone: [ self error: 'Unsupported gear talent' ].
	mechanic := rule first.
	evidence := rule fourth.
	parameters := aTalent parameters.
	criticalExpiries := OrderedCollection new.
	coverState := #exposed.
	overwatchPrimed := false.
	bankedGadgetReset := false.
	mechanic = #tamperProof ifTrue: [ tamperProofReadyAt := Dictionary new ].
	mechanic = #explosiveDelivery
		ifTrue: [ explosiveDeliveryNextByDeployment := Dictionary new ].
	mechanic = #kineticMomentum ifTrue: [ kineticStacksByGadget := Dictionary new ].
	mechanic = #energize
		ifTrue: [ energizeRule := CIEnergizeRule
					cooldownSeconds: (parameters at: #cooldownSeconds)
					evidence: evidence ].
	mechanic = #empathicResolve
		ifTrue: [ empathicResolveByRecipient := Dictionary new ].
	mechanic = #trauma ifTrue: [ traumaReadyAtByHitRegion := Dictionary new ].
	mechanic = #versatile
		ifTrue: [ versatileReadyAtByWeaponClass := Dictionary new ].
	mechanic = #opportunistic
		ifTrue: [ opportunisticExpiryByEnemy := Dictionary new ].
	mechanic = #adrenalineRush ifTrue: [ adrenalineRushByEnemy := Dictionary new ].
	mechanic = #ablativeNanoPlating
		ifTrue: [ ablativeReadyAtByRecipient := Dictionary new ].
	mechanic = #viciousCycle ifTrue: [ viciousCycleStacks := 0 ].
	mechanic = #chemicalAgent ifTrue: [ chemicalAgentStacks := 0 ].
	mechanic = #harrierPride
		ifTrue: [ harrierRed := 0.
			harrierBlue := 0.
			harrierHitsDealt := 0.
			harrierHitsTaken := 0 ].
	mechanic = #standYourGround ifTrue: [ sawyerBaseStacks := 0 ].
	^ self
]

{ #category : 'combat' }
CIGearTalentEncounter >> intimidateWeaponDamageMultiplierAgainstEnemyAtDistanceMetres: distance at: seconds [
	| stacks |
	self advanceTo: seconds.
	(mechanic = #intimidate
		and: [ intimidateBonusArmorSince notNil
				and: [ distance isNumber
						and: [ distance between: 0 and: (parameters at: #enemyRadiusMetres) ] ] ])
		ifFalse: [ ^ 1 ].
	stacks := (seconds - intimidateBonusArmorSince) floor
			* (parameters at: #stacksPerSecond) min: (parameters at: #maximumStacks).
	^ 1 + (parameters at: #weaponDamageAmplificationPerStack)
		raisedToInteger: stacks
]

{ #category : 'combat' }
CIGearTalentEncounter >> ironGripRecoilPenaltyMultiplierFor: fireMode inCover: inCover [
	mechanic = #ironGrip ifFalse: [ ^ 1 ].
	fireMode = #hipFire
		ifTrue: [ ^ 1 - (parameters at: #hipFireRecoilPenaltyReduction) ].
	(fireMode = #blindFire and: [ inCover ])
		ifTrue: [ ^ 1 - (parameters at: #blindFireFromCoverRecoilPenaltyReduction) ].
	^ 1
]

{ #category : 'combat' }
CIGearTalentEncounter >> ironGripWeaponHandlingBonus [
	^ mechanic = #ironGrip
		ifTrue: [ parameters at: #weaponHandlingBonus ifAbsent: [ 0 ] ]
		ifFalse: [ 0 ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> kineticMomentumBonuses [
	| stacks |
	stacks := kineticStacksByGadget values
			inject: 0
			into: [ :total :count | total + count ].
	^ Dictionary new
		at: #totalGadgetDamage
			put: stacks * (parameters at: #totalGadgetDamagePerStack);
		at: #totalGadgetRepair
			put: stacks * (parameters at: #totalGadgetRepairPerStack);
		yourself
]

{ #category : 'accessing' }
CIGearTalentEncounter >> kineticMomentumStacksFor: gadgetId [
	mechanic = #kineticMomentum ifFalse: [ ^ 0 ].
	^ kineticStacksByGadget at: gadgetId ifAbsent: [ 0 ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> madBomberGrenadeAimEffectsForInput: input aiming: aiming [
	(mechanic = #madBomber and: [ aiming ]) ifFalse: [ ^ Dictionary new ].
	^ {#bonusArmorFraction -> (parameters at: #bonusArmorWhileAimingGrenade).
		#cooking -> (input = (parameters at: #cookInput))} asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> madBomberGrenadeRadiusMultiplier [
	^ mechanic = #madBomber
		ifTrue: [ 1 + (parameters at: #grenadeRadiusIncrease) ]
		ifFalse: [ 1 ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> madBomberGrenadeRefundOnResolutionWithEnemyKill: killedEnemy at: seconds [
	"Report one resolution for the owner's grenade, with all its enemy kills considered together."

	self advanceTo: seconds.
	^ (mechanic = #madBomber
		and: [ killedEnemy and: [ parameters at: #refundOnGrenadeKill ] ])
		ifTrue: [ 1 ]
		ifFalse: [ 0 ]
]

{ #category : 'accessing' }
CIGearTalentEncounter >> markedEnemyIdentifier [
	^ markedEnemyIdentifier ifNotNil: #copy
]

{ #category : 'combat' }
CIGearTalentEncounter >> opportunisticDamageTakenMultiplierForEnemy: enemyId at: seconds [
	| expiry |
	self advanceTo: seconds.
	mechanic = #opportunistic ifFalse: [ ^ 1 ].
	expiry := opportunisticExpiryByEnemy at: enemyId ifAbsent: [ ^ 1 ].
	seconds >= expiry
		ifTrue: [ opportunisticExpiryByEnemy removeKey: enemyId.
			^ 1 ].
	^ 1 + (parameters at: #damageTakenAmplification)
]

{ #category : 'combat' }
CIGearTalentEncounter >> ostracizeDamageDealtMultiplierTo: enemyId hostilesInCombat: hostiles at: seconds [
	self updateOstracizeMarkForHostiles: hostiles at: seconds.
	^ (mechanic = #ostracize
		and: [ markedEnemyIdentifier notNil
				and: [ markedEnemyIdentifier ~= enemyId and: [ hostiles includes: enemyId ] ] ])
		ifTrue: [ 1 + (parameters at: #unmarkedEnemyOutgoingDamageAmplification) ]
		ifFalse: [ 1 ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> ostracizeDamageTakenMultiplierFrom: enemyId hostilesInCombat: hostiles at: seconds [
	self updateOstracizeMarkForHostiles: hostiles at: seconds.
	^ (mechanic = #ostracize
		and: [ markedEnemyIdentifier notNil and: [ markedEnemyIdentifier = enemyId ] ])
		ifTrue: [ 1 + (parameters at: #markedEnemyIncomingDamageAmplification) ]
		ifFalse: [ 1 ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> overTheTopMeleeDamageBonusAt: seconds [
	self advanceTo: seconds.
	^ (mechanic = #overTheTop
		and: [ buffUntil notNil and: [ seconds < buffUntil ] ])
		ifTrue: [ parameters at: #meleeDamage ]
		ifFalse: [ 0 ]
]

{ #category : 'private' }
CIGearTalentEncounter >> overclockAppliesTo: recipient distanceFromDeployedGadgetMetres: distance [
	"Distance is from the wearer's deployed Gadget. Nil means there is no deployment."

	^ mechanic = #overclock
		and: [ (#(self ally) includes: recipient)
				and: [ distance notNil
						and: [ distance >= 0 and: [ distance <= (parameters at: #radiusMetres) ] ] ] ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> overclockCooldownsAfterTickFor: recipient distanceFromDeployedGadgetMetres: distance remainingGadgetCooldowns: remaining [
	"Apply one second's extra reduction to the recipient's remaining Gadget cooldowns."

	| result reduction |
	result := remaining copy.
	(self overclockAppliesTo: recipient distanceFromDeployedGadgetMetres: distance)
		ifFalse: [ ^ result ].
	reduction := parameters at: #cooldownReductionPerSecond.
	remaining
		keysAndValuesDo: [ :gadget :duration | duration > 0 ifTrue: [ result at: gadget put: (duration - reduction max: 0) ] ].
	^ result
]

{ #category : 'accessing' }
CIGearTalentEncounter >> overclockReloadSpeedBonusFor: recipient distanceFromDeployedGadgetMetres: distance [
	^ (self
		overclockAppliesTo: recipient
		distanceFromDeployedGadgetMetres: distance)
		ifTrue: [ parameters at: #reloadSpeedBonus ]
		ifFalse: [ 0 ]
]

{ #category : 'private' }
CIGearTalentEncounter >> overwatchActiveAtCurrentTime [
	^ overwatchPrimed
		or: [ coverState = #inCover
				and: [ lastTime - coverSince >= (parameters at: #coverSeconds) ] ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> packInstinctsBonusesFor: recipient [
	(mechanic = #packInstincts
		and: [ packInstinctsLastHitDistance notNil and: [ #(self ally) includes: recipient ] ])
		ifFalse: [ ^ Dictionary new ].
	packInstinctsLastHitDistance < (parameters at: #closeDistanceMetres) last
		ifTrue: [ ^ {#criticalHitDamage -> (parameters at: #closeCriticalHitDamage)}
				asDictionary ].
	packInstinctsLastHitDistance < (parameters at: #farDistanceMetres)
		ifTrue: [ ^ {#criticalHitChance -> (parameters at: #midCriticalHitChance).
				#criticalHitDamage -> (parameters at: #midCriticalHitDamage)} asDictionary ].
	^ {#criticalHitChance -> (parameters at: #farCriticalHitChance)} asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> parkourEffectsOnCompletedMove: move drawnWeapon: weaponIdentifier [
	| effects |
	(mechanic = #parkour and: [ (parameters at: #triggers) includes: move ])
		ifFalse: [ ^ Dictionary new ].
	effects := {#bonusArmorFraction -> (parameters at: #bonusArmor).
			#durationSeconds -> (parameters at: #durationSeconds)} asDictionary.
	weaponIdentifier
		ifNotNil: [ effects
				at: #reloadWeaponIdentifier put: weaponIdentifier copy;
				at: #reloadViaParkour put: true ].
	^ effects
]

{ #category : 'combat' }
CIGearTalentEncounter >> protectedReloadBonusArmorRangeFor: recipient reloading: reloading wearerArmor: wearerArmor armorCoreCount: coreCount [
	"Answer an exact amount as equal bounds, or the documented range when no per-core amount is specified."

	| range perCore amount |
	(mechanic = #protectedReload
		and: [ reloading and: [ #(self ally) includes: recipient ] ])
		ifFalse: [ ^ #(0 0) ].
	(wearerArmor isNumber and: [ wearerArmor >= 0 ])
		ifFalse: [ self error: 'Invalid wearer armor' ].
	recipient = #self
		ifTrue: [ amount := wearerArmor * (parameters at: #selfBonusArmorFraction).
			^ {amount.
				amount} ].
	(coreCount isInteger and: [ coreCount between: 0 and: 6 ])
		ifFalse: [ self error: 'Invalid Armor core count' ].
	range := parameters at: #allyBonusArmorFractionRange.
	perCore := parameters at: #allyBonusArmorFractionPerCore ifAbsent: [ nil ].
	coreCount = 0 ifTrue: [ ^ #(0 0) ].
	coreCount = 6
		ifTrue: [ amount := wearerArmor * range last.
			^ {amount.
				amount} ].
	perCore
		ifNotNil: [ amount := wearerArmor * (perCore * coreCount min: range last).
			^ {amount.
				amount} ].
	^ range collect: [ :fraction | wearerArmor * fraction ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> reassignedAmmoOnEnemyKillForSidearm: sidearmId choosingSpecialAmmo: chooseAmmo at: seconds [
	| ammo |
	self advanceTo: seconds.
	(mechanic = #reassigned and: [ sidearmId notNil ])
		ifFalse: [ ^ Dictionary new ].
	(cooldownUntil notNil and: [ seconds < cooldownUntil ])
		ifTrue: [ ^ Dictionary new ].
	ammo := chooseAmmo value.
	ammo ifNil: [ ^ Dictionary new ].
	self beginCooldownAt: seconds.
	^ {#sidearmIdentifier -> sidearmId copy.
		#specialAmmoIdentifier -> ammo copy.
		#rounds -> (parameters at: #specialAmmoRounds)} asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordAblativeArmorBreakFor: recipient wearerArmor: armor at: seconds [
	self advanceTo: seconds.
	(mechanic = #ablativeNanoPlating and: [ recipient notNil ])
		ifFalse: [ ^ Dictionary new ].
	(armor isNumber and: [ armor >= 0 ])
		ifFalse: [ self error: 'Invalid wearer Armor' ].
	seconds < (ablativeReadyAtByRecipient at: recipient ifAbsent: [ 0 ])
		ifTrue: [ ^ Dictionary new ].
	ablativeReadyAtByRecipient
		at: recipient copy
		put: seconds + (parameters at: #cooldownPerAllySeconds).
	^ {#recipient -> recipient copy.
		#bonusArmor -> (armor * (parameters at: #bonusArmorFractionOfWearerArmor)).
		#durationSeconds -> (parameters at: #durationSeconds)} asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordAblativeEnemyKillWithSpecializationWeapon: specialization at: seconds [
	self advanceTo: seconds.
	(mechanic = #ablativeNanoPlating and: [ specialization ])
		ifTrue: [ ablativeReadyAtByRecipient removeAll ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordAdrenalineRushEnemy: enemyId distanceMetres: distance at: seconds [
	| lastActivation |
	self advanceTo: seconds.
	(mechanic = #adrenalineRush
		and: [ enemyId notNil
				and: [ distance isNumber
						and: [ distance between: 0 and: (parameters at: #radiusMetres) ] ] ])
		ifFalse: [ ^ false ].
	lastActivation := adrenalineRushByEnemy at: enemyId ifAbsent: [ nil ].
	(lastActivation notNil
		and: [ seconds < (lastActivation + (parameters at: #cooldownSeconds)) ])
		ifTrue: [ ^ false ].
	self adrenalineRushActiveStackCount >= (parameters at: #maximumStacks)
		ifTrue: [ ^ false ].
	adrenalineRushByEnemy at: enemyId copy put: seconds.
	^ true
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordArmorKitUseAtGadgetTier: tier at: seconds [
	| effects |
	self advanceTo: seconds.
	mechanic = #energize ifFalse: [ ^ Dictionary new ].
	effects := energizeRule
			effectsOnArmorKitUseAtGadgetTier: tier
			secondsSinceLastActivation: (energizeLastActivation ifNotNil: [ seconds - energizeLastActivation ]).
	(effects isNil or: [ effects isEmpty ]) ifTrue: [ ^ effects ].
	energizeLastActivation := seconds.
	(effects includesKey: #gadgetTierBonusSeconds)
		ifTrue: [ buffUntil := seconds + (effects at: #gadgetTierBonusSeconds) ].
	^ effects
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordBloodsuckerEnemyKillAt: seconds [
	| activeStacks |
	self advanceTo: seconds.
	mechanic = #bloodsucker ifFalse: [ ^ self ].
	activeStacks := (buffUntil notNil and: [ seconds < buffUntil ])
			ifTrue: [ bloodsuckerStacks ]
			ifFalse: [ 0 ].
	bloodsuckerStacks := activeStacks + 1 min: (parameters at: #maximumStacks).
	buffUntil := seconds + (parameters at: #durationSeconds)
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordChemicalAgentKillWithStatuses: statuses at: seconds [
	self advanceTo: seconds.
	(mechanic = #chemicalAgent
		and: [ chemicalAgentStacks = (parameters at: #maximumStacks)
				and: [ self chemicalAgentIncludesStatusFrom: statuses ] ])
		ifFalse: [ ^ Dictionary new ].
	buffUntil := seconds + (parameters at: #reactantDurationSeconds).
	^ {#bonusArmor -> (parameters at: #reactantBonusArmor).
		#durationSeconds -> (parameters at: #reactantDurationSeconds)} asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordChemicalAgentSecondAt: seconds enemiesAtDistancesWithStatuses: enemies wearerStatuses: wearerStatuses [
	| wearerAffected nearby gain |
	self advanceTo: seconds.
	mechanic = #chemicalAgent ifFalse: [ ^ 0 ].
	(chemicalAgentLastTick notNil and: [ seconds < (chemicalAgentLastTick + 1) ])
		ifTrue: [ ^ chemicalAgentStacks ].
	chemicalAgentLastTick := seconds.
	wearerAffected := self chemicalAgentIncludesStatusFrom: wearerStatuses.
	nearby := enemies
			select: [ :enemy | enemy first between: 0 and: (parameters at: #enemyRadiusMetres) ].
	gain := (nearby
			count: [ :enemy | self chemicalAgentIncludesStatusFrom: enemy second ])
			* (parameters at: #stacksPerEnemyPerSecond).
	wearerAffected
		ifTrue: [ gain := gain + (parameters at: #stacksWhileAffectedPerSecond) ].
	gain > 0
		ifTrue: [ chemicalAgentDecaySince := nil.
			chemicalAgentStacks := chemicalAgentStacks + gain
					min: (parameters at: #maximumStacks).
			^ chemicalAgentStacks ].
	nearby isEmpty
		ifFalse: [ chemicalAgentDecaySince := nil.
			^ chemicalAgentStacks ].
	chemicalAgentDecaySince ifNil: [ chemicalAgentDecaySince := seconds ].
	seconds >= (chemicalAgentDecaySince + (parameters at: #decayDelaySeconds))
		ifTrue: [ chemicalAgentStacks := chemicalAgentStacks
					- (parameters at: #decayStacksPerSecond) max: 0 ].
	^ chemicalAgentStacks
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordClutchEnemyKillWithRedCoreCount: coreCount at: seconds [
	| duration |
	self advanceTo: seconds.
	mechanic = #clutch ifFalse: [ ^ self ].
	(coreCount isInteger and: [ coreCount between: 0 and: 6 ])
		ifFalse: [ self error: 'Invalid red core count' ].
	duration := (parameters at: #baseDurationSeconds)
			+ (coreCount * (parameters at: #secondsPerRedCore))
			min: (parameters at: #maximumDurationSeconds).
	buffUntil := seconds + duration
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordConcussionEnemyWeaponHitHeadshot: headshot killed: killed weaponClass: weaponClass at: seconds [
	| duration |
	self advanceTo: seconds.
	(mechanic = #concussion and: [ headshot ]) ifFalse: [ ^ self ].
	duration := parameters
			at: (weaponClass = #marksmanRifle
					ifTrue: [ #marksmanHeadshotDurationSeconds ]
					ifFalse: [ #headshotDurationSeconds ]).
	buffUntil := seconds + duration.
	killed
		ifTrue: [ concussionKillBonusUntil := seconds
					+ (parameters at: #headshotKillDurationSeconds) ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordEfficientArmorKitUseWithRoll: roll at: seconds [
	| armed |
	self advanceTo: seconds.
	(roll isNumber and: [ roll >= 0 and: [ roll < 1 ] ])
		ifFalse: [ self error: 'Invalid Armor Kit roll' ].
	armed := mechanic = #efficient
			and: [ cooldownUntil notNil and: [ seconds >= cooldownUntil ] ].
	^ {#retainsArmorKit
			-> (armed and: [ roll < (parameters at: #kitRetentionChance) ]).
		#specializationArmorKitBonusMultiplier
			-> (armed
					ifTrue: [ 1 + (parameters at: #specializationArmorKitBonusIncrease) ]
					ifFalse: [ 1 ])} asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordEfficientEquipped: equipped at: seconds [
	self advanceTo: seconds.
	mechanic = #efficient ifFalse: [ ^ self ].
	equipped
		ifTrue: [ cooldownUntil
				ifNil: [ cooldownUntil := seconds + (parameters at: #armingSeconds) ] ]
		ifFalse: [ cooldownUntil := nil ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordEmpathicResolveRepairTo: recipientId role: role utility: utility at: seconds [
	| bounds |
	self advanceTo: seconds.
	(mechanic = #empathicResolve
		and: [ recipientId notNil and: [ #(self ally) includes: role ] ])
		ifFalse: [ ^ false ].
	(utility isInteger and: [ utility between: 0 and: 6 ])
		ifFalse: [ self error: 'Invalid Utility tier' ].
	bounds := parameters
			at: (role = #self
					ifTrue: [ #selfDamageBonusRange ]
					ifFalse: [ #allyDamageBonusRange ]).
	utility = 0
		ifTrue: [ bounds := {bounds first.
					bounds first} ].
	utility = 6
		ifTrue: [ bounds := {bounds last.
					bounds last} ].
	empathicResolveByRecipient
		at: recipientId copy
		put: seconds + (parameters at: #durationSeconds) -> bounds.
	^ true
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordEnemyShotCritical: isCritical at: seconds [
	self advanceTo: seconds.
	(mechanic = #obliterate and: [ isCritical ])
		ifTrue: [ criticalExpiries size < (parameters at: #maxStacks)
				ifTrue: [ criticalExpiries add: seconds + (parameters at: #durationSeconds) ] ].
	mechanic = #combinedArms
		ifTrue: [ buffUntil := seconds + (parameters at: #durationSeconds) ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordEscapePlanEvent: event at: seconds [
	self advanceTo: seconds.
	(mechanic = #escapePlan
		and: [ (parameters includesKey: #flatMovementSpeedBonus) not ])
		ifFalse: [ ^ self ].
	event = #vault
		ifTrue: [ escapePlanVaultUntil := seconds + (parameters at: #vaultBonusSeconds) ].
	event = #statusApplied
		ifTrue: [ escapePlanStatusUntil := seconds + (parameters at: #statusAppliedBonusSeconds) ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordExplosiveDeliveryLanding: deploymentId variant: variant thrown: thrown at: seconds [
	self advanceTo: seconds.
	(mechanic = #explosiveDelivery
		and: [ thrown
				and: [ deploymentId notNil and: [ self explosiveDeliveryAllows: variant ] ] ])
		ifFalse: [ ^ false ].
	(explosiveDeliveryNextByDeployment includesKey: deploymentId)
		ifTrue: [ ^ false ].
	explosiveDeliveryNextByDeployment
		at: deploymentId copy
		put: seconds + (parameters at: #initialDelaySeconds).
	^ true
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordFocusAiming: aiming scopedAtMagnification: magnification at: seconds [
	self advanceTo: seconds.
	mechanic = #focus ifFalse: [ ^ false ].
	(aiming
		and: [ magnification isNumber
				and: [ magnification >= (parameters at: #minimumMagnification) ] ])
		ifFalse: [ focusAimSince := nil.
			^ false ].
	focusAimSince ifNil: [ focusAimSince := seconds ].
	^ true
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordGadgetDamageToEnemy: enemyIdentifier at: seconds [
	self advanceTo: seconds.
	mechanic = #spark
		ifTrue: [ (enemyIdentifier notNil and: [ buffUntil isNil or: [ seconds >= buffUntil ] ])
				ifTrue: [ buffUntil := seconds + (parameters at: #durationSeconds) ].
			^ self ].
	mechanic = #tagTeam ifFalse: [ ^ self ].
	(cooldownUntil isNil or: [ seconds >= cooldownUntil ])
		ifTrue: [ markedEnemyIdentifier := enemyIdentifier copy ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordGadgetDeployment: deploymentIdentifier variant: aVariant at: seconds [
	"Register an owned Gadget deployment. The identifier refers to this deployment instance."

	| family eligible |
	self advanceTo: seconds.
	mechanic = #tamperProof ifFalse: [ ^ self ].
	family := aVariant familyName.
	eligible := (#('Hive' 'Turret') includes: family)
			or: [ (family = 'Pulse' and: [ aVariant name = 'Remote' ])
					or: [ family = 'Decoy' and: [ parameters at: #allowsDecoy ] ] ].
	eligible
		ifTrue: [ tamperProofReadyAt
				at: deploymentIdentifier
				ifAbsentPut: [ seconds + (parameters at: #armSeconds) ] ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordGadgetDeploymentEnded: deploymentIdentifier at: seconds [
	self advanceTo: seconds.
	mechanic = #tamperProof
		ifTrue: [ tamperProofReadyAt removeKey: deploymentIdentifier ifAbsent: [  ] ].
	mechanic = #explosiveDelivery
		ifTrue: [ explosiveDeliveryNextByDeployment
				removeKey: deploymentIdentifier
				ifAbsent: [  ] ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordGadgetKillAt: seconds [
	self advanceTo: seconds.
	mechanic = #techSupport
		ifTrue: [ buffUntil := seconds + (parameters at: #durationSeconds) ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordGadgetKillAt: seconds roll: roll remainingGadgetCooldowns: remaining [
	"Roll is a caller-supplied fraction in [0, 1). Remaining cooldowns are in seconds."

	| result |
	self advanceTo: seconds.
	result := remaining copy.
	mechanic = #skilled ifFalse: [ ^ result ].
	(roll isNumber and: [ roll >= 0 and: [ roll < 1 ] ])
		ifFalse: [ self error: 'Gadget cooldown reset roll must be in [0, 1)' ].
	roll < (parameters at: #gadgetCooldownResetChance) ifFalse: [ ^ result ].
	(remaining values anySatisfy: [ :duration | duration > 0 ])
		ifFalse: [ bankedGadgetReset := true.
			^ result ].
	remaining
		keysAndValuesDo: [ :gadget :duration | duration > 0 ifTrue: [ result at: gadget put: 0 ] ].
	^ result
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordGalvanizeStatus: statusId appliedToEnemy: enemyId wearerArmor: wearerArmor allyDistancesMetres: allyDistances at: seconds [
	| radius allies |
	self advanceTo: seconds.
	(mechanic = #galvanize
		and: [ enemyId notNil and: [ (parameters at: #eligibleStatuses) includes: statusId ] ])
		ifFalse: [ ^ Dictionary new ].
	(wearerArmor isNumber and: [ wearerArmor >= 0 ])
		ifFalse: [ self error: 'Invalid wearer armor' ].
	((parameters includesKey: #cooldownSeconds)
		and: [ (self beginCooldownAt: seconds) not ]) ifTrue: [ ^ Dictionary new ].
	radius := parameters at: #allyRadiusFromEnemyMetres.
	allies := allyDistances keys
			select: [ :ally | 
				| distance |
				distance := allyDistances at: ally.
				distance isNumber and: [ distance between: 0 and: radius ] ].
	^ {#bonusArmor
			-> (wearerArmor * (parameters at: #bonusArmorFractionOfWearerArmor)).
		#durationSeconds -> (parameters at: #durationSeconds).
		#includesWearer -> (parameters at: #includesWearer).
		#allyIdentifiers -> allies} asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordHarrierPrideEvent: event [
	(mechanic = #harrierPride
		and: [ harrierRed + harrierBlue < (parameters at: #combinedStackThreshold) ])
		ifFalse: [ ^ self ].
	event = #enemyKill ifTrue: [ harrierRed := harrierRed + 1 ].
	event = #enemyHit
		ifTrue: [ harrierHitsDealt := harrierHitsDealt + 1.
			harrierHitsDealt = (parameters at: #enemyHitsForRedStack)
				ifTrue: [ harrierRed := harrierRed + 1.
					harrierHitsDealt := 0 ] ].
	event = #hitTaken
		ifTrue: [ harrierHitsTaken := harrierHitsTaken + 1.
			harrierHitsTaken = (parameters at: #hitsTakenForBlueStack)
				ifTrue: [ harrierBlue := harrierBlue + 1.
					harrierHitsTaken := 0 ] ].
	harrierRed + harrierBlue = (parameters at: #combinedStackThreshold)
		ifTrue: [ harrierThresholdBonuses := {#thresholdWeaponDamage
						-> (harrierBlue * (parameters at: #thresholdWeaponDamagePerBlueStack)).
					#thresholdDamageResistance
						-> (harrierRed * (parameters at: #thresholdDamageResistancePerRedStack))}
					asDictionary ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordHarrierPrideStacksCleared [
	(mechanic = #harrierPride
		and: [ harrierRed + harrierBlue = (parameters at: #combinedStackThreshold) ])
		ifFalse: [ ^ false ].
	harrierRed := 0.
	harrierBlue := 0.
	^ true
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordHeadhunterEnemyKillWithHeadshot: headshot damage: killingBlowDamage at: seconds [
	self advanceTo: seconds.
	(mechanic = #headhunter and: [ headshot ]) ifFalse: [ ^ self ].
	(killingBlowDamage isNumber and: [ killingBlowDamage >= 0 ])
		ifFalse: [ self error: 'Invalid killing blow damage' ].
	headhunterPendingDamage := killingBlowDamage
			* (parameters at: #killingBlowDamageMultiplier).
	buffUntil := seconds + (parameters at: #windowSeconds)
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordIntimidateBonusArmorPresent: hasBonusArmor at: seconds [
	self advanceTo: seconds.
	mechanic = #intimidate ifFalse: [ ^ self ].
	hasBonusArmor
		ifTrue: [ intimidateBonusArmorSince ifNil: [ intimidateBonusArmorSince := seconds ] ]
		ifFalse: [ intimidateBonusArmorSince := nil ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordKineticMomentumStackFrom: gadgetId state: state inCombat: inCombat at: seconds [
	"Observe one stack opportunity or the start of a Gadget cooldown."

	self advanceTo: seconds.
	(mechanic = #kineticMomentum and: [ gadgetId notNil ]) ifFalse: [ ^ false ].
	state = #cooldown
		ifTrue: [ kineticStacksByGadget removeKey: gadgetId ifAbsent: [  ].
			^ false ].
	(inCombat and: [ #(active ready) includes: state ]) ifFalse: [ ^ false ].
	(self kineticMomentumStacksFor: gadgetId)
		>= (parameters at: #maximumStacksPerGadget) ifTrue: [ ^ false ].
	kineticStacksByGadget
		at: gadgetId copy
		put: (self kineticMomentumStacksFor: gadgetId) + 1.
	^ true
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordLeadershipCoverMoveCompleted: completed nearestEnemyDistanceMetres: distance wearerArmor: wearerArmor at: seconds [
	| nearEnemy bonusArmor |
	self advanceTo: seconds.
	(mechanic = #leadership and: [ completed ]) ifFalse: [ ^ Dictionary new ].
	(wearerArmor isNumber and: [ wearerArmor >= 0 ])
		ifFalse: [ self error: 'Invalid wearer armor' ].
	(distance isNil or: [ distance isNumber and: [ distance >= 0 ] ])
		ifFalse: [ self error: 'Invalid enemy distance' ].
	(self beginCooldownAt: seconds) ifFalse: [ ^ Dictionary new ].
	nearEnemy := distance notNil
			and: [ distance <= (parameters at: #enemyRadiusAtDestinationMetres) ].
	bonusArmor := wearerArmor * (parameters at: #bonusArmorFractionOfWearerArmor).
	nearEnemy
		ifTrue: [ bonusArmor := bonusArmor * (parameters at: #nearEnemyMultiplier) ].
	^ {#bonusArmor -> bonusArmor.
		#durationSeconds -> (parameters at: #durationSeconds).
		#includesWearer -> (parameters at: #includesWearer).
		#includesAllAllies -> (parameters at: #includesAllAllies)} asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordNamedGearStationary: stationary at: seconds [
	self advanceTo: seconds.
	mechanic = #standYourGround
		ifTrue: [ stationary
				ifTrue: [ movementStationarySince
						ifNil: [ sawyerBaseStacks := self sawyerActiveStacks.
							movementStationarySince := seconds.
							sawyerMovingSince := nil ] ]
				ifFalse: [ movementStationarySince
						ifNotNil: [ sawyerBaseStacks := self sawyerActiveStacks.
							movementStationarySince := nil.
							sawyerMovingSince := seconds ] ] ].
	(mechanic = #escapePlan
		and: [ (parameters includesKey: #flatMovementSpeedBonus) not ])
		ifTrue: [ stationary
				ifTrue: [ movementStationarySince
						ifNil: [ movementStationarySince := seconds.
							escapePlanStationaryBonusAt := seconds
									+ (parameters at: #stationaryActivationSeconds) ] ]
				ifFalse: [ movementStationarySince := nil.
					(escapePlanStationaryBonusAt notNil
						and: [ seconds < escapePlanStationaryBonusAt ])
						ifTrue: [ escapePlanStationaryBonusAt := nil ] ] ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordOpportunisticEnemyHit: enemyId weaponClass: weaponClass at: seconds [
	self advanceTo: seconds.
	(mechanic = #opportunistic
		and: [ enemyId notNil and: [ (parameters at: #weaponClasses) includes: weaponClass ] ])
		ifFalse: [ ^ false ].
	opportunisticExpiryByEnemy
		at: enemyId copy
		put: seconds + (parameters at: #durationSeconds).
	^ true
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordOstracizeEnemyShot: targetId hostilesInCombat: hostiles at: seconds [
	self updateOstracizeMarkForHostiles: hostiles at: seconds.
	(mechanic = #ostracize
		and: [ markedEnemyIdentifier isNil
				and: [ hostiles size > 1
						and: [ targetId notNil and: [ hostiles includes: targetId ] ] ] ])
		ifFalse: [ ^ false ].
	markedEnemyIdentifier := targetId copy.
	buffUntil := seconds + (parameters at: #markDurationSeconds).
	^ true
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordOverTheTopEvent: kind at: seconds [
	self advanceTo: seconds.
	mechanic = #overTheTop ifFalse: [ ^ false ].
	(buffUntil notNil and: [ seconds < buffUntil ]) ifTrue: [ ^ false ].
	(cooldownUntil notNil and: [ seconds < cooldownUntil ])
		ifTrue: [ ((parameters at: #cooldownEndTriggers) includes: kind)
				ifTrue: [ cooldownUntil := nil ].
			^ false ].
	((parameters at: #activationTriggers) includes: kind) ifFalse: [ ^ false ].
	buffUntil := seconds + (parameters at: #durationSeconds).
	cooldownUntil := buffUntil + (parameters at: #cooldownSeconds).
	^ true
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordPackInstinctsEnemyHitAtDistanceMetres: distance at: seconds [
	self advanceTo: seconds.
	mechanic = #packInstincts ifFalse: [ ^ self ].
	(distance isNumber and: [ distance >= 0 ])
		ifFalse: [ self error: 'Invalid enemy distance' ].
	packInstinctsLastHitDistance := distance
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordProtectorShieldDamage: damage wearerArmor: wearerArmor at: seconds [
	self advanceTo: seconds.
	mechanic = #protector ifFalse: [ ^ Dictionary new ].
	(damage isNumber and: [ damage >= 0 ])
		ifFalse: [ self error: 'Invalid Shield damage' ].
	damage = 0 ifTrue: [ ^ Dictionary new ].
	(wearerArmor isNumber and: [ wearerArmor >= 0 ])
		ifFalse: [ self error: 'Invalid wearer armor' ].
	(self beginCooldownAt: seconds) ifFalse: [ ^ Dictionary new ].
	^ {#selfBonusArmor -> (wearerArmor * (parameters at: #selfBonusArmorFraction)).
		#otherAllyBonusArmor
			-> (wearerArmor * (parameters at: #allyBonusArmorFraction)).
		#durationSeconds -> (parameters at: #durationSeconds)} asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordShockAndAweStatusAppliedToEnemy: enemyId at: seconds [
	self advanceTo: seconds.
	(mechanic = #shockAndAwe and: [ enemyId notNil ])
		ifTrue: [ buffUntil := seconds + (parameters at: #durationSeconds) ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordSmokeScreenWearerArmorBreakAt: seconds [
	| effects |
	self advanceTo: seconds.
	(mechanic = #smokeScreen and: [ self beginCooldownAt: seconds ])
		ifFalse: [ ^ Dictionary new ].
	effects := {#effect -> (parameters at: #effect).
			#placement -> (parameters at: #placement).
			#durationSeconds -> (parameters at: #concealmentDurationSeconds)}
			asDictionary.
	(parameters includesKey: #pulseResistance)
		ifTrue: [ effects at: #pulseResistance put: (parameters at: #pulseResistance).
			effects at: #hideNameplate put: true ]
		ifFalse: [ effects at: #concealsFrom put: (parameters at: #concealsFrom) ].
	^ effects
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordUnstoppableForceEnemyKillWithGrenade: grenadeKill at: seconds [
	| current added |
	self advanceTo: seconds.
	mechanic = #unstoppableForce ifFalse: [ ^ self ].
	current := (buffUntil notNil and: [ seconds < buffUntil ])
			ifTrue: [ unstoppableForceStacks ]
			ifFalse: [ 0 ].
	added := grenadeKill
			ifTrue: [ parameters at: #stacksPerGrenadeKill ]
			ifFalse: [ 1 ].
	unstoppableForceStacks := current + added min: (parameters at: #maximumStacks).
	buffUntil := seconds + (parameters at: #durationSeconds)
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordVanguardDeploymentOf: gadgetVariant wearerArmor: wearerArmor at: seconds [
	self advanceTo: seconds.
	(mechanic = #vanguard
		and: [ gadgetVariant notNil and: [ gadgetVariant familyName = 'Shield' ] ])
		ifFalse: [ ^ Dictionary new ].
	(wearerArmor isNumber and: [ wearerArmor >= 0 ])
		ifFalse: [ self error: 'Invalid wearer armor' ].
	(self beginCooldownAt: seconds) ifFalse: [ ^ Dictionary new ].
	^ {#shieldInvulnerabilitySeconds
			-> (parameters at: #shieldInvulnerabilitySeconds).
		#bonusArmor
			-> (wearerArmor * (parameters at: #bonusArmorFractionOfWearerArmor)).
		#bonusArmorDurationSeconds -> (parameters at: #bonusArmorDurationSeconds).
		#recipients -> (parameters at: #recipients)} asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordVersatileSwapFrom: previousId slot: previousSlot to: nextId slot: nextSlot weaponClass: weaponClass at: seconds [
	| readyAt |
	self advanceTo: seconds.
	(mechanic = #versatile
		and: [ previousId notNil and: [ nextId notNil and: [ previousId ~= nextId ] ] ])
		ifFalse: [ ^ false ].
	versatileWeaponIdentifier := nil.
	buffUntil := nil.
	((#(primary secondary) includes: previousSlot)
		and: [ (#(primary secondary) includes: nextSlot) and: [ previousSlot ~= nextSlot ] ])
		ifFalse: [ ^ false ].
	(#(closeWeaponClasses midWeaponClasses farWeaponClasses)
		anySatisfy: [ :key | (parameters at: key) includes: weaponClass ])
		ifFalse: [ ^ false ].
	readyAt := versatileReadyAtByWeaponClass at: weaponClass ifAbsent: [ 0 ].
	seconds < readyAt ifTrue: [ ^ false ].
	versatileReadyAtByWeaponClass
		at: weaponClass
		put: seconds + (parameters at: #cooldownPerWeaponTypeSeconds).
	versatileWeaponIdentifier := nextId copy.
	versatileWeaponClass := weaponClass.
	buffUntil := seconds + (parameters at: #durationSeconds).
	^ true
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordViciousCycleDamageTaken: damage at: seconds [
	self advanceTo: seconds.
	mechanic = #viciousCycle ifFalse: [ ^ Dictionary new ].
	(damage isNumber and: [ damage >= 0 ])
		ifFalse: [ self error: 'Invalid damage taken' ].
	damage = 0 ifTrue: [ ^ Dictionary new ].
	viciousCycleStacks < (parameters at: #maximumStacks)
		ifTrue: [ viciousCycleStacks := viciousCycleStacks + 1.
			^ Dictionary new ].
	viciousCycleStacks := 0.
	^ {#purgesStatusEffects -> (parameters at: #purgesStatusEffects).
		#healingCloudMaxArmorFraction
			-> (parameters at: #healingCloudMaxArmorFraction).
		#healingCloudDurationSeconds -> (parameters at: #healingCloudDurationSeconds).
		#healingCloudRecipients -> (parameters at: #healingCloudRecipients)}
		asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordVigilanceDamageTaken: damage at: seconds [
	self advanceTo: seconds.
	mechanic = #vigilance ifFalse: [ ^ self ].
	(damage isNumber and: [ damage >= 0 ])
		ifFalse: [ self error: 'Invalid damage taken' ].
	damage > 0
		ifTrue: [ cooldownUntil := seconds + (parameters at: #suppressionSeconds) ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordWeaponDamageToEnemy: enemyIdentifier at: seconds remainingGadgetCooldowns: remaining [
	| result reduction |
	self advanceTo: seconds.
	result := remaining copy.
	(mechanic = #tagTeam
		and: [ markedEnemyIdentifier notNil and: [ markedEnemyIdentifier = enemyIdentifier ] ])
		ifFalse: [ ^ result ].
	(remaining values anySatisfy: [ :duration | duration > 0 ])
		ifFalse: [ ^ result ].
	(self beginCooldownAt: seconds) ifFalse: [ ^ result ].
	markedEnemyIdentifier := nil.
	reduction := parameters at: #cooldownReductionSeconds.
	remaining
		keysAndValuesDo: [ :gadget :duration | result at: gadget put: (duration - reduction max: 0) ].
	^ result
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordWeaponSwapFrom: previousWeaponId to: nextWeaponId at: seconds [
	self advanceTo: seconds.
	(mechanic = #gunslinger
		and: [ previousWeaponId notNil
				and: [ nextWeaponId notNil and: [ previousWeaponId ~= nextWeaponId ] ] ])
		ifFalse: [ ^ false ].
	(cooldownUntil notNil and: [ seconds < cooldownUntil ]) ifTrue: [ ^ false ].
	(buffUntil notNil and: [ seconds < buffUntil ])
		ifTrue: [ buffUntil := nil.
			cooldownUntil := seconds + (parameters at: #suppressionSeconds).
			^ false ].
	buffUntil := seconds + (parameters at: #durationSeconds).
	^ true
]

{ #category : 'combat' }
CIGearTalentEncounter >> recordWickedStatusAppliedAt: seconds [
	self advanceTo: seconds.
	mechanic = #wicked
		ifTrue: [ buffUntil := seconds + (parameters at: #durationSeconds) ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> safeguardGadgetRepairBonusAtArmorFraction: armorFraction [
	^ (mechanic = #safeguard and: [ armorFraction = 1 ])
		ifTrue: [ parameters at: #totalGadgetRepairIncrease ]
		ifFalse: [ 0 ]
]

{ #category : 'private' }
CIGearTalentEncounter >> sawyerActiveStacks [
	| added |
	movementStationarySince
		ifNotNil: [ added := ((lastTime - movementStationarySince)
					/ (parameters at: #stackIntervalSeconds)) floor.
			^ sawyerBaseStacks + added min: (parameters at: #maximumStacks) ].
	^ (sawyerMovingSince notNil
		and: [ lastTime
				< (sawyerMovingSince + (parameters at: #stackClearDelayAfterMovingSeconds)) ])
		ifTrue: [ sawyerBaseStacks ]
		ifFalse: [ 0 ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> sawyerPreventsExplosionStaggerFromMorozovaMortar: mortar [
	^ mechanic = #standYourGround
		and: [ (parameters at: #preventsExplosionStagger)
				and: [ mortar not or: [ parameters at: #ignoresMorozovaMortars ] ] ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> shockAndAweGadgetRepairBonusAt: seconds [
	self advanceTo: seconds.
	^ (mechanic = #shockAndAwe
		and: [ buffUntil notNil and: [ seconds < buffUntil ] ])
		ifTrue: [ parameters at: #totalGadgetRepair ]
		ifFalse: [ 0 ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> slottedBonuses [
	| minors |
	mechanic = #slotted ifFalse: [ ^ Dictionary new ].
	minors := slottedMinorIdentifiers ifNil: [ #() ].
	^ {#criticalHitDamage
			-> ((minors
					count: [ :id | #('criticalHitChance' 'criticalHitDamage' 'weaponHandling') includes: id ])
					* (parameters at: #redCriticalHitDamage)).
		#gadgetEfficiency
			-> ((minors
					count: [ :id | #('skillDamage' 'skillHaste' 'statusEffects') includes: id ])
					* (parameters at: #yellowGadgetEfficiency)).
		#armorRegeneration
			-> ((minors
					count: [ :id | #('armorRegeneration' 'explosiveResistance' 'hazardProtection') includes: id ])
					* (parameters at: #blueArmorRegeneration))} asDictionary
]

{ #category : 'initialization' }
CIGearTalentEncounter >> slottedMinorIdentifiers: identifiers [
	slottedMinorIdentifiers := identifiers copy
]

{ #category : 'combat' }
CIGearTalentEncounter >> spotterWeaponAndGadgetDamageMultiplierAgainstPulsed: pulsed [
	^ (mechanic = #spotter and: [ pulsed ])
		ifTrue: [ 1 + (parameters at: #totalWeaponDamageAmplification) ]
		ifFalse: [ 1 ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> spreadStatus: application targetsAtDistances: distanceByTarget at: seconds [
	| result radius |
	self advanceTo: seconds.
	mechanic = #creepingDeath ifFalse: [ ^ #() ].
	radius := parameters at: #statusSpreadRadiusMetres.
	result := OrderedCollection new.
	distanceByTarget
		keysAndValuesDo: [ :target :distance | 
			(distance isNumber and: [ distance >= 0 ])
				ifFalse: [ self error: 'Invalid target distance' ].
			(target ~= application targetIdentifier and: [ distance <= radius ])
				ifTrue: [ result
						add: (application durationSeconds
								ifNil: [ CICombatStatusApplication status: application statusIdentifier target: target ]
								ifNotNil: [ :duration | 
									CICombatStatusApplication
										status: application statusIdentifier
										target: target
										durationSeconds: duration ]) ] ].
	(self beginCooldownAt: seconds) ifFalse: [ ^ #() ].
	^ result asArray
]

{ #category : 'accessing' }
CIGearTalentEncounter >> squadDamageBonusesAt: seconds [
	| active |
	self advanceTo: seconds.
	active := mechanic = #overwatch and: [ self overwatchActiveAtCurrentTime ].
	^ {#weaponDamage
			-> (active ifTrue: [ parameters at: #squadWeaponDamage ] ifFalse: [ 0 ]).
		#skillDamage
			-> (active ifTrue: [ parameters at: #squadSkillDamage ] ifFalse: [ 0 ])}
		asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> statusOnEnemyEnteringRangeOfGadget: deploymentIdentifier at: seconds distanceMetres: distance [
	"Answer the status applied to the entering enemy, or nil. The Shock duration is unspecified."

	| readyAt |
	self advanceTo: seconds.
	mechanic = #tamperProof ifFalse: [ ^ nil ].
	(distance isNumber and: [ distance >= 0 ])
		ifFalse: [ self error: 'Invalid Gadget distance' ].
	readyAt := tamperProofReadyAt at: deploymentIdentifier ifAbsent: [ ^ nil ].
	(seconds < readyAt or: [ distance > (parameters at: #shockRadiusMetres) ])
		ifTrue: [ ^ nil ].
	tamperProofReadyAt
		at: deploymentIdentifier
		put: seconds + (parameters at: #cooldownSeconds).
	^ #shock
]

{ #category : 'accessing' }
CIGearTalentEncounter >> totalSkillDamageBonusAt: seconds [
	self advanceTo: seconds.
	(mechanic = #combinedArms
		and: [ buffUntil notNil and: [ seconds < buffUntil ] ])
		ifTrue: [ ^ parameters at: #skillDamageOnWeaponHit ].
	(mechanic = #techSupport and: [ buffUntil notNil and: [ seconds < buffUntil ] ])
		ifTrue: [ ^ parameters at: #skillDamageOnGadgetKill ].
	(mechanic = #shockAndAwe and: [ buffUntil notNil and: [ seconds < buffUntil ] ])
		ifTrue: [ ^ parameters at: #totalGadgetDamage ].
	^ 0
]

{ #category : 'accessing' }
CIGearTalentEncounter >> totalWeaponDamageBonusAt: seconds [
	self advanceTo: seconds.
	mechanic = #standYourGround
		ifTrue: [ ^ self sawyerActiveStacks * (parameters at: #totalWeaponDamagePerStack) ].
	mechanic = #concussion
		ifTrue: [ ^ ((buffUntil notNil and: [ seconds < buffUntil ])
				ifTrue: [ parameters at: #headshotWeaponDamage ]
				ifFalse: [ 0 ])
				+ ((concussionKillBonusUntil notNil and: [ seconds < concussionKillBonusUntil ])
						ifTrue: [ parameters at: #headshotKillWeaponDamage ]
						ifFalse: [ 0 ]) ].
	(mechanic = #unstoppableForce
		and: [ buffUntil notNil and: [ seconds < buffUntil ] ])
		ifTrue: [ ^ unstoppableForceStacks * (parameters at: #totalWeaponDamagePerStack) ].
	mechanic = #vigilance
		ifTrue: [ ^ (cooldownUntil isNil or: [ seconds >= cooldownUntil ])
				ifTrue: [ parameters at: #totalWeaponDamage ]
				ifFalse: [ 0 ] ].
	(mechanic = #focus and: [ focusAimSince notNil ])
		ifTrue: [ ^ (seconds - focusAimSince) floor
				* (parameters at: #totalWeaponDamagePerSecond)
				min: (parameters at: #maximumTotalWeaponDamageBonus) ].
	((#(gunslinger spark wicked overTheTop) includes: mechanic)
		and: [ buffUntil notNil and: [ seconds < buffUntil ] ])
		ifTrue: [ ^ parameters at: #totalWeaponDamage ].
	mechanic = #obliterate
		ifTrue: [ ^ criticalExpiries size * (parameters at: #weaponDamagePerCriticalHit) ].
	(mechanic = #composure and: [ coverState = #inCover ])
		ifTrue: [ ^ parameters at: #inCoverWeaponDamage ].
	^ 0
]

{ #category : 'combat' }
CIGearTalentEncounter >> toxicDeliveryDebuffOnStatusAppliedTo: enemyId concussionGrenadeDamage: damage [
	(mechanic = #toxicDelivery and: [ enemyId notNil ])
		ifFalse: [ ^ Dictionary new ].
	(damage isNumber and: [ damage >= 0 ])
		ifFalse: [ self error: 'Invalid grenade damage basis' ].
	^ {#targetIdentifier -> enemyId copy.
		#durationSeconds -> (parameters at: #durationSeconds).
		#baseTotalDamage -> (damage * (parameters at: #totalDamageFraction)).
		#scalesWithStatusEffects -> (parameters at: #scalesWithStatusEffects)}
		asDictionary
]

{ #category : 'combat' }
CIGearTalentEncounter >> traumaStatusOnEnemyWeaponHit: enemyId region: region at: seconds [
	| profile readyAt |
	self advanceTo: seconds.
	(mechanic = #trauma and: [ enemyId notNil ]) ifFalse: [ ^ nil ].
	profile := #(#(head headHitStatus headHitCooldownSeconds) #(chest chestHitStatus chestHitCooldownSeconds))
			detect: [ :each | each first = region ]
			ifNone: [ ^ nil ].
	readyAt := traumaReadyAtByHitRegion at: region ifAbsent: [ 0 ].
	seconds < readyAt ifTrue: [ ^ nil ].
	traumaReadyAtByHitRegion
		at: region
		put: seconds + (parameters at: profile third).
	^ CICombatStatusApplication
		status: (parameters at: profile second)
		target: enemyId
]

{ #category : 'private' }
CIGearTalentEncounter >> updateOstracizeMarkForHostiles: hostiles at: seconds [
	self advanceTo: seconds.
	mechanic = #ostracize ifFalse: [ ^ self ].
	(markedEnemyIdentifier notNil
		and: [ seconds >= buffUntil
				or: [ hostiles size <= 1 or: [ (hostiles includes: markedEnemyIdentifier) not ] ] ])
		ifTrue: [ markedEnemyIdentifier := nil ]
]

{ #category : 'combat' }
CIGearTalentEncounter >> versatileWeaponDamageMultiplierFor: weaponId distanceMetres: distance at: seconds [
	| midRange |
	self advanceTo: seconds.
	(mechanic = #versatile
		and: [ versatileWeaponIdentifier notNil
				and: [ weaponId = versatileWeaponIdentifier
						and: [ seconds < buffUntil and: [ distance isNumber and: [ distance >= 0 ] ] ] ] ])
		ifFalse: [ ^ 1 ].
	(((parameters at: #closeWeaponClasses) includes: versatileWeaponClass)
		and: [ distance <= (parameters at: #closeDistanceMetres) ])
		ifTrue: [ ^ 1 + (parameters at: #closeAmplification) ].
	(((parameters at: #farWeaponClasses) includes: versatileWeaponClass)
		and: [ distance > (parameters at: #farDistanceMetres) ])
		ifTrue: [ ^ 1 + (parameters at: #farAmplification) ].
	midRange := parameters at: #midDistanceMetres.
	(((parameters at: #midWeaponClasses) includes: versatileWeaponClass)
		and: [ distance between: midRange first and: midRange last ])
		ifTrue: [ ^ 1 + (parameters at: #midAmplification) ].
	^ 1
]

{ #category : 'combat' }
CIGearTalentEncounter >> viciousCycleWeaponDamageBonus [
	^ mechanic = #viciousCycle
		ifTrue: [ viciousCycleStacks * (parameters at: #weaponDamagePerStack) ]
		ifFalse: [ 0 ]
]

{ #category : 'private' }
CIGearTalentEncounter >> weakestLinkTierFor: role [
	((parameters at: #tier1EnemyRoles) includes: role) ifTrue: [ ^ 1 ].
	((parameters at: #tier2EnemyRoles) includes: role) ifTrue: [ ^ 2 ].
	^ 3
]

{ #category : 'combat' }
CIGearTalentEncounter >> weakestLinkWeaponDamageMultiplierFor: targetId hostilesInCombat: roles [
	| tier |
	mechanic = #weakestLink ifFalse: [ ^ 1 ].
	tier := self weakestLinkTierFor: (roles at: targetId ifAbsent: [ ^ 1 ]).
	(roles values anySatisfy: [ :role | (self weakestLinkTierFor: role) > tier ])
		ifTrue: [ ^ 1 ].
	^ 1 + (parameters at: #weaponDamageAmplification)
]
