"
Exercises gadget tiers, overcharge and cross-build Vindictive effects.
"
Class {
	#name : 'CGTGSupportWeaponTalentsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGSupportWeaponTalentsTest >> gadgetTierWithBase: baseTier in: build [
	^ (build
		calculateStat: (self statRuleNamed: 'Gadget Tier')
		base: baseTier
		context: (CGStatContext sourceItem: nil recipient: #attacker)) value
]

{ #category : 'support' }
CGTGSupportWeaponTalentsTest >> recordDefeatFrom: weapon notionalBaseTier: baseTier in: build at: aTime [
	| before |
	build advanceConfirmedTimeTo: aTime.
	before := self gadgetTierWithBase: baseTier in: build.
	^ build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: weapon
				target: #enemy
				at: aTime
				facts: {#defeatedTarget -> true.
						#gadgetTierBeforeDefeat -> before})
]

{ #category : 'running' }
CGTGSupportWeaponTalentsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	#('Future Perfection' 'Future Perfection (Scalpel)' 'Perfectly Vindictive')
		do: [ :label | 
			| talent |
			talent := catalog named: label among: catalog talents.
			catalog
				define: CGWeapon
				named: 'Test ' , label
				configure: [ :item | 
					item
						type: (catalog named: 'Rifle' among: catalog itemTypes);
						talentSlots: {CGTalentSlot fixed: talent} ] ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGSupportWeaponTalentsTest >> statRuleNamed: aLabel [
	^ catalog statRuleFor: (catalog named: aLabel among: catalog attributes)
]

{ #category : 'tests' }
CGTGSupportWeaponTalentsTest >> testFuturePerfectProfilesCapAndExpireIndividualStacks [
	{{'ACR SS'.
			'Future Perfect'.
			15.
			3}.
		{'Test Future Perfection'.
			'Future Perfection'.
			19.
			4}.
		{'Test Future Perfection (Scalpel)'.
			'Future Perfection (Scalpel)'.
			19.
			3}}
		do: [ :profile | 
			| weapon build |
			weapon := self weaponNamed: profile first withTalent: profile second.
			build := CGGearSet equippedItems: {weapon}.
			1
				to: 5
				do: [ :time | 
					self
						assert: (self
								recordDefeatFrom: weapon
								notionalBaseTier: 0
								in: build
								at: time) isEmpty ].
			self assert: (self gadgetTierWithBase: 0 in: build) equals: profile fourth.
			build advanceConfirmedTimeTo: 1 + profile third.
			self
				assert: (self gadgetTierWithBase: 0 in: build)
				equals: profile fourth - 1.
			build advanceConfirmedTimeTo: profile fourth + profile third.
			self assert: (self gadgetTierWithBase: 0 in: build) equals: 0 ]
]

{ #category : 'tests' }
CGTGSupportWeaponTalentsTest >> testFuturePerfectTriggersOverchargeOnlyOnADefeatAlreadyAtTierSix [
	| weapon other build effect |
	weapon := self weaponNamed: 'ACR SS' withTalent: 'Future Perfect'.
	other := self weaponNamed: 'ACR SS' withTalent: 'Optimist'.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	self
		assert: (self
				recordDefeatFrom: other
				notionalBaseTier: 6
				in: build
				at: 0) isEmpty.
	self
		assert: (self
				recordDefeatFrom: weapon
				notionalBaseTier: 5
				in: build
				at: 1) isEmpty.
	self assert: (self gadgetTierWithBase: 5 in: build) equals: 6.
	effect := (self
			recordDefeatFrom: weapon
			notionalBaseTier: 5
			in: build
			at: 2) first.
	self assert: effect kind equals: #overchargeGadgets.
	self assert: effect origin identicalTo: weapon.
	self assert: effect event time equals: 2.
	self assert: effect value equals: 15.
	self
		assert: (self
				recordDefeatFrom: weapon
				notionalBaseTier: 6
				in: build
				at: 91) isEmpty.
	self
		assert: (self
				recordDefeatFrom: weapon
				notionalBaseTier: 6
				in: build
				at: 92) first kind
		equals: #overchargeGadgets
]

{ #category : 'tests' }
CGTGSupportWeaponTalentsTest >> testPerfectlyVindictiveUsesItsOwnRangeAndSnapshotsOrderedDistances [
	| weapon build first second distances hit effects |
	weapon := self
			weaponNamed: 'Test Perfectly Vindictive'
			withTalent: 'Perfectly Vindictive'.
	build := CGGearSet equippedItems: {weapon}.
	first := #atLimit -> 20.
	second := #nearer -> 12.
	distances := {first.
			second.
			#tooFar -> 20.1}.
	hit := self
			vindictiveHitFrom: weapon
			statusAffected: true
			allies: distances
			at: 1.
	first value: 100.
	(hit factAt: #allyDistances) second value: 100.
	effects := build receiveConfirmedEvent: hit.
	self
		assert: (effects collect: #target) asArray
		equals: #(#attacker #atLimit #nearer).
	self assert: (effects last value collect: #magnitude) equals: #(0.21 0.21).
	self
		assert: (build
				calculateStat: (self statRuleNamed: 'Critical Hit Chance')
				base: 0.1
				context: (CGStatContext sourceItem: weapon recipient: #attacker)) value
		closeTo: 0.1
]

{ #category : 'tests' }
CGTGSupportWeaponTalentsTest >> testVindictiveSuppliesOneTimedGrantForEachEligibleRecipient [
	| weapon build hit effects ally allyBuild context chance damage |
	weapon := self weaponNamed: 'ACR SS' withTalent: 'Vindictive'.
	build := CGGearSet equippedItems: {weapon}.
	ally := Object new.
	self
		assert: (build
				receiveConfirmedEvent: (self
						vindictiveHitFrom: weapon
						statusAffected: false
						allies: {ally -> 15}
						at: 1)) isEmpty.
	hit := self
			vindictiveHitFrom: weapon
			statusAffected: true
			allies: {ally -> 15.
					#farAway -> 15.1.
					#attacker -> 0}
			at: 2.
	effects := build receiveConfirmedEvent: hit.
	self
		assert: (effects collect: #target) asArray
		equals: {#attacker.
				ally}.
	self assert: effects last event identicalTo: hit.
	self assert: effects last origin identicalTo: weapon.
	self assert: effects last expiresAt equals: 22.
	self
		assert: (build
				receiveConfirmedEvent: (self
						vindictiveHitFrom: weapon
						statusAffected: true
						allies: #()
						at: 21)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						vindictiveHitFrom: weapon
						statusAffected: true
						allies: #()
						at: 22)) size
		equals: 1.
	allyBuild := CGGearSet equippedItems: #().
	context := CGStatContext sourceItem: nil recipient: ally.
	chance := self statRuleNamed: 'Critical Hit Chance'.
	damage := self statRuleNamed: 'Critical Hit Damage'.
	allyBuild advanceConfirmedTimeTo: 1.
	self
		assert: (allyBuild
				calculateStat: chance
				base: 0.1
				context: context
				applyingTimedEffects: effects) value
		closeTo: 0.1.
	allyBuild advanceConfirmedTimeTo: 2.
	self
		assert: (allyBuild
				calculateStat: chance
				base: 0.1
				context: context
				applyingTimedEffects: effects , effects) value
		closeTo: 0.26.
	self
		assert: (allyBuild
				calculateStat: damage
				base: 0.5
				context: context
				applyingTimedEffects: effects) value
		closeTo: 0.66.
	self
		assert: (allyBuild
				calculateStat: chance
				base: 0.1
				context: (CGStatContext sourceItem: nil recipient: #farAway)
				applyingTimedEffects: effects) value
		closeTo: 0.1.
	allyBuild advanceConfirmedTimeTo: 22.
	self
		assert: (allyBuild
				calculateStat: damage
				base: 0.5
				context: context
				applyingTimedEffects: effects) value
		closeTo: 0.5
]

{ #category : 'tests' }
CGTGSupportWeaponTalentsTest >> testWeaponHitRejectsDuplicateAllyAndOutOfRangeTier [
	self
		should: [ self
				vindictiveHitFrom: #weapon
				statusAffected: true
				allies: {#friend -> 7.
						#friend -> 8}
				at: 1 ]
		raise: Error.
	self
		should: [ CGWeaponHitEvent
				confirmedFrom: #weapon
				target: #enemy
				at: 1
				facts: {#gadgetTierBeforeDefeat -> 7} ]
		raise: Error
]

{ #category : 'support' }
CGTGSupportWeaponTalentsTest >> vindictiveHitFrom: weapon statusAffected: isAffected allies: allies at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: weapon
		target: #enemy
		at: aTime
		facts: {#defeatedTarget -> true.
				#targetStatusAffected -> isAffected.
				#attacker -> #attacker.
				#allyDistances -> allies}
]

{ #category : 'support' }
CGTGSupportWeaponTalentsTest >> weaponNamed: aLabel withTalent: talentLabel [
	| definition talent |
	definition := catalog named: aLabel among: catalog items.
	talent := catalog named: talentLabel among: catalog talents.
	^ release
		generateItem: definition
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 19)
		requests: {CGTalentSelectionRequest
					slot: definition talentSlots first
					talent: talent}
]
