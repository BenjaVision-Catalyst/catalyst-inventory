"
Checks Preservation and Salvage attribution, profiles and follow-on effects.
"
Class {
	#name : 'CGTGWeaponDefeatTalentsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGWeaponDefeatTalentsTest >> hitFrom: aWeapon facts: facts at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: facts
]

{ #category : 'support' }
CGTGWeaponDefeatTalentsTest >> preservationEffectFrom: aWeapon headshot: aBoolean at: aTime in: aBuild [
	^ (aBuild
		receiveConfirmedEvent: (self
				hitFrom: aWeapon
				facts: {#defeatedTarget -> true.
						#headshot -> aBoolean}
				at: aTime)) first
]

{ #category : 'running' }
CGTGWeaponDefeatTalentsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	#('Perfect Preservation' 'Perfect Salvage')
		do: [ :label | 
			| talent |
			talent := catalog named: label among: catalog talents.
			catalog
				define: CGWeapon
				named: 'Test ' , label
				configure: [ :item | 
					item
						type: (catalog named: 'Pistol' among: catalog itemTypes);
						talentSlots: {CGTalentSlot fixed: talent} ] ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'tests' }
CGTGWeaponDefeatTalentsTest >> testPreservationRepairsTheWearerWithItsOwnAmounts [
	| standard perfect unrelated build repair |
	standard := self weaponNamed: 'D50' talent: 'Preservation'.
	perfect := self
			weaponNamed: 'Test Perfect Preservation'
			talent: 'Perfect Preservation'.
	unrelated := self weaponNamed: 'D50' talent: 'Optimist'.
	build := CGGearSet
			equippedItems: {standard.
					perfect.
					unrelated}.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: unrelated
						facts: {#defeatedTarget -> true.
								#headshot -> true}
						at: 1)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: standard
						facts: {#defeatedTarget -> false.
								#headshot -> true}
						at: 2)) isEmpty.
	repair := self
			preservationEffectFrom: standard
			headshot: false
			at: 3
			in: build.
	self assert: repair kind equals: #repairArmor.
	self assert: repair target identicalTo: build.
	self assert: repair origin identicalTo: standard.
	self assert: repair value fraction closeTo: 0.10.
	self assert: repair value durationSeconds equals: 5.
	repair := self
			preservationEffectFrom: standard
			headshot: true
			at: 4
			in: build.
	self assert: repair value fraction closeTo: 0.20.
	repair := self
			preservationEffectFrom: perfect
			headshot: false
			at: 5
			in: build.
	self assert: repair value fraction closeTo: 0.15.
	repair := self
			preservationEffectFrom: perfect
			headshot: true
			at: 6
			in: build.
	self assert: repair value fraction closeTo: 0.30.
	self assert: repair value durationSeconds equals: 5
]

{ #category : 'tests' }
CGTGWeaponDefeatTalentsTest >> testRepairConfirmationPreservesTheDefeatAndRecipient [
	| weapon build unrelatedBuild hit repair confirmation |
	weapon := self weaponNamed: 'D50' talent: 'Preservation'.
	build := CGGearSet equippedItems: {weapon}.
	unrelatedBuild := CGGearSet equippedItems: {weapon}.
	hit := self
			hitFrom: weapon
			facts: {#defeatedTarget -> true}
			at: 1.
	repair := (build receiveConfirmedEvent: hit) first.
	self assert: repair event identicalTo: hit.
	self assert: (build receiveConfirmedEvent: hit) isEmpty.
	confirmation := repair confirmedAt: 2.
	self assert: confirmation kind equals: #armorRepairStarted.
	self assert: confirmation cause identicalTo: repair.
	self assert: confirmation source identicalTo: build.
	self
		should: [ unrelatedBuild receiveConfirmedEvent: confirmation ]
		raise: Error.
	self assert: (build receiveConfirmedEvent: confirmation) isEmpty
]

{ #category : 'tests' }
CGTGWeaponDefeatTalentsTest >> testSalvageUsesTheSuppliedSampleAndTheProfilesOwnBoundary [
	| standard perfect build hit refill |
	standard := self weaponNamed: 'M1911' talent: 'Salvage'.
	perfect := self weaponNamed: 'Test Perfect Salvage' talent: 'Perfect Salvage'.
	build := CGGearSet
			equippedItems: {standard.
					perfect}.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: standard
						facts: {#defeatedTarget -> true}
						at: 1)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: standard
						facts: {#defeatedTarget -> false.
								#refillSample -> 0.1}
						at: 2)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: standard
						facts: {#defeatedTarget -> true.
								#refillSample -> 0.70}
						at: 3)) isEmpty.
	hit := self
			hitFrom: standard
			facts: {#defeatedTarget -> true.
					#refillSample -> 0.69}
			at: 4.
	refill := (build receiveConfirmedEvent: hit) first.
	self assert: refill kind equals: #refillMagazine.
	self assert: refill target identicalTo: standard.
	self assert: refill event identicalTo: hit.
	self assert: (build receiveConfirmedEvent: hit) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: perfect
						facts: {#defeatedTarget -> true.
								#refillSample -> 0.85}
						at: 5)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: perfect
						facts: {#defeatedTarget -> true.
								#refillSample -> 0.84}
						at: 6)) size
		equals: 1.
	#(-0.1 1 'invalid')
		do: [ :sample | 
			self
				should: [ self
						hitFrom: perfect
						facts: {#defeatedTarget -> true.
								#refillSample -> sample}
						at: 7 ]
				raise: Error ]
]

{ #category : 'support' }
CGTGWeaponDefeatTalentsTest >> weaponNamed: aLabel talent: talentLabel [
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
