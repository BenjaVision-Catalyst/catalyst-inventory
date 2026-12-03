"
A confirmed hit on an enemy, with the known hit and defeat facts.
"
Class {
	#name : 'CGWeaponHitEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'hitFacts'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWeaponHitEvent class >> confirmedFrom: aWeapon target: aTarget at: aTime facts: someFacts [
	^ self
		confirmedFrom: aWeapon
		target: aTarget
		at: aTime
		facts: someFacts
		cause: nil
]

{ #category : 'instance creation' }
CGWeaponHitEvent class >> confirmedFrom: aWeapon target: aTarget at: aTime facts: someFacts cause: anEffect [
	aTarget ifNil: [ self error: 'A confirmed hit needs a target' ].
	anEffect
		ifNotNil: [ anEffect event
				ifNotNil: [ :trigger | 
					(trigger kind == #weaponShot and: [ trigger target ~~ aTarget ])
						ifTrue: [ self error: 'The confirmed hit needs the triggering shot target' ] ] ].
	^ (self
		confirmed: #weaponHit
		source: aWeapon
		target: aTarget
		at: aTime
		cause: anEffect) initializeFacts: someFacts
]

{ #category : 'gameplay observations' }
CGWeaponHitEvent >> defeatedEnemy [
	(self hitEnemy and: [ (self factAt: #defeatedTarget) == true ])
		ifTrue: [ ^ self target ].
	^ nil
]

{ #category : 'gameplay' }
CGWeaponHitEvent >> encounterEffectsIn: aBuild [
	| ammo |
	ammo := self factAt: #hollowPointAmmo.
	(ammo notNil
		and: [ self hitEnemy
				and: [ (aBuild includesEquippedWeapon: self source)
						and: [ ammo permitsCombatMode: (aBuild combatModeForEvent: self) ] ] ])
		ifFalse: [ ^ #() ].
	^ ammo hitEffectsFor: self
]

{ #category : 'facts' }
CGWeaponHitEvent >> factAt: aName [
	| value |
	value := hitFacts ifNotNil: [ :facts | facts at: aName ifAbsent: [ nil ] ].
	^ value ifNotNil: [ self snapshotFact: aName value: value ]
]

{ #category : 'gameplay observations' }
CGWeaponHitEvent >> hitEnemy [
	^ (self factAt: #repairTargetKind) isNil and: [ super hitEnemy ]
]

{ #category : 'initialization' }
CGWeaponHitEvent >> initializeFacts: someFacts [
	hitFacts ifNotNil: [ self error: 'A confirmed hit already has its facts' ].
	hitFacts := Dictionary new.
	someFacts
		do: [ :entry | 
			| name value |
			name := entry key.
			value := entry value.
			(hitFacts includesKey: name) ifTrue: [ self error: 'Duplicate hit fact' ].
			self validateFact: name value: value.
			hitFacts at: name put: (self snapshotFact: name value: value) ].
	^ self
]

{ #category : 'private - facts' }
CGWeaponHitEvent >> isDistanceListFact: aName [
	^ #(allyDistances nearbyEnemies) includes: aName
]

{ #category : 'gameplay observations' }
CGWeaponHitEvent >> isWearerDefeatIn: aBuild [
	^ self defeatedEnemy notNil and: [ aBuild includesEquippedWeapon: self source ]
]

{ #category : 'gameplay observations' }
CGWeaponHitEvent >> isWearerHeadshotDefeatIn: aBuild [
	^ self defeatedEnemy notNil
		and: [ self wasHeadshot and: [ aBuild includesEquippedWeapon: self source ] ]
]

{ #category : 'gameplay observations' }
CGWeaponHitEvent >> nearbyEnemiesOf: anActor [
	| groups nearby |
	groups := self factAt: #nearbyByTarget.
	nearby := groups ifNotNil: [ groups distancesFrom: anActor ].
	nearby ifNotNil: [ ^ nearby ].
	anActor == self target ifTrue: [ ^ self factAt: #nearbyEnemies ].
	^ nil
]

{ #category : 'private - facts' }
CGWeaponHitEvent >> snapshotDistances: someDistances [
	^ someDistances asArray collect: [ :entry | entry key -> entry value ]
]

{ #category : 'accessing' }
CGWeaponHitEvent >> snapshotFact: aName value: aValue [
	aName == #partyWeaponLoadouts ifTrue: [ ^ aValue asArray copy ].
	(self isDistanceListFact: aName) ifTrue: [ ^ self snapshotDistances: aValue ].
	^ aValue
]

{ #category : 'validation' }
CGWeaponHitEvent >> validateDistances: someDistances [
	| seen |
	someDistances isSequenceable
		ifFalse: [ self error: 'Expected an ordered list of actor distances' ].
	seen := IdentitySet new.
	someDistances
		do: [ :entry | 
			| actor distance |
			actor := entry key.
			distance := entry value.
			(actor isNil or: [ seen includes: actor ])
				ifTrue: [ self error: 'Expected one distance per actor' ].
			CGAttributeValue validateMagnitude: distance.
			distance < 0 ifTrue: [ self error: 'Expected a nonnegative actor distance' ].
			seen add: actor ]
]

{ #category : 'validation' }
CGWeaponHitEvent >> validateFact: aName value: aValue [
	(aName == #hollowPointAmmo and: [ aValue class == CGHollowPointAmmo ])
		ifTrue: [ ^ self ].
	aName == #partyWeaponLoadouts
		ifTrue: [ ^ self validatePartyWeaponLoadouts: aValue ].
	aName == #wearerArmor
		ifTrue: [ aValue class == CGArmorSnapshot
				ifFalse: [ self error: 'Expected confirmed wearer armor' ].
			^ self ].
	aName == #repairTargetKind
		ifTrue: [ (#(ally gadget) includes: aValue)
				ifFalse: [ self error: 'Expected an allied actor or gadget as a repair target' ].
			^ self ].
	aName == #gadgetRepairBonus
		ifTrue: [ CGAttributeValue validateMagnitude: aValue.
			aValue < 0 ifTrue: [ self error: 'Gadget Repair Bonus must be nonnegative' ].
			^ self ].
	aName == #combatMode
		ifTrue: [ (#(pve pvp) includes: aValue)
				ifFalse: [ self error: 'Expected PvE or PvP for a confirmed hit' ].
			^ self ].
	aName == #hitZone
		ifTrue: [ (#(head chest body leg) includes: aValue)
				ifFalse: [ self error: 'Expected a head, chest, body or leg hit zone' ].
			^ self ].
	(#(damage weaponDamage) includes: aName)
		ifTrue: [ CGAttributeValue validateMagnitude: aValue.
			aValue < 0 ifTrue: [ self error: 'Damage must be nonnegative' ].
			^ self ].
	(#(roundsRemaining magazineCapacity) includes: aName)
		ifTrue: [ (aValue isInteger and: [ aValue >= 0 ])
				ifFalse: [ self error: 'A magazine fact needs nonnegative whole rounds' ].
			^ self ].
	aName == #distanceMetres
		ifTrue: [ CGAttributeValue validateMagnitude: aValue.
			aValue < 0 ifTrue: [ self error: 'Target distance must be nonnegative' ].
			^ self ].
	aName == #refillSample
		ifTrue: [ CGAttributeValue validateMagnitude: aValue.
			(aValue >= 0 and: [ aValue < 1 ])
				ifFalse: [ self error: 'A refill sample must be at least zero and less than one' ].
			^ self ].
	aName == #gadgetTierBeforeDefeat
		ifTrue: [ (aValue isInteger and: [ aValue between: 0 and: 6 ])
				ifFalse: [ self error: 'Expected a gadget tier from zero through six' ].
			^ self ].
	aName == #nearbyByTarget
		ifTrue: [ (aValue respondsTo: #distancesFrom:)
				ifFalse: [ self error: 'Expected confirmed enemy distances' ].
			^ self ].
	aName == #decoy
		ifTrue: [ (aValue notNil and: [ aValue item isGadget and: [ aValue type isDecoy ] ])
				ifFalse: [ self error: 'Expected a carried Decoy' ].
			^ self ].
	(#(shield deployedShield) includes: aName)
		ifTrue: [ (aValue notNil and: [ aValue item isGadget and: [ aValue type isShield ] ])
				ifFalse: [ self error: 'Expected a carried Shield' ].
			^ self ].
	aName == #attacker
		ifTrue: [ aValue ifNil: [ self error: 'Expected the attacking actor' ].
			^ self ].
	(self isDistanceListFact: aName) ifTrue: [ ^ self validateDistances: aValue ].
	((#(critical defeatedTarget targetArmored targetIsEnemy headshot targetStatusAffected targetPulsed inCover)
		includes: aName) and: [ #(true false) includes: aValue ])
		ifFalse: [ self error: 'Invalid confirmed hit fact' ]
]

{ #category : 'validation' }
CGWeaponHitEvent >> validatePartyWeaponLoadouts: someLoadouts [
	(someLoadouts isSequenceable
		and: [ someLoadouts allSatisfy: [ :loadout | loadout class == CGPartyWeaponLoadout ] ])
		ifFalse: [ self error: 'Expected an ordered list of confirmed party weapon loadouts' ].
	((IdentitySet withAll: (someLoadouts collect: #actor)) size = someLoadouts size
		and: [ (IdentitySet withAll: (someLoadouts collect: #weapon)) size
				= someLoadouts size ])
		ifFalse: [ self error: 'Expected distinct party actors and active weapons' ]
]
