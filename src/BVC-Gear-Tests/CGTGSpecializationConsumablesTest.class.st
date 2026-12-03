Class {
	#name : 'CGTGSpecializationConsumablesTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'fixtures' }
CGTGSpecializationConsumablesTest >> grenadeNamed: aLabel in: catalog [
	^ (catalog named: aLabel among: catalog items)
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 191)
		requests: #()
]

{ #category : 'fixtures' }
CGTGSpecializationConsumablesTest >> kitBuildFor: specializationName using: perkName in: catalog [
	| build specialization |
	specialization := catalog
			named: specializationName
			among: catalog specializations.
	build := CGGearSet equippedItems: #().
	build
		selectSpecialization: specialization
		perks: {specialization perkNamed: perkName}
		confirmedAt: 0.
	self
		assert: build activeArmorKitPerk
		identicalTo: (specialization perkNamed: perkName).
	^ build
]

{ #category : 'fixtures' }
CGTGSpecializationConsumablesTest >> kitUseAt: aTime [
	^ CGArmorKitUseEvent
		confirmedFor: #owner
		kit: #kit
		chanceSample: 0.5
		combatMode: #pve
		at: aTime
]

{ #category : 'tests' }
CGTGSpecializationConsumablesTest >> testClusterGrenadePreservesTheConfirmedDetonationLocationAndFollowOnCause [
	| catalog grenade build detonation issued confirmation |
	catalog := ThatGameCatalog buildCatalog.
	grenade := self grenadeNamed: 'Cluster Grenade' in: catalog.
	build := CGGearSet equippedItems: #().
	build selectSpecialization: grenade item requiredSpecialization confirmedAt: 0.
	build equippedItems: {grenade} confirmedAt: 0.
	detonation := CGGrenadeDetonationEvent
			confirmedFor: grenade
			atLocation: #impactZone
			at: 1.
	issued := (build receiveConfirmedEvent: detonation) first.
	self assert: issued kind equals: #resolveSecondaryDetonations.
	self assert: issued target identicalTo: #impactZone.
	self assert: issued value identicalTo: grenade.
	confirmation := CGGrenadeDetonationEvent
			confirmedSecondaryFor: grenade
			at: 2
			cause: issued.
	self assertEmpty: (build receiveConfirmedEvent: confirmation).
	self assert: build gameplayOutcomes last event cause identicalTo: issued
]

{ #category : 'tests' }
CGTGSpecializationConsumablesTest >> testDistributedRepairAndEmergencyPatchUseTheirConfirmedRecipientsAndRanges [
	| catalog build event effects |
	catalog := ThatGameCatalog buildCatalog.
	build := self
			kitBuildFor: 'Survivalist'
			using: 'Distributed Repair'
			in: catalog.
	event := (self kitUseAt: 1)
			withNearbyAllies: {#near -> 20.
					#far -> 21}
			friendlyProxies: #().
	effects := build receiveConfirmedEvent: event.
	self assert: (effects collect: #target) asArray equals: #(owner near).
	self
		assert: (effects
				allSatisfy: [ :effect | effect value fraction = 1 and: [ effect value durationSeconds = 5 ] ]).
	build := self
			kitBuildFor: 'Technician'
			using: 'Emergency Patch'
			in: catalog.
	event := (self kitUseAt: 1)
			withNearbyAllies: {#near -> 2}
			friendlyProxies: {#turret -> 10.
					#drone -> 11}.
	effects := build receiveConfirmedEvent: event.
	self assert: (effects collect: #target) asArray equals: #(owner turret).
	self
		assert: (effects
				allSatisfy: [ :effect | effect kind == #applyBaseArmorKit and: [ effect value == #kit ] ])
]

{ #category : 'tests' }
CGTGSpecializationConsumablesTest >> testFirewallKitRecoversTwoResourcePoolsOverTheSameDuration [
	| catalog build effects |
	catalog := ThatGameCatalog buildCatalog.
	build := self
			kitBuildFor: 'Firewall'
			using: 'Extracellular Matrix Mesh'
			in: catalog.
	effects := build receiveConfirmedEvent: (self kitUseAt: 2).
	self assert: effects first kind equals: #repairArmor.
	self assert: effects first value fraction equals: 2.
	self assert: effects first value durationSeconds equals: 10.
	self assert: effects second kind equals: #restoreHealthFraction.
	self assert: effects second value equals: 2.
	self assert: effects second durationSeconds equals: 10
]

{ #category : 'tests' }
CGTGSpecializationConsumablesTest >> testGrenadeProfilesApplyTheirOwnStatusToTheConfirmedEligibleTargets [
	| catalog |
	catalog := ThatGameCatalog buildCatalog.
	#(#('Flashbang Grenade' blind enemy) #('Incendiary Grenade' burn enemy) #('EMP Grenade' disrupt electricalAbility) #('Riot Foam Grenade' ensnare enemy) #('Fragmentation Grenade' bleed enemy))
		do: [ :row | 
			| grenade build event effects |
			grenade := self grenadeNamed: row first in: catalog.
			build := CGGearSet equippedItems: #().
			build
				selectSpecialization: grenade item requiredSpecialization
				confirmedAt: 0.
			build equippedItems: {grenade} confirmedAt: 0.
			row third == #electricalAbility
				ifTrue: [ self
						assertEmpty: (build
								receiveConfirmedEvent: (CGGrenadeImpactEvent
										confirmedOn: #person
										from: grenade
										at: 1)) ].
			event := CGGrenadeImpactEvent
					confirmedOn: #target
					kind: row third
					from: grenade
					at: 2.
			effects := build receiveConfirmedEvent: event.
			self assert: effects size equals: 1.
			self assert: effects first value equals: row second.
			self assert: effects first target equals: #target.
			self assert: effects first event identicalTo: event.
			row second == #ensnare
				ifTrue: [ self assert: effects first durationSeconds equals: 3 ] ]
]

{ #category : 'tests' }
CGTGSpecializationConsumablesTest >> testInstantArmorKitsRetainTheirDistinctCleanseArmorAndWeaponHandlingEffects [
	| catalog build effects resistance armor handling |
	catalog := ThatGameCatalog buildCatalog.
	build := self
			kitBuildFor: 'Sharpshooter'
			using: 'Emergency Cleanse'
			in: catalog.
	effects := build receiveConfirmedEvent: (self kitUseAt: 1).
	self assert: effects first value fraction equals: 1.
	self assert: effects first value durationSeconds equals: 0.
	self assert: effects second kind equals: #removeStatusEffects.
	resistance := effects third.
	self assert: resistance value equals: #(bleed poison burn).
	self assert: resistance durationSeconds equals: 20.
	build := self
			kitBuildFor: 'Gunner'
			using: 'Hardened Armor Kits'
			in: catalog.
	effects := build receiveConfirmedEvent: (self kitUseAt: 1).
	self assert: effects first value fraction equals: 1.
	armor := effects second.
	self assert: armor armorFraction closeTo: 0.30.
	self assert: armor durationSeconds equals: 10.
	build := self
			kitBuildFor: 'Demolitionist'
			using: 'Stimulant Patch'
			in: catalog.
	effects := build receiveConfirmedEvent: (self kitUseAt: 1).
	handling := effects second.
	self assert: handling value first magnitude closeTo: 0.30.
	self assert: handling expiresAt equals: 16
]
