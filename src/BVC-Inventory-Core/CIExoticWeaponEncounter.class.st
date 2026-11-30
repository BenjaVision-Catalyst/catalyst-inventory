Class {
	#name : 'CIExoticWeaponEncounter',
	#superclass : 'Object',
	#instVars : [
		'weaponIdentifier',
		'mechanic',
		'parameters',
		'evidence',
		'magazineCapacity',
		'reloadStacks',
		'hitStacks',
		'lastHitAt',
		'appliedDecayTicks',
		'lastTime',
		'markedTargets',
		'markExpiryByTarget',
		'venomExpiriesByTarget',
		'adaptiveHitsByZone',
		'adaptiveExpiryByZone',
		'tenacityExpiry',
		'tenacityDelayPercent',
		'tenacityDeferredDamage',
		'tenacityKills',
		'tenacitySettlements',
		'bigGameHunterDecaying',
		'bigGameHunterNextDecayAt',
		'unnerveMarksByTarget',
		'perturbHolsteredAt',
		'perturbBonusUntil',
		'coverShooterExpiresAt',
		'plagueStacksByTarget',
		'backfireStackExpiries',
		'breatheFreeStacksPerSecond',
		'breatheFreeSpeedBonusUntil',
		'ouroborosPendingStatus',
		'ouroborosMagazineStatus',
		'sandmanReadyAt',
		'capitulatePelletsByTarget',
		'binaryTriggerPulled',
		'binaryTriggerPullTarget',
		'diamondbackMarkedTarget',
		'diamondbackCriticalUntil',
		'transfusionHeadshotsUntil',
		'ravenousPrimersByShoulder',
		'vindicatorSectionsByEnemy',
		'trapTargets',
		'trapReadyAt',
		'mantisDecoyResetPending',
		'whiplashHolsteredAt',
		'whiplashReloadReported',
		'whiplashBonusActive',
		'beeAmplifiedWeapon',
		'beeBonusUntil',
		'restrainedBonusUntil'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIExoticWeaponEncounter class >> weapon: itemId talent: talent magazineCapacity: capacity [
	^ self new
		initializeWeapon: itemId
		talent: talent
		magazineCapacity: capacity
]

{ #category : 'private' }
CIExoticWeaponEncounter >> activePlagueStacksOn: targetId at: seconds [
	| stacks |
	stacks := plagueStacksByTarget at: targetId ifAbsent: [ ^ #() ].
	stacks removeAllSuchThat: [ :stack | stack expiresAt <= seconds ].
	stacks ifEmpty: [ plagueStacksByTarget removeKey: targetId ].
	^ stacks
]

{ #category : 'private' }
CIExoticWeaponEncounter >> activeUnnerveMarksOn: enemy at: seconds [
	seconds < (markExpiryByTarget at: enemy ifAbsent: [ 0 ])
		ifTrue: [ ^ unnerveMarksByTarget at: enemy ].
	markExpiryByTarget removeKey: enemy ifAbsent: [  ].
	unnerveMarksByTarget removeKey: enemy ifAbsent: [  ].
	^ 0
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> actumEstHitStacks [
	^ mechanic = #actumEst ifTrue: [ hitStacks ] ifFalse: [ 0 ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> adaptiveInstinctsBonusesAt: seconds [
	| active |
	self advanceTo: seconds.
	mechanic = #adaptiveInstincts ifFalse: [ ^ Dictionary new ].
	active := [ :zone | seconds < (adaptiveExpiryByZone at: zone ifAbsent: [ 0 ]) ].
	^ {#criticalHitChance
			-> ((active value: #head)
					ifTrue: [ parameters at: #headCriticalHitChance ]
					ifFalse: [ 0 ]).
		#criticalHitDamage
			-> ((active value: #head)
					ifTrue: [ parameters at: #headCriticalHitDamage ]
					ifFalse: [ 0 ]).
		#weaponDamage
			-> ((active value: #body)
					ifTrue: [ parameters at: #bodyWeaponDamage ]
					ifFalse: [ 0 ]).
		#reloadSpeed
			-> ((active value: #leg) ifTrue: [ parameters at: #legReloadSpeed ] ifFalse: [ 0 ])}
		asDictionary
]

{ #category : 'private' }
CIExoticWeaponEncounter >> advanceTo: seconds [
	| elapsedTicks |
	(seconds isNumber
		and: [ seconds >= 0 and: [ lastTime isNil or: [ seconds >= lastTime ] ] ])
		ifFalse: [ self error: 'Exotic encounter time must advance monotonically' ].
	breatheFreeStacksPerSecond
		ifNotNil: [ magazineCapacity
				ifNotNil: [ hitStacks := hitStacks + ((seconds - lastTime) * breatheFreeStacksPerSecond)
							min: magazineCapacity ] ].
	lastTime := seconds.
	(beeBonusUntil notNil and: [ seconds >= beeBonusUntil ])
		ifTrue: [ self clearBeeBonus ].
	(breatheFreeSpeedBonusUntil notNil
		and: [ seconds >= breatheFreeSpeedBonusUntil ])
		ifTrue: [ breatheFreeSpeedBonusUntil := nil ].
	(coverShooterExpiresAt notNil and: [ seconds >= coverShooterExpiresAt ])
		ifTrue: [ self clearCoverShooter ].
	bigGameHunterNextDecayAt
		ifNotNil: [ seconds >= bigGameHunterNextDecayAt
				ifTrue: [ | interval ticks |
					interval := parameters at: #decayIntervalSeconds.
					ticks := (seconds - bigGameHunterNextDecayAt) // interval + 1.
					hitStacks := hitStacks - (ticks * (parameters at: #decayStacksPerTick))
							max: 0.
					bigGameHunterDecaying := hitStacks > 0.
					bigGameHunterNextDecayAt := bigGameHunterDecaying
							ifTrue: [ bigGameHunterNextDecayAt + (ticks * interval) ] ] ].
	(tenacityExpiry notNil and: [ seconds >= tenacityExpiry ])
		ifTrue: [ self settleTenacity ].
	(mechanic = #capacitor and: [ lastHitAt notNil ]) ifFalse: [ ^ self ].
	elapsedTicks := (seconds - lastHitAt - (parameters at: #decayDelaySeconds)
			max: 0) floor.
	hitStacks := hitStacks
			- ((elapsedTicks - appliedDecayTicks) * (parameters at: #decayStacksPerSecond))
			max: 0.
	appliedDecayTicks := elapsedTicks
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> ardentHeat [
	^ mechanic = #ardent ifTrue: [ hitStacks ] ifFalse: [ 0 ]
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> ardentHeatDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #ardentHeat;
		label: 'Ardent heat';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> ardentShotFrom: itemId enemyHit: targetId at: seconds [
	"Evaluate the shot at its starting heat, then add the heat from firing."

	| capacity wasFull |
	self advanceTo: seconds.
	(mechanic = #ardent and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ nil ].
	capacity := parameters at: #heatCapacity.
	wasFull := hitStacks = capacity.
	hitStacks := hitStacks + 1 min: capacity.
	(wasFull and: [ targetId notNil ]) ifFalse: [ ^ nil ].
	^ CICombatStatusApplication status: #burn target: targetId
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> backfireCriticalHitDamageBonusFrom: itemId at: seconds [
	| count |
	count := self backfireStackCountAt: seconds.
	(mechanic = #paymentInKind and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ 0 ].
	^ count * (parameters at: #criticalHitDamagePerStack)
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> backfireStackCountAt: seconds [
	self advanceTo: seconds.
	mechanic = #paymentInKind ifFalse: [ ^ 0 ].
	backfireStackExpiries removeAllSuchThat: [ :expiry | expiry <= seconds ].
	^ backfireStackExpiries size
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> beeAmplifiedWeapon [
	^ beeAmplifiedWeapon copy
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> beeAmplifiedWeaponDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #beeAmplifiedWeapon;
		label: 'Weapon receiving the amplifier';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> beeBonusUntil [
	^ beeBonusUntil
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> beeBonusUntilDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #beeBonusUntil;
		label: 'Amplifier expires at (seconds)';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> beePendingStacks [
	^ mechanic = #busyLittleBee ifTrue: [ markedTargets size ] ifFalse: [ 0 ]
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> beePendingStacksDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #beePendingStacks;
		label: 'Distinct targets pending on swap';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> beeShotDamageFrom: itemId shotDamage: damage headhunterBonus: bonus at: seconds [
	^ damage * (self beeShotDamageMultiplierFrom: itemId at: seconds) + bonus
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> beeShotDamageMultiplierFrom: itemId at: seconds [
	self advanceTo: seconds.
	(beeAmplifiedWeapon notNil and: [ itemId = beeAmplifiedWeapon ])
		ifFalse: [ ^ 1 ].
	^ 1 + (hitStacks * (parameters at: #damageAmplificationPerStack))
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> bigGameHunterBonusesAt: seconds [
	self advanceTo: seconds.
	mechanic = #bigGameHunter ifFalse: [ ^ Dictionary new ].
	^ {#headshotStacks -> hitStacks.
		#headshotDamage -> (hitStacks * (parameters at: #headshotDamagePerStack)).
		#decaying -> (bigGameHunterDecaying = true).
		#nextDecayAt -> bigGameHunterNextDecayAt} asDictionary
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> bigGameHunterShotFrom: itemId scoped: scoped at: seconds [
	self advanceTo: seconds.
	(mechanic = #bigGameHunter and: [ itemId = weaponIdentifier and: [ scoped ] ])
		ifFalse: [ ^ nil ].
	^ {#fireMode -> #semiAutomatic.
		#weaponDamageMultiplier -> (parameters at: #scopedWeaponDamageMultiplier)}
		asDictionary
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> binaryTriggerShotFrom: itemId edge: edge enemy: targetId at: seconds [
	"Return a fired-round outcome for a pull or its paired release. A nil enemy denotes a miss."

	| armed matchingPair |
	self advanceTo: seconds.
	(mechanic = #binaryTrigger and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ nil ].
	(#(pull release) includes: edge)
		ifFalse: [ self error: 'Invalid Binary Trigger edge' ].
	edge = #pull = (binaryTriggerPulled == true) ifTrue: [ ^ nil ].
	armed := hitStacks = (parameters at: #detonationStacks).
	matchingPair := edge = #release
			and: [ targetId notNil and: [ targetId = binaryTriggerPullTarget ] ].
	binaryTriggerPulled := edge = #pull.
	binaryTriggerPullTarget := (binaryTriggerPulled and: [ armed not ])
			ifTrue: [ targetId copy ].
	(armed and: [ targetId notNil ])
		ifTrue: [ hitStacks := 0.
			^ CIBinaryTriggerShot
				damageMultiplier: (parameters at: #shotDamageMultiplier)
				explosionRadiusMetres: (parameters at: #explosionRadiusMetres)
				explosionWeaponDamageMultiplier: (parameters
						at: #explosionWeaponDamageMultiplier) ].
	matchingPair ifTrue: [ hitStacks := hitStacks + 1 ].
	^ CIBinaryTriggerShot
		damageMultiplier: 1
		explosionRadiusMetres: nil
		explosionWeaponDamageMultiplier: nil
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> binaryTriggerStacks [
	^ mechanic = #binaryTrigger ifTrue: [ hitStacks ] ifFalse: [ 0 ]
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> binaryTriggerStacksDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #binaryTriggerStacks;
		label: 'Binary Trigger stacks';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> bluescreenApplicationsOnDeployingShield: shield nearbyByMarkedTarget: distances [
	mechanic = #bluescreen ifFalse: [ ^ #() ].
	(shield and: [ (parameters at: #shieldDeploymentTriggers) not ])
		ifTrue: [ ^ #() ].
	^ self dischargeBluescreenNear: distances excluding: nil
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> bluescreenApplicationsOnKillOf: targetId nearbyByMarkedTarget: distances [
	| result |
	(mechanic = #bluescreen and: [ markedTargets includesKey: targetId ])
		ifFalse: [ ^ #() ].
	result := (parameters at: #markedKillTriggers)
			ifTrue: [ self dischargeBluescreenNear: distances excluding: targetId ]
			ifFalse: [ #() ].
	self expireBluescreenMarkOn: targetId.
	^ result
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> bluescreenMarkOn: targetId [
	^ markedTargets at: targetId ifAbsent: [ nil ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> breatheFreeMovementSpeedBonusAt: seconds [
	self advanceTo: seconds.
	^ breatheFreeSpeedBonusUntil
		ifNil: [ 0 ]
		ifNotNil: [ parameters at: #movementSpeedBonus ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> breatheFreeShotFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #breatheFree
		and: [ itemId = weaponIdentifier and: [ hitStacks >= 1 ] ]) ifFalse: [ ^ 1 ].
	hitStacks := hitStacks - 1.
	^ parameters at: #shotDamageMultiplier
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> breatheFreeSpeedBonusUntil [
	^ breatheFreeSpeedBonusUntil
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> breatheFreeSpeedBonusUntilDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #breatheFreeSpeedBonusUntil;
		label: 'Movement speed bonus expiry (seconds)';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> breatheFreeStacksAt: seconds [
	self advanceTo: seconds.
	^ mechanic = #breatheFree ifTrue: [ hitStacks floor ] ifFalse: [ 0 ]
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> breatheFreeStacksPerSecond [
	^ breatheFreeStacksPerSecond
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> breatheFreeStacksPerSecondDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #breatheFreeStacksPerSecond;
		label: 'Stack gain per second';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> bulletHellShotFrom: itemId hitEnemy: hitEnemy at: seconds [
	self advanceTo: seconds.
	((self canFireWithoutReloadFrom: itemId) and: [ hitEnemy ]) ifFalse: [ ^ nil ].
	hitStacks := hitStacks + 1.
	hitStacks < (parameters at: #replenishmentHitThreshold) ifTrue: [ ^ nil ].
	hitStacks := 0.
	^ CIAmmoReserveReplenishment
		sourceWeaponIdentifier: weaponIdentifier
		sourceWeaponRounds: (parameters at: #sourceWeaponReplenishmentRounds)
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> caduceusRepairOnHitFrom: itemId critical: critical damageDealt: damage at: seconds [
	self advanceTo: seconds.
	(mechanic = #caduceus
		and: [ itemId = weaponIdentifier
				and: [ critical and: [ damage isNumber and: [ damage > 0 ] ] ] ])
		ifFalse: [ ^ nil ].
	^ {#repairAmount -> (damage * (parameters at: #repairFractionOfDamageDealt)).
		#appliesToWearer -> true.
		#appliesToAllies -> true} asDictionary
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> canFireWithoutReloadFrom: itemId [
	^ mechanic = #bulletHell and: [ itemId = weaponIdentifier ]
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> capacitorSkillDamageBonusAt: seconds [
	self advanceTo: seconds.
	mechanic = #capacitor ifFalse: [ ^ 0 ].
	^ hitStacks * (parameters at: #skillDamagePerHitStack)
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> capacitorWeaponDamageBonusAtSkillTier: tier [
	mechanic = #capacitor ifFalse: [ ^ 0 ].
	(tier isInteger and: [ tier between: 0 and: 6 ])
		ifFalse: [ self error: 'Invalid skill tier' ].
	^ tier * (parameters at: #weaponDamagePerSkillTier)
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> capitulateMovementSpeedReductionOn: targetId at: seconds [
	self advanceTo: seconds.
	mechanic = #capitulate ifFalse: [ ^ 0 ].
	seconds < (markExpiryByTarget at: targetId ifAbsent: [ 0 ])
		ifTrue: [ ^ (capitulatePelletsByTarget at: targetId)
				* (parameters at: #movementSpeedReductionPerPellet) ].
	markExpiryByTarget removeKey: targetId ifAbsent: [  ].
	capitulatePelletsByTarget removeKey: targetId ifAbsent: [  ].
	^ 0
]

{ #category : 'private' }
CIExoticWeaponEncounter >> clearBeeBonus [
	hitStacks := 0.
	beeAmplifiedWeapon := nil.
	beeBonusUntil := nil
]

{ #category : 'private' }
CIExoticWeaponEncounter >> clearCoverShooter [
	hitStacks := 0.
	coverShooterExpiresAt := nil
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> consumeLibertyStacksOnHeadshotFrom: itemId [
	| fraction |
	(mechanic = #liberty and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ 0 ].
	fraction := hitStacks * (parameters at: #shieldRepairPerStackOnHeadshot).
	hitStacks := 0.
	^ fraction
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> coverShooterExpiresAt [
	^ coverShooterExpiresAt
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> coverShooterExpiresAtDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #coverShooterExpiresAt;
		label: 'Cover Shooter expiry (seconds)';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> coverShooterShotFrom: itemId inCover: inCover at: seconds [
	"Return the bonus for this shot, then count the bullet toward later shots."

	| bonus |
	bonus := self coverShooterWeaponDamageBonusFrom: itemId at: seconds.
	(mechanic = #coverShooter and: [ itemId = weaponIdentifier and: [ inCover ] ])
		ifFalse: [ ^ bonus ].
	coverShooterExpiresAt
		ifNil: [ coverShooterExpiresAt := seconds + (parameters at: #durationSeconds) ].
	hitStacks := hitStacks + (parameters at: #damagePercentPerShot)
			min: (parameters at: #maximumDamagePercent).
	^ bonus
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> coverShooterWeaponDamageBonusFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #coverShooter and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ 0 ].
	^ hitStacks / 100
]

{ #category : 'private' }
CIExoticWeaponEncounter >> crossed: threshold from: previous to: count [
	^ previous < threshold and: [ count >= threshold ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> damageMultiplierForResolvedNemesisCharge: aDamageFraction [
	| bounds |
	bounds := self nemesisChargeDamageBounds.
	bounds ifNil: [ ^ nil ].
	(aDamageFraction isNumber
		and: [ aDamageFraction between: bounds first and: bounds second ])
		ifFalse: [ self error: 'Nemesis charge damage is outside the documented bounds' ].
	^ aDamageFraction
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> diamondbackCriticalUntil [
	^ diamondbackCriticalUntil
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> diamondbackCriticalUntilDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #diamondbackCriticalUntil;
		label: 'Diamondback critical window expiry (seconds)';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> diamondbackMarkedTarget [
	^ diamondbackMarkedTarget copy
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> diamondbackMarkedTargetDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #diamondbackMarkedTarget;
		label: 'Diamondback marked target';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> diamondbackShotFrom: itemId target: targetId at: seconds [
	self advanceTo: seconds.
	(mechanic = #agonizingBite and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ nil ].
	(targetId notNil and: [ targetId = diamondbackMarkedTarget ])
		ifTrue: [ diamondbackMarkedTarget := nil.
			diamondbackCriticalUntil := seconds + (parameters at: #criticalWindowSeconds).
			^ CIDiamondbackShot
				guaranteedCritical: true
				damageMultiplier: (parameters at: #markedDamageMultiplier) ].
	^ CIDiamondbackShot
		guaranteedCritical: (diamondbackCriticalUntil notNil and: [ seconds < diamondbackCriticalUntil ])
		damageMultiplier: 1
]

{ #category : 'private' }
CIExoticWeaponEncounter >> dischargeBluescreenNear: distances excluding: defeatedId [
	| statuses targets result |
	hitStacks = 0 ifTrue: [ ^ #() ].
	statuses := OrderedCollection new.
	#(pulseStacks disruptStacks disorientStacks)
		with: #(pulse disrupt disorient)
		do: [ :key :status | hitStacks >= (parameters at: key) ifTrue: [ statuses add: status ] ].
	targets := markedTargets keys asSet.
	hitStacks >= (parameters at: #areaStacks)
		ifTrue: [ markedTargets
				keysDo: [ :marked | 
					(distances
						at: marked
						ifAbsent: [ self error: 'Missing nearby targets for marked enemy' ])
						keysAndValuesDo: [ :target :distance | 
							(distance isNumber and: [ distance >= 0 ])
								ifFalse: [ self error: 'Invalid nearby target distance' ].
							distance <= (parameters at: #radiusMetres)
								ifTrue: [ targets add: target ] ] ] ].
	defeatedId ifNotNil: [ targets remove: defeatedId ifAbsent: [  ] ].
	result := targets sorted
			flatCollect: [ :target | 
				statuses
					collect: [ :status | 
						CICombatStatusApplication
							status: status
							target: target
							durationSeconds: (parameters at: #durationSeconds) ] ].
	hitStacks := 0.
	^ result asArray
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> doctorHomePickupOnKillOf: targetId at: seconds [
	| expiry |
	self advanceTo: seconds.
	mechanic = #doctorHome ifFalse: [ ^ nil ].
	expiry := markExpiryByTarget removeKey: targetId ifAbsent: [ ^ nil ].
	seconds >= expiry ifTrue: [ ^ nil ].
	^ CIPartyArmorRepairPickup
		fraction: (parameters at: #groupArmorRepairOnMarkedKill)
		grantsBonusArmor: (parameters at: #grantsBonusArmor)
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> eagleStrikeAccuracyCapWhileContinuouslyFiringFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #eagleStrike and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ nil ].
	^ parameters at: #accuracyCap
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> evidence [
	^ evidence copy
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> expireBluescreenMark: observedMark [
	"Expire a specific application when expiry is observed."

	| targetId |
	targetId := observedMark targetIdentifier.
	(self bluescreenMarkOn: targetId) == observedMark
		ifTrue: [ self expireBluescreenMarkOn: targetId ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> expireBluescreenMarkOn: targetId [
	mechanic = #bluescreen
		ifTrue: [ markedTargets removeKey: targetId ifAbsent: [  ] ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> fullStopDamageBonusesFrom: itemId [
	(mechanic = #fullStop and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ Dictionary new ].
	^ {#weaponDamage -> (hitStacks * (parameters at: #weaponDamagePerStack)).
		#headshotDamage -> (hitStacks * (parameters at: #headshotDamagePerStack))}
		asDictionary
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> fullStopRefillFrom: itemId headshotKill: headshotKill remaining: remaining at: seconds [
	self advanceTo: seconds.
	(mechanic = #fullStop and: [ itemId = weaponIdentifier and: [ headshotKill ] ])
		ifFalse: [ ^ 0 ].
	magazineCapacity ifNil: [ ^ nil ].
	(remaining isInteger and: [ remaining between: 0 and: magazineCapacity ])
		ifFalse: [ self error: 'Invalid remaining rounds' ].
	^ magazineCapacity - remaining
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> fullStopStacks [
	^ mechanic = #fullStop ifTrue: [ hitStacks ] ifFalse: [ 0 ]
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> fullStopStacksDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #fullStopStacks;
		label: 'Full Stop stacks';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> ganglandHitFrom: itemId agent: agentId target: targetId marks: marks at: seconds [
	"Apply or transfer the mark, then return the marked-target multiplier."

	| targetMarks otherMarks |
	self advanceTo: seconds.
	(mechanic = #ganglandHit
		and: [ itemId = weaponIdentifier and: [ agentId notNil and: [ targetId notNil ] ] ])
		ifFalse: [ ^ 1 ].
	marks
		markTarget: targetId
		forAgent: agentId
		upTo: (parameters at: #maximumMarksPerTarget).
	targetMarks := marks marksOn: targetId.
	targetMarks ifEmpty: [ ^ 1 ].
	otherMarks := targetMarks count: [ :mark | mark agentIdentifier ~= agentId ].
	^ 1 + (parameters at: #markedDamageAmplification)
		+ (otherMarks * (parameters at: #amplificationPerOtherMark))
]

{ #category : 'initialization' }
CIExoticWeaponEncounter >> initializeWeapon: itemId talent: talent magazineCapacity: capacity [
	| rule |
	rule := #(#(mosquitoSong 'weapon.pistol.exotic.Mosquito.talent' 'Weapons Named + Exotics!E183') #(restrained 'weapon.pistol.exotic.Tempest.talent' 'Weapons Named + Exotics!E181') #(regicide 'weapon.pistol.exotic.Regulus.talent' 'Weapons Named + Exotics!E179') #(busyLittleBee 'weapon.pistol.exotic.BusyLittleBee.talent' 'Weapons Named + Exotics!E177') #(fasterThanReloading 'weapon.pistol.exotic.Whiplash.talent' 'Weapons Named + Exotics!E175') #(inPlainSight 'weapon.marksmanRifle.exotic.Mantis.talent' 'Weapons Named + Exotics!E171') #(highPriorityTarget 'weapon.marksmanRifle.exotic.Shroud.talent' 'Weapons Named + Exotics!E169') #(fullStop 'weapon.marksmanRifle.exotic.DreadEdict.talent' 'Weapons Named + Exotics!E165') #(theTrap 'weapon.marksmanRifle.exotic.SacrumImperium.talent' 'Weapons Named + Exotics!E163') #(ortizAssaultInterface 'weapon.rifle.exotic.Vindicator.talent' 'Weapons Named + Exotics!E161') #(geriAndFreki 'weapon.rifle.exotic.TheRavenous.talent' 'Weapons Named + Exotics!E159') #(transfusion 'weapon.rifle.exotic.Bittersweet.talent' 'Weapons Named + Exotics!E158') #(agonizingBite 'weapon.rifle.exotic.Diamondback.talent' 'Weapons Named + Exotics!E154') #(binaryTrigger 'weapon.rifle.exotic.Ruthless.talent' 'Weapons Named + Exotics!E150') #(binaryTrigger 'weapon.rifle.exotic.Merciless.talent' 'Weapons Named + Exotics!E152') #(capitulate 'weapon.shotgun.exotic.Overlord.talent' 'Weapons Named + Exotics!E144') #(sandman 'weapon.shotgun.exotic.Lullaby.talent' 'Weapons Named + Exotics!E140') #(sandman 'weapon.shotgun.exotic.SweetDreams.talent' 'Weapons Named + Exotics!E142') #(symbiosis 'weapon.smg.exotic.Oxpecker.talent' 'Weapons Named + Exotics!E138') #(ganglandHit 'weapon.smg.exotic.UnderbossPTS.talent' 'Weapons Named + Exotics!E136') #(ruleThemAll 'weapon.smg.exotic.Ouroboros.talent' 'Weapons Named + Exotics!E134') #(breatheFree 'weapon.smg.exotic.LadyDeath.talent' 'Weapons Named + Exotics!E132') #(paymentInKind 'weapon.smg.exotic.Backfire.talent' 'Weapons Named + Exotics!E128') #(plagueOfTheOutcasts 'weapon.lmg.exotic.Pestilence.talent' 'Weapons Named + Exotics!E126') #(pakhan 'weapon.lmg.exotic.Pakhan.talent' 'Weapons Named + Exotics!E124') #(ardent 'weapon.lmg.exotic.IronLung.talent' 'Weapons Named + Exotics!E122') #(coverShooter 'weapon.lmg.exotic.BigAlejandro.talent' 'Weapons Named + Exotics!E118') #(bulletHell 'weapon.lmg.exotic.BulletKing.talent' 'Weapons Named + Exotics!E116') #(perturb 'weapon.assaultRifle.exotic.Agitator.talent' 'Weapons Named + Exotics!E114') #(unnerve 'weapon.assaultRifle.exotic.Strega.talent' 'Weapons Named + Exotics!E110') #(bigGameHunter 'weapon.assaultRifle.exotic.TheBighorn.talent' 'Weapons Named + Exotics!E108') #(actumEst 'weapon.assaultRifle.exotic.StElmosEngine.talent' 'Weapons Named + Exotics!E106') #(eagleStrike 'weapon.assaultRifle.exotic.EagleBearer.talent' 'Weapons Named + Exotics!E104') #(caduceus 'weapon.assaultRifle.exotic.CaduceusPTS.talent' 'Weapons Named + Exotics!E102') #(adaptiveInstincts 'weapon.assaultRifle.exotic.Chameleon.talent' 'Weapons Named + Exotics!E100') #(chatterbox 'incessantChatter' 'Weapons Named + Exotics!E130') #(capacitor 'capacitance' 'Weapons Named + Exotics!E112') #(liberty 'libertyOrDeath' 'Weapons Named + Exotics!E173') #(doctorHome 'doctorHome' 'Weapons Named + Exotics!E156') #(nemesis 'electromagneticAccelerator' 'Weapons Named + Exotics!E167') #(scorpio 'septicShock' 'Weapons Named + Exotics!E148') #(bluescreen 'disruptorRounds' 'Weapons Named + Exotics!E120'))
			detect: [ :spec | spec second = talent id ]
			ifNone: [ self error: 'Unsupported exotic weapon talent' ].
	weaponIdentifier := itemId copy.
	mechanic := rule first.
	evidence := rule third.
	parameters := talent parameters.
	(capacity isNil or: [ capacity isInteger and: [ capacity > 0 ] ])
		ifFalse: [ self error: 'Invalid effective magazine capacity' ].
	magazineCapacity := capacity.
	reloadStacks := 0.
	hitStacks := 0.
	appliedDecayTicks := 0.
	markedTargets := Dictionary new.
	markExpiryByTarget := Dictionary new.
	venomExpiriesByTarget := Dictionary new.
	mechanic = #adaptiveInstincts
		ifTrue: [ adaptiveHitsByZone := Dictionary new.
			adaptiveExpiryByZone := Dictionary new ].
	mechanic = #eagleStrike
		ifTrue: [ tenacitySettlements := OrderedCollection new ].
	mechanic = #unnerve ifTrue: [ unnerveMarksByTarget := Dictionary new ].
	mechanic = #plagueOfTheOutcasts
		ifTrue: [ plagueStacksByTarget := Dictionary new ].
	mechanic = #paymentInKind
		ifTrue: [ backfireStackExpiries := OrderedCollection new ].
	mechanic = #capitulate ifTrue: [ capitulatePelletsByTarget := Dictionary new ].
	mechanic = #geriAndFreki
		ifTrue: [ ravenousPrimersByShoulder := {#right -> Dictionary new.
					#left -> Dictionary new} asDictionary ].
	mechanic = #ortizAssaultInterface
		ifTrue: [ vindicatorSectionsByEnemy := Dictionary new ].
	mechanic = #theTrap ifTrue: [ trapTargets := Set new ].
	^ self
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> libertyWeaponDamageBonus [
	mechanic = #liberty ifFalse: [ ^ 0 ].
	^ hitStacks * (parameters at: #weaponDamagePerHitStack)
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> loadActumEstMagazineFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #actumEst
		and: [ itemId = weaponIdentifier and: [ hitStacks = (parameters at: #maxStacks) ] ])
		ifFalse: [ ^ nil ].
	hitStacks := 0.
	^ {#ammoType -> (parameters at: #specialAmmo).
		#fillFraction -> (parameters at: #magazineFillFraction)} asDictionary
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> loadOuroborosMagazineFrom: itemId inCombat: inCombat at: seconds [
	| pending rounds |
	self advanceTo: seconds.
	(mechanic = #ruleThemAll and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ nil ].
	pending := ouroborosPendingStatus.
	ouroborosPendingStatus := nil.
	ouroborosMagazineStatus := nil.
	hitStacks := 0.
	(inCombat and: [ pending notNil and: [ magazineCapacity notNil ] ])
		ifFalse: [ ^ 0 ].
	rounds := magazineCapacity * (parameters at: #statusAmmoFraction).
	rounds = rounds rounded ifFalse: [ ^ nil ].
	ouroborosMagazineStatus := pending.
	hitStacks := rounds rounded.
	^ hitStacks
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> loadPakhanMagazineFrom: itemId at: seconds [
	"Return capacity for this load and consume its pending kill stacks."

	| capacity |
	self advanceTo: seconds.
	(mechanic = #pakhan and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ nil ].
	magazineCapacity ifNil: [ ^ nil ].
	capacity := magazineCapacity
			+ (hitStacks * (parameters at: #extraRoundsPerKill)).
	hitStacks := 0.
	^ capacity
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> magazineRefillOnKillFrom: itemId remaining: remaining [
	| rounds |
	(mechanic = #chatterbox and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ 0 ].
	magazineCapacity ifNil: [ ^ nil ].
	(remaining isInteger and: [ remaining between: 0 and: magazineCapacity ])
		ifFalse: [ self error: 'Invalid remaining rounds' ].
	rounds := magazineCapacity * (parameters at: #magazineRefillOnKill).
	rounds := rounds min: magazineCapacity - remaining.
	rounds = rounds rounded ifFalse: [ ^ nil ].
	^ rounds rounded
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> mantisDamageFrom: itemId enemyTargetsOwner: targeting headshot: headshot weakpoint: weakpoint shotDamage: damage headhunterBonus: bonus [
	(mechanic = #inPlainSight
		and: [ itemId = weaponIdentifier
				and: [ targeting not and: [ headshot or: [ weakpoint ] ] ] ])
		ifFalse: [ ^ damage + bonus ].
	^ damage * (parameters at: #unfocusedPrecisionDamageMultiplier) + bonus
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> mantisDecoyCooldownOnKillFrom: itemId headshot: headshot decoyActive: active remaining: remaining at: seconds [
	self advanceTo: seconds.
	(mechanic = #inPlainSight and: [ itemId = weaponIdentifier and: [ headshot ] ])
		ifFalse: [ ^ remaining ].
	active
		ifTrue: [ mantisDecoyResetPending := true.
			^ remaining ].
	remaining > 0 ifTrue: [ mantisDecoyResetPending := false ].
	^ 0
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> mantisDecoyCooldownOnStart: duration at: seconds [
	self advanceTo: seconds.
	(mechanic = #inPlainSight
		and: [ self mantisDecoyResetPending and: [ duration > 0 ] ])
		ifFalse: [ ^ duration ].
	mantisDecoyResetPending := false.
	^ 0
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> mantisDecoyResetPending [
	^ mantisDecoyResetPending == true
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> mantisDecoyResetPendingDescription [
	<magritteDescription>
	^ MABooleanDescription new
		accessor: #mantisDecoyResetPending;
		label: 'Pending Decoy cooldown reset';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> mantisScopeIndicatorFrom: itemId scoped: scoped enemyTargetsOwner: targeting [
	(mechanic = #inPlainSight and: [ itemId = weaponIdentifier and: [ scoped ] ])
		ifFalse: [ ^ nil ].
	^ targeting ifTrue: [ #red ] ifFalse: [ #orange ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> mosquitoSongHitFrom: itemId agent: agentId enemy: targetId shared: shared at: seconds [
	self advanceTo: seconds.
	(mechanic = #mosquitoSong
		and: [ itemId = weaponIdentifier and: [ agentId notNil and: [ targetId notNil ] ] ])
		ifFalse: [ ^ nil ].
	^ shared
		recordHitOn: targetId
		by: agentId
		at: seconds
		parameters: parameters
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> nemesisChargeDamageBounds [
	mechanic = #nemesis ifFalse: [ ^ nil ].
	^ {parameters at: #minimumChargedDamage.
		parameters at: #maximumChargedDamage}
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> ouroborosChargedRounds [
	^ mechanic = #ruleThemAll ifTrue: [ hitStacks ] ifFalse: [ 0 ]
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> ouroborosChargedRoundsDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #ouroborosChargedRounds;
		label: 'Charged rounds remaining';
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> ouroborosMagazineStatus [
	^ ouroborosMagazineStatus copy
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> ouroborosMagazineStatusDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #ouroborosMagazineStatus;
		label: 'Loaded ammunition status';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> ouroborosPendingStatus [
	^ ouroborosPendingStatus copy
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> ouroborosPendingStatusDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #ouroborosPendingStatus;
		label: 'Status pending for next magazine';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> ouroborosShotFrom: itemId target: targetId inCombat: inCombat at: seconds [
	| status |
	self advanceTo: seconds.
	(mechanic = #ruleThemAll
		and: [ itemId = weaponIdentifier and: [ hitStacks > 0 ] ]) ifFalse: [ ^ nil ].
	status := ouroborosMagazineStatus.
	hitStacks := hitStacks - 1.
	hitStacks = 0 ifTrue: [ ouroborosMagazineStatus := nil ].
	(inCombat and: [ targetId notNil ]) ifFalse: [ ^ nil ].
	^ CICombatStatusApplication status: status target: targetId
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> pakhanKillStacks [
	^ mechanic = #pakhan ifTrue: [ hitStacks ] ifFalse: [ 0 ]
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> pakhanKillStacksDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #pakhanKillStacks;
		label: 'Pakhan pending kill stacks';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> perturbShotFrom: firingWeapon at: seconds [
	| active threat |
	self advanceTo: seconds.
	mechanic = #perturb ifFalse: [ ^ nil ].
	active := firingWeapon = weaponIdentifier
			and: [ perturbBonusUntil notNil and: [ seconds < perturbBonusUntil ] ].
	threat := active
			ifTrue: [ parameters at: #primedThreatMultiplier ]
			ifFalse: [ (firingWeapon ~= weaponIdentifier and: [ perturbHolsteredAt notNil ])
					ifTrue: [ parameters at: #holsteredThreatMultiplier ]
					ifFalse: [ 1 ] ].
	^ {#rateOfFire
			-> (active ifTrue: [ parameters at: #primedRateOfFire ] ifFalse: [ 0 ]).
		#weaponDamage
			-> (active ifTrue: [ parameters at: #primedWeaponDamage ] ifFalse: [ 0 ]).
		#threatMultiplier -> threat} asDictionary
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> plagueDamagePerSecondOn: targetId at: seconds [
	"Return the active rate without choosing a damage tick interval."

	| stacks |
	stacks := self plagueStacksOn: targetId at: seconds.
	stacks ifEmpty: [ ^ 0 ].
	^ (stacks sum: #damage) / (parameters at: #durationSeconds)
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> plagueStacksOn: targetId at: seconds [
	self advanceTo: seconds.
	mechanic = #plagueOfTheOutcasts ifFalse: [ ^ #() ].
	^ (self activePlagueStacksOn: targetId at: seconds) asArray
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> rateOfFireBonus [
	mechanic = #chatterbox ifFalse: [ ^ 0 ].
	^ reloadStacks * (parameters at: #rateOfFirePerEnemyOnReload)
]

{ #category : 'private' }
CIExoticWeaponEncounter >> ravenousDetonationOn: targetId from: shoulder oppositeCount: count [
	| effectiveness |
	effectiveness := count >= (parameters at: #doubleEffectivenessAt)
			ifTrue: [ count * 2 ]
			ifFalse: [ count ].
	shoulder = #left
		ifTrue: [ ^ CIRavenousDetonation
				target: targetId
				damageMultiplier: effectiveness
						* (parameters at: #offensiveWeaponDamagePerPrimer)
				bonusArmor: nil
				armorPlateAmplification: nil
				durationSeconds: nil ].
	^ CIRavenousDetonation
		target: targetId
		damageMultiplier: nil
		bonusArmor: effectiveness * (parameters at: #bonusArmorPerDefensivePrimer)
		armorPlateAmplification: effectiveness
				* (parameters at: #plateAmplificationPerDefensivePrimer)
		durationSeconds: (parameters at: #defensiveDurationSeconds)
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> ravenousPrimerCountOn: targetId shoulder: shoulder [
	mechanic = #geriAndFreki ifFalse: [ ^ 0 ].
	^ (ravenousPrimersByShoulder at: shoulder) at: targetId ifAbsent: [ 0 ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> ravenousTriggerFrom: itemId shoulder: shoulder barrelTargets: targets at: seconds [
	"Record both barrels of a trigger pull. A nil target denotes a miss."

	| current opposite detonations |
	self advanceTo: seconds.
	(mechanic = #geriAndFreki and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ #() ].
	(#(right left) includes: shoulder)
		ifFalse: [ self error: 'Invalid Ravenous shoulder' ].
	targets size = 2
		ifFalse: [ self error: 'A Ravenous trigger fires two barrels' ].
	current := ravenousPrimersByShoulder at: shoulder.
	opposite := ravenousPrimersByShoulder
			at: (shoulder = #right ifTrue: [ #left ] ifFalse: [ #right ]).
	detonations := OrderedCollection new.
	targets
		do: [ :targetId | 
			targetId
				ifNotNil: [ | count |
					count := opposite removeKey: targetId ifAbsent: [ 0 ].
					count > 0
						ifTrue: [ detonations
								add: (self
										ravenousDetonationOn: targetId
										from: shoulder
										oppositeCount: count) ].
					current at: targetId copy put: (current at: targetId ifAbsent: [ 0 ]) + 1 ] ].
	^ detonations asArray
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordAdaptiveInstinctsHitFrom: itemId zone: zone at: seconds [
	| threshold count |
	self advanceTo: seconds.
	(mechanic = #adaptiveInstincts and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ false ].
	threshold := (parameters at: #hitThresholds) at: zone ifAbsent: [ ^ false ].
	seconds < (adaptiveExpiryByZone at: zone ifAbsent: [ 0 ]) ifTrue: [ ^ false ].
	count := (adaptiveHitsByZone at: zone ifAbsent: [ 0 ]) + 1.
	count < threshold
		ifTrue: [ adaptiveHitsByZone at: zone put: count.
			^ false ].
	adaptiveHitsByZone removeKey: zone ifAbsent: [  ].
	adaptiveExpiryByZone at: zone put: seconds + (parameters at: #durationSeconds).
	^ true
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordArdentIdleHeatLoss: amount at: seconds [
	"The event caller supplies observed cooling during idle time."

	self advanceTo: seconds.
	mechanic = #ardent ifFalse: [ ^ self ].
	(amount isNumber and: [ amount >= 0 ])
		ifFalse: [ self error: 'Invalid observed heat loss' ].
	hitStacks := hitStacks - amount max: 0
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordArdentReloadFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #ardent and: [ itemId = weaponIdentifier ])
		ifTrue: [ hitStacks := 0 ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordArdentSwapFrom: previous to: next at: seconds [
	self advanceTo: seconds.
	(mechanic = #ardent
		and: [ previous = weaponIdentifier and: [ previous ~= next ] ])
		ifTrue: [ hitStacks := 0 ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordBackfireDamageFrom: itemId toEnemy: targetId amount: damage at: seconds [
	| count |
	count := self backfireStackCountAt: seconds.
	(mechanic = #paymentInKind
		and: [ itemId = weaponIdentifier and: [ targetId notNil ] ])
		ifFalse: [ ^ false ].
	(damage isNumber and: [ damage >= 0 ])
		ifFalse: [ self error: 'Invalid enemy damage' ].
	damage = 0 ifTrue: [ ^ false ].
	count < (parameters at: #maxStacks)
		ifTrue: [ backfireStackExpiries add: seconds + (parameters at: #stackDurationSeconds) ].
	^ true
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordBeeHitFrom: itemId target: targetId at: seconds [
	self advanceTo: seconds.
	(mechanic = #busyLittleBee
		and: [ itemId = weaponIdentifier and: [ targetId notNil ] ])
		ifFalse: [ ^ false ].
	(markedTargets size >= (parameters at: #maxStacks)
		or: [ markedTargets includesKey: targetId ]) ifTrue: [ ^ false ].
	markedTargets at: targetId copy put: true.
	^ true
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordBeeSwapFrom: previous to: next at: seconds [
	self advanceTo: seconds.
	(mechanic = #busyLittleBee and: [ previous ~= next ]) ifFalse: [ ^ false ].
	self clearBeeBonus.
	(previous = weaponIdentifier
		and: [ next notNil and: [ markedTargets notEmpty ] ]) ifFalse: [ ^ false ].
	hitStacks := markedTargets size.
	markedTargets removeAll.
	beeAmplifiedWeapon := next copy.
	beeBonusUntil := seconds + (parameters at: #durationSeconds).
	^ true
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordBigGameHunterHeadshotFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #bigGameHunter and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ self ].
	hitStacks := hitStacks + 1 min: (parameters at: #maxStacks).
	bigGameHunterDecaying = true
		ifTrue: [ bigGameHunterNextDecayAt := nil.
			^ self ].
	hitStacks = (parameters at: #maxStacks)
		ifTrue: [ bigGameHunterDecaying := true.
			bigGameHunterNextDecayAt := seconds + (parameters at: #decayIntervalSeconds) ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordBigGameHunterObservedDecayAt: seconds [
	self advanceTo: seconds.
	(mechanic = #bigGameHunter
		and: [ bigGameHunterDecaying = true and: [ bigGameHunterNextDecayAt isNil ] ])
		ifFalse: [ ^ self ].
	hitStacks := hitStacks - (parameters at: #decayStacksPerTick) max: 0.
	bigGameHunterDecaying := hitStacks > 0.
	bigGameHunterNextDecayAt := bigGameHunterDecaying
			ifTrue: [ seconds + (parameters at: #decayIntervalSeconds) ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordBluescreenHitFrom: itemId on: targetId [
	(mechanic = #bluescreen and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ false ].
	markedTargets at: targetId copy put: (CIBluescreenMark target: targetId).
	hitStacks := hitStacks + 1 min: (parameters at: #maxStacks).
	^ true
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordBreatheFreeKillFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #breatheFree and: [ itemId = weaponIdentifier ])
		ifTrue: [ breatheFreeSpeedBonusUntil := seconds
					+ (parameters at: #movementSpeedDurationSeconds) ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordBreatheFreeMovementFrom: itemId mode: mode at: seconds [
	"Set the movement state for the interval after this event."

	self advanceTo: seconds.
	(mechanic = #breatheFree and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ false ].
	breatheFreeStacksPerSecond := mode
			caseOf: {[ #stationary ] -> [ 0 ].
					[ #moving ] -> [ parameters at: #movingStacksPerSecond ].
					[ #sprinting ] -> [ parameters at: #sprintingStacksPerSecond ]}
			otherwise: [ self error: 'Unknown movement mode for Breathe Free' ].
	^ true
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordCapitulateHitFrom: itemId target: targetId pellets: pellets at: seconds [
	self advanceTo: seconds.
	(mechanic = #capitulate
		and: [ itemId = weaponIdentifier and: [ targetId notNil ] ])
		ifFalse: [ ^ false ].
	(pellets isInteger and: [ pellets >= 0 ])
		ifFalse: [ self error: 'Invalid pellet count' ].
	pellets = 0 ifTrue: [ ^ false ].
	capitulatePelletsByTarget at: targetId copy put: pellets.
	markExpiryByTarget
		at: targetId copy
		put: seconds + (parameters at: #durationSeconds).
	^ true
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordCoverShooterCombatExitAt: seconds [
	self advanceTo: seconds.
	mechanic = #coverShooter ifTrue: [ self clearCoverShooter ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordCoverShooterKillFrom: itemId inCover: inCover at: seconds [
	self advanceTo: seconds.
	(coverShooterExpiresAt notNil
		and: [ itemId = weaponIdentifier and: [ inCover ] ])
		ifTrue: [ coverShooterExpiresAt := seconds + (parameters at: #durationSeconds) ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordCoverShooterReloadFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #coverShooter and: [ itemId = weaponIdentifier ])
		ifTrue: [ self clearCoverShooter ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordCoverShooterSwapFrom: previous to: next at: seconds [
	self advanceTo: seconds.
	(mechanic = #coverShooter
		and: [ previous = weaponIdentifier and: [ previous ~= next ] ])
		ifTrue: [ self clearCoverShooter ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordDoctorHomeHitFrom: itemId on: targetId at: seconds [
	self advanceTo: seconds.
	(mechanic = #doctorHome and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ false ].
	markExpiryByTarget
		at: targetId copy
		put: seconds + (parameters at: #markSeconds).
	^ true
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordEagleStrikeDamageTaken: damage at: seconds [
	| deferred |
	self advanceTo: seconds.
	deferred := tenacityExpiry
			ifNil: [ 0 ]
			ifNotNil: [ damage * tenacityDelayPercent / 100 ].
	deferred > 0
		ifTrue: [ tenacityDeferredDamage := tenacityDeferredDamage + deferred ].
	^ {#immediateDamage -> (damage - deferred).
		#deferredDamage -> deferred} asDictionary
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordEagleStrikeHitFrom: itemId zone: zone at: seconds [
	| increase |
	self advanceTo: seconds.
	(mechanic = #eagleStrike
		and: [ itemId = weaponIdentifier and: [ tenacityExpiry notNil ] ])
		ifFalse: [ ^ self ].
	increase := (parameters at: #delayPercentByHitZone)
			at: zone
			ifAbsent: [ ^ self ].
	tenacityDelayPercent := tenacityDelayPercent + increase
			min: (parameters at: #maximumDelayPercent)
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordEagleStrikeKillFrom: itemId headshot: headshot at: seconds [
	self advanceTo: seconds.
	mechanic = #eagleStrike ifFalse: [ ^ self ].
	tenacityExpiry
		ifNotNil: [ tenacityKills := tenacityKills + 1
					min: (parameters at: #killsForFullReduction).
			^ self ].
	(itemId = weaponIdentifier and: [ headshot ])
		ifTrue: [ tenacityExpiry := seconds + (parameters at: #tenacitySeconds).
			tenacityDelayPercent := parameters at: #minimumDelayPercent.
			tenacityDeferredDamage := 0.
			tenacityKills := 0 ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordEnemyHitFrom: itemId at: seconds [
	self advanceTo: seconds.
	(itemId = weaponIdentifier
		and: [ #(capacitor liberty actumEst) includes: mechanic ])
		ifFalse: [ ^ false ].
	hitStacks := hitStacks + 1 min: (parameters at: #maxStacks).
	mechanic = #capacitor
		ifTrue: [ lastHitAt := seconds.
			appliedDecayTicks := 0 ].
	^ true
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordFullStopHitFrom: itemId headshot: headshot at: seconds [
	| gained |
	self advanceTo: seconds.
	(mechanic = #fullStop and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ false ].
	gained := parameters
			at: (headshot ifTrue: [ #headshotStacks ] ifFalse: [ #hitStacks ]).
	hitStacks := hitStacks + gained min: (parameters at: #maxStacks).
	^ true
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordMagazineEndedFrom: itemId [
	(mechanic = #chatterbox and: [ itemId = weaponIdentifier ])
		ifTrue: [ reloadStacks := 0 ].
	(mechanic = #fasterThanReloading and: [ itemId = weaponIdentifier ])
		ifTrue: [ whiplashBonusActive := false ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordOuroborosOwnerStatus: statusId inCombat: inCombat at: seconds [
	self advanceTo: seconds.
	(mechanic = #ruleThemAll
		and: [ inCombat and: [ statusId notNil and: [ ouroborosPendingStatus isNil ] ] ])
		ifFalse: [ ^ false ].
	ouroborosPendingStatus := statusId copy.
	^ true
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordPakhanKillFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #pakhan and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ false ].
	hitStacks := hitStacks + 1 min: (parameters at: #maxStacks).
	^ true
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordPerturbSwapFrom: previous to: next at: seconds [
	self advanceTo: seconds.
	(mechanic = #perturb and: [ previous ~= next ]) ifFalse: [ ^ self ].
	previous = weaponIdentifier
		ifTrue: [ perturbHolsteredAt := seconds.
			perturbBonusUntil := nil ].
	next = weaponIdentifier
		ifTrue: [ (perturbHolsteredAt notNil
				and: [ seconds - perturbHolsteredAt >= (parameters at: #primeSeconds) ])
				ifTrue: [ perturbBonusUntil := seconds + (parameters at: #durationSeconds) ].
			perturbHolsteredAt := nil ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordPlagueDeathOf: targetId transferTo: nearbyId distance: distance at: seconds [
	"Transfer still-active stacks to the observed eligible recipient."

	| stacks recipient count |
	self advanceTo: seconds.
	mechanic = #plagueOfTheOutcasts ifFalse: [ ^ 0 ].
	stacks := self activePlagueStacksOn: targetId at: seconds.
	stacks ifEmpty: [ ^ 0 ].
	nearbyId
		ifNotNil: [ (distance isNumber and: [ distance >= 0 ])
				ifFalse: [ self error: 'Invalid transfer distance' ] ].
	plagueStacksByTarget removeKey: targetId.
	(nearbyId isNil
		or: [ nearbyId = targetId or: [ distance > (parameters at: #transferRangeMetres) ] ])
		ifTrue: [ ^ 0 ].
	self activePlagueStacksOn: nearbyId at: seconds.
	recipient := plagueStacksByTarget
			at: nearbyId copy
			ifAbsentPut: [ OrderedCollection new ].
	count := stacks size min: (parameters at: #maxStacks) - recipient size.
	1 to: count do: [ :index | recipient add: (stacks at: index) ].
	^ count
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordPlagueHitFrom: itemId on: targetId weaponDamage: amount at: seconds [
	| stacks |
	self advanceTo: seconds.
	(mechanic = #plagueOfTheOutcasts
		and: [ itemId = weaponIdentifier and: [ targetId notNil ] ])
		ifFalse: [ ^ nil ].
	(amount isNumber and: [ amount >= 0 ])
		ifFalse: [ self error: 'Invalid weapon damage' ].
	stacks := self activePlagueStacksOn: targetId at: seconds.
	stacks size >= (parameters at: #maxStacks) ifTrue: [ ^ nil ].
	stacks := plagueStacksByTarget
			at: targetId copy
			ifAbsentPut: [ OrderedCollection new ].
	^ stacks
		add: (CIPlagueDamageStack
				damage: amount * (parameters at: #damageFractionPerStack)
				expiresAt: seconds + (parameters at: #durationSeconds))
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordReloadFrom: itemId enemiesAtDistances: distances [
	| radius nearby |
	(mechanic = #chatterbox and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ false ].
	radius := parameters at: #radiusMetres.
	nearby := distances values
			count: [ :distance | 
				(distance isNumber and: [ distance >= 0 ])
					ifFalse: [ self error: 'Invalid enemy distance' ].
				distance <= radius ].
	reloadStacks := nearby min: (parameters at: #maxStacks).
	^ true
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordRestrainedOwnerShieldBreakAt: seconds [
	self advanceTo: seconds.
	mechanic = #restrained
		ifTrue: [ restrainedBonusUntil := seconds + (parameters at: #durationSeconds) ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordScorpioHitFrom: itemId on: targetId venomStacks: gained pelletHitFraction: fraction at: seconds [
	| expiries previous count statuses starts refreshes |
	self advanceTo: seconds.
	(mechanic = #scorpio and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ nil ].
	(gained isInteger
		and: [ gained > 0
				and: [ fraction isNumber and: [ fraction > 0 and: [ fraction <= 1 ] ] ] ])
		ifFalse: [ self error: 'Invalid Scorpio hit' ].
	expiries := venomExpiriesByTarget
			at: targetId
			ifAbsentPut: [ OrderedCollection new ].
	expiries := expiries select: [ :expiry | expiry > seconds ].
	previous := expiries size.
	count := previous + gained min: (parameters at: #maxStacks).
	count - previous
		timesRepeat: [ expiries add: seconds + (parameters at: #venomDurationSeconds) ].
	venomExpiriesByTarget at: targetId copy put: expiries.
	statuses := OrderedCollection new.
	#(poisonStacks disorientStacks shockStacks)
		with: #(poison disorient shock)
		do: [ :key :status | 
			(self
				crossed: (parameters at: key)
				from: previous
				to: count) ifTrue: [ statuses add: status ] ].
	starts := self
			crossed: (parameters at: #damageTakenStacks)
			from: previous
			to: count.
	refreshes := self
			crossed: (parameters at: #maxStacks)
			from: previous
			to: count.
	^ CIVenomHitOutcome
		target: targetId
		stacks: count
		statuses: statuses
		pelletHitFraction: fraction
		damageMultiplier: ((starts or: [ refreshes ])
				ifTrue: [ 1 + (parameters at: #additionalDamageTaken) ])
		refreshesDamageDebuff: refreshes
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordTransfusionHeadshotFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #transfusion and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ false ].
	hitStacks := hitStacks + 1 min: (parameters at: #maxStacks).
	^ true
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordTrapCrosshairFrom: itemId enemy: targetId scopedSeconds: dwell at: seconds [
	"Observe an uninterrupted interval with this enemy in the scoped crosshair."

	self advanceTo: seconds.
	(mechanic = #theTrap
		and: [ itemId = weaponIdentifier and: [ targetId notNil ] ])
		ifFalse: [ ^ false ].
	(dwell isNumber and: [ dwell >= 0 ])
		ifFalse: [ self error: 'Invalid scoped dwell' ].
	dwell < (parameters at: #crosshairSeconds) ifTrue: [ ^ false ].
	(trapTargets includes: targetId) ifTrue: [ ^ true ].
	trapTargets size >= (parameters at: #maxTags) ifTrue: [ ^ false ].
	trapTargets add: targetId copy.
	^ true
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordTrapOwnerKillOf: targetId headshot: headshot mode: mode at: seconds [
	| tagged speed duration |
	self advanceTo: seconds.
	(mechanic = #theTrap and: [ targetId notNil ]) ifFalse: [ ^ #() ].
	(#(pve pvp) includes: mode) ifFalse: [ self error: 'Invalid The Trap mode' ].
	tagged := trapTargets includes: targetId.
	trapTargets remove: targetId ifAbsent: [  ].
	headshot ifFalse: [ ^ #() ].
	(trapReadyAt notNil and: [ seconds < trapReadyAt ])
		ifTrue: [ trapReadyAt := trapReadyAt
					- (parameters at: #headshotCooldownReductionSeconds) max: seconds.
			^ #() ].
	tagged ifFalse: [ ^ #() ].
	trapReadyAt := seconds + (parameters at: #cooldownSeconds).
	speed := parameters
			at: (mode = #pvp
					ifTrue: [ #pvpMovementSpeedMultiplier ]
					ifFalse: [ #pveMovementSpeedMultiplier ]).
	duration := parameters at: #effectDurationSeconds.
	^ trapTargets asArray sorted
		collect: [ :enemy | 
			CITrapApplication
				burn: (CICombatStatusApplication
						status: #burn
						target: enemy
						durationSeconds: duration)
				movementSpeedMultiplier: speed ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordUnnerveKillFrom: itemId defeated: defeated enemyDistances: distances at: seconds [
	self advanceTo: seconds.
	(mechanic = #unnerve and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ self ].
	distances
		keysAndValuesDo: [ :enemy :distance | 
			(enemy ~= defeated
				and: [ distance isNumber
						and: [ distance between: 0 and: (parameters at: #markRangeMetres) ] ])
				ifTrue: [ | marks |
					marks := self activeUnnerveMarksOn: enemy at: seconds.
					marks < (parameters at: #maxMarks)
						ifTrue: [ unnerveMarksByTarget at: enemy put: marks + 1.
							markExpiryByTarget
								at: enemy
								put: seconds + (parameters at: #markDurationSeconds) ] ] ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordVindicatorScopeFrom: itemId scoped: scoped at: seconds [
	self advanceTo: seconds.
	(mechanic = #ortizAssaultInterface and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ false ].
	scoped ifFalse: [ vindicatorSectionsByEnemy removeAll ].
	^ scoped
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordWhiplashReloadFrom: itemId at: seconds [
	self advanceTo: seconds.
	(mechanic = #fasterThanReloading and: [ itemId = weaponIdentifier ])
		ifTrue: [ whiplashBonusActive := false ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> recordWhiplashSwapFrom: previous to: next at: seconds [
	"Return roles for reloads owed on this swap."

	| reloads |
	self advanceTo: seconds.
	(mechanic = #fasterThanReloading and: [ previous ~= next ]) ifFalse: [ ^ #() ].
	previous = weaponIdentifier
		ifTrue: [ whiplashHolsteredAt := seconds.
			whiplashReloadReported := false.
			whiplashBonusActive := false.
			^ #() ].
	next = weaponIdentifier ifFalse: [ ^ #() ].
	reloads := #().
	whiplashBonusActive := self whiplashPrimedAt: seconds.
	whiplashBonusActive
		ifTrue: [ reloads := self whiplashReloadReported
					ifTrue: [ #(primary secondary) ]
					ifFalse: [ #(sidearm primary secondary) ] ].
	whiplashHolsteredAt := nil.
	whiplashReloadReported := false.
	^ reloads
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> refreshAdaptiveInstinctsOutOfCombatAt: seconds [
	self advanceTo: seconds.
	mechanic = #adaptiveInstincts ifFalse: [ ^ self ].
	adaptiveExpiryByZone keys
		do: [ :zone | 
			seconds < (adaptiveExpiryByZone at: zone)
				ifTrue: [ adaptiveExpiryByZone at: zone put: seconds + (parameters at: #durationSeconds) ] ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> regicideOnKillFrom: itemId headshot: headshot defeated: enemyId nearbyEnemyDistances: distances at: seconds [
	"Report the explosion and Bleed for eligible enemies around the defeated target."

	| radius applications |
	self advanceTo: seconds.
	(mechanic = #regicide
		and: [ itemId = weaponIdentifier and: [ headshot and: [ enemyId notNil ] ] ])
		ifFalse: [ ^ nil ].
	radius := parameters at: #radiusMetres.
	applications := OrderedCollection new.
	distances keys sorted
		do: [ :targetId | 
			| distance |
			distance := distances at: targetId.
			(distance isNumber and: [ distance >= 0 ])
				ifFalse: [ self error: 'Invalid distance from defeated enemy' ].
			(targetId ~= enemyId and: [ distance <= radius ])
				ifTrue: [ applications add: (CICombatStatusApplication status: #bleed target: targetId) ] ].
	^ CIRegicideExplosion
		defeated: enemyId
		radiusMetres: radius
		weaponDamageMultiplier: (parameters at: #explosionWeaponDamageMultiplier)
		bleedApplications: applications
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> reloadBackfireFrom: itemId owner: ownerId viaParkour: parkourReload at: seconds [
	| count |
	count := self backfireStackCountAt: seconds.
	(itemId = weaponIdentifier and: [ count > 0 and: [ parkourReload not ] ])
		ifFalse: [ ^ nil ].
	^ CIBackfireBleedApplication
		owner: ownerId
		durationSeconds: (parameters at: #bleedDurationSeconds)
		armorDamageFraction: count * (parameters at: #armorDamageFractionPerStack)
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> reloadFullStopFrom: itemId at: seconds [
	| fraction |
	self advanceTo: seconds.
	(mechanic = #fullStop and: [ itemId = weaponIdentifier and: [ hitStacks > 0 ] ])
		ifFalse: [ ^ nil ].
	fraction := hitStacks * (parameters at: #maximumArmorFractionPerStack).
	hitStacks := 0.
	^ CIFullStopArmor
		maximumArmorFraction: fraction
		durationSeconds: (parameters at: #armorDurationSeconds)
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> restrainedBonusUntil [
	^ restrainedBonusUntil
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> restrainedBonusUntilDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #restrainedBonusUntil;
		label: 'Restrained bonus expiry (seconds)';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> restrainedShotFrom: itemId at: seconds [
	| multiplier |
	self advanceTo: seconds.
	(mechanic = #restrained and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ nil ].
	multiplier := (restrainedBonusUntil notNil
			and: [ seconds < restrainedBonusUntil ])
			ifTrue: [ parameters at: #shieldBreakDamageMultiplier ]
			ifFalse: [ 1 ].
	^ {#fireMode -> (parameters at: #fireMode).
		#damageMultiplier -> multiplier} asDictionary
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> sandmanMeleeFrom: itemId enemy: targetId elite: elite at: seconds [
	"Answer whether the observed melee hit instantly defeats the enemy."

	self advanceTo: seconds.
	(mechanic = #sandman
		and: [ itemId = weaponIdentifier and: [ targetId notNil and: [ elite not ] ] ])
		ifFalse: [ ^ false ].
	(sandmanReadyAt notNil and: [ seconds < sandmanReadyAt ]) ifTrue: [ ^ false ].
	sandmanReadyAt := seconds + (parameters at: #cooldownSeconds).
	^ true
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> sandmanReadyAt [
	^ sandmanReadyAt
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> sandmanReadyAtDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #sandmanReadyAt;
		label: 'Sandman ready at (seconds)';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> selectDiamondbackMarkFrom: itemId enemyDistances: distances reloading: reloading choose: choose at: seconds [
	"Select on initial acquisition, after the critical window, or on reload."

	| candidates nearby selected |
	self advanceTo: seconds.
	(mechanic = #agonizingBite and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ nil ].
	(reloading not
		and: [ diamondbackMarkedTarget notNil
				or: [ diamondbackCriticalUntil notNil and: [ seconds < diamondbackCriticalUntil ] ] ])
		ifTrue: [ ^ self diamondbackMarkedTarget ].
	distances
		valuesDo: [ :distance | 
			(distance isNumber and: [ distance >= 0 ])
				ifFalse: [ self error: 'Invalid enemy distance' ] ].
	candidates := distances keys sorted.
	nearby := candidates
			select: [ :enemy | (distances at: enemy) <= (parameters at: #markRangeMetres) ].
	selected := nearby
			ifEmpty: [ candidates
					ifEmpty: [ nil ]
					ifNotEmpty: [ candidates detectMin: [ :enemy | distances at: enemy ] ] ]
			ifNotEmpty: [ | choice |
				choice := choose value: nearby.
				(nearby includes: choice)
					ifFalse: [ self error: 'Invalid Diamondback mark choice' ].
				choice ].
	diamondbackMarkedTarget := selected copy.
	^ self diamondbackMarkedTarget
]

{ #category : 'private' }
CIExoticWeaponEncounter >> settleTenacity [
	| payable |
	payable := tenacityKills = 0
			ifTrue: [ tenacityDeferredDamage ]
			ifFalse: [ tenacityKills >= (parameters at: #killsForFullReduction)
					ifTrue: [ 0 ]
					ifFalse: [ nil ] ].
	tenacitySettlements
		add: {#expiredAt -> tenacityExpiry.
				#deferredDamage -> tenacityDeferredDamage.
				#kills -> tenacityKills.
				#damageDue -> payable} asDictionary.
	tenacityExpiry := nil
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> shroudDamageFrom: itemId target: targetId hostilesInCombat: roles shotDamage: damage headhunterBonus: bonus [
	^ (damage + bonus)
		* (self
				shroudDamageMultiplierFrom: itemId
				target: targetId
				hostilesInCombat: roles)
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> shroudDamageMultiplierFrom: itemId target: targetId hostilesInCombat: roles [
	| tier |
	(mechanic = #highPriorityTarget and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ 1 ].
	tier := self shroudPriorityTierFor: (roles at: targetId ifAbsent: [ ^ 1 ]).
	(roles values anySatisfy: [ :role | (self shroudPriorityTierFor: role) < tier ])
		ifTrue: [ ^ 1 ].
	^ parameters at: #priorityDamageMultiplier
]

{ #category : 'private' }
CIExoticWeaponEncounter >> shroudPriorityTierFor: role [
	| tiers index |
	tiers := parameters at: #targetTiers.
	index := tiers findFirst: [ :tier | tier includes: role ].
	^ index = 0 ifTrue: [ tiers size + 1 ] ifFalse: [ index ]
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> symbiosisShieldDrainFractionFrom: itemId deployedSeconds: elapsed [
	"Return the requested Shield drain for the observed deployed interval."

	(mechanic = #symbiosis and: [ itemId = weaponIdentifier ]) ifFalse: [ ^ 0 ].
	(elapsed isNumber and: [ elapsed >= 0 ])
		ifFalse: [ self error: 'Invalid deployed Shield interval' ].
	^ elapsed * (parameters at: #shieldDrainFractionPerSecond)
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> symbiosisShieldRepairFrom: itemId damageDealt: damage shieldDeployed: deployed [
	(mechanic = #symbiosis and: [ itemId = weaponIdentifier and: [ deployed ] ])
		ifFalse: [ ^ 0 ].
	(damage isNumber and: [ damage >= 0 ])
		ifFalse: [ self error: 'Invalid damage dealt' ].
	^ damage * (parameters at: #shieldRepairFractionOfDamage)
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> takeEagleStrikeSettlementsAt: seconds [
	| settlements |
	self advanceTo: seconds.
	mechanic = #eagleStrike ifFalse: [ ^ #() ].
	settlements := tenacitySettlements asArray.
	tenacitySettlements removeAll.
	^ settlements
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> transfusionGuaranteesHeadshotsFrom: itemId at: seconds [
	self advanceTo: seconds.
	^ mechanic = #transfusion
		and: [ itemId = weaponIdentifier
				and: [ transfusionHeadshotsUntil notNil and: [ seconds < transfusionHeadshotsUntil ] ] ]
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> transfusionHeadshotsUntil [
	^ transfusionHeadshotsUntil
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> transfusionHeadshotsUntilDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #transfusionHeadshotsUntil;
		label: 'Guaranteed headshots expiry (seconds)';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> transfusionRepairFrom: itemId targetKind: kind shotDamage: damage repairBonus: bonus at: seconds [
	| amount fraction duration |
	self advanceTo: seconds.
	(mechanic = #transfusion
		and: [ itemId = weaponIdentifier
				and: [ hitStacks > 0 and: [ #(ally gadget) includes: kind ] ] ])
		ifFalse: [ ^ nil ].
	(damage isNumber and: [ damage >= 0 ])
		ifFalse: [ self error: 'Invalid Transfusion shot damage' ].
	damage = 0 ifTrue: [ ^ nil ].
	amount := damage * hitStacks * (parameters at: #repairFractionPerStack).
	kind = #ally
		ifTrue: [ (bonus isNumber and: [ bonus >= 0 ])
				ifFalse: [ self error: 'Invalid Gadget Repair bonus' ].
			fraction := bonus * hitStacks
					* (parameters at: #repairBonusMultiplierPerStack).
			duration := parameters at: #bonusArmorDurationSeconds ].
	hitStacks = (parameters at: #maxStacks)
		ifTrue: [ transfusionHeadshotsUntil := seconds
					+ (parameters at: #guaranteedHeadshotSeconds) ].
	^ CITransfusionRepair
		amount: amount
		bonusArmorFraction: fraction
		durationSeconds: duration
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> transfusionStacks [
	^ mechanic = #transfusion ifTrue: [ hitStacks ] ifFalse: [ 0 ]
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> transfusionStacksDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #transfusionStacks;
		label: 'Transfusion stacks';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> trapReadyAt [
	^ trapReadyAt
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> trapReadyAtDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #trapReadyAt;
		label: 'The Trap ready at (seconds)';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> unnerveHitFrom: itemId target: enemy at: seconds [
	| marks |
	self advanceTo: seconds.
	(mechanic = #unnerve and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ {#marks -> 0.
				#weaponDamageMultiplier -> 1} asDictionary ].
	marks := self activeUnnerveMarksOn: enemy at: seconds.
	^ {#marks -> marks.
		#weaponDamageMultiplier
			-> (1 + (marks * (parameters at: #amplificationPerMark)))} asDictionary
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> vindicatorHighlightFrom: itemId enemy: targetId sections: sections scoped: scoped choose: choose at: seconds [
	(self
		recordVindicatorScopeFrom: itemId
		scoped: scoped
		at: seconds) ifFalse: [ ^ nil ].
	(targetId isNil or: [ sections isEmpty ]) ifTrue: [ ^ nil ].
	^ (vindicatorSectionsByEnemy
		at: targetId copy
		ifAbsentPut: [ | choice |
			choice := choose value: sections asArray.
			(sections includes: choice)
				ifFalse: [ self error: 'Invalid Vindicator body section' ].
			choice copy ]) copy
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> vindicatorShotFrom: itemId enemy: targetId section: section scoped: scoped at: seconds [
	(self
		recordVindicatorScopeFrom: itemId
		scoped: scoped
		at: seconds) ifFalse: [ ^ 1 ].
	(section notNil
		and: [ section = (vindicatorSectionsByEnemy at: targetId ifAbsent: [ nil ]) ])
		ifFalse: [ ^ 1 ].
	^ parameters at: #highlightedDamageMultiplier
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> whiplashBonusActive [
	^ whiplashBonusActive == true
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> whiplashBonusActiveDescription [
	<magritteDescription>
	^ MABooleanDescription new
		accessor: #whiplashBonusActive;
		label: 'Whiplash bonus active';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> whiplashBonusesFrom: itemId [
	(self whiplashBonusActive and: [ itemId = weaponIdentifier ])
		ifFalse: [ ^ {#rateOfFire -> 0.
				#weaponDamage -> 0} asDictionary ].
	^ {#rateOfFire -> (parameters at: #primedRateOfFire).
		#weaponDamage -> (parameters at: #primedWeaponDamage)} asDictionary
]

{ #category : 'combat' }
CIExoticWeaponEncounter >> whiplashHolsterReloadAt: seconds [
	"Report the holstered reload once if the observed interval qualifies."

	self advanceTo: seconds.
	((self whiplashPrimedAt: seconds) and: [ self whiplashReloadReported not ])
		ifFalse: [ ^ false ].
	whiplashReloadReported := true.
	^ true
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> whiplashHolsteredAt [
	^ whiplashHolsteredAt
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> whiplashHolsteredAtDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #whiplashHolsteredAt;
		label: 'Whiplash holstered at (seconds)';
		beReadOnly;
		yourself
]

{ #category : 'private' }
CIExoticWeaponEncounter >> whiplashPrimedAt: seconds [
	^ whiplashHolsteredAt notNil
		and: [ seconds - whiplashHolsteredAt >= (parameters at: #holsteredPrimeSeconds) ]
]

{ #category : 'accessing' }
CIExoticWeaponEncounter >> whiplashReloadReported [
	^ whiplashReloadReported == true
]

{ #category : 'descriptions' }
CIExoticWeaponEncounter >> whiplashReloadReportedDescription [
	<magritteDescription>
	^ MABooleanDescription new
		accessor: #whiplashReloadReported;
		label: 'Holstered reload reported';
		beReadOnly;
		yourself
]
