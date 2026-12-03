"
Verifies empty reload thresholds and the linked magazine capacity effect.
"
Class {
	#name : 'CGTGOverflowingTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGOverflowingTest >> reload: aWeapon from: rounds at: aTime [
	^ CGWeaponReloadEvent
		confirmedFrom: aWeapon
		roundsBeforeReload: rounds
		at: aTime
]

{ #category : 'running' }
CGTGOverflowingTest >> setUp [
	| talent |
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	talent := catalog named: 'Perfectly Overflowing' among: catalog talents.
	catalog
		define: CGWeapon
		named: 'Test Perfectly Overflowing Weapon'
		configure: [ :item | 
			item
				type: (catalog named: 'Assault Rifle' among: catalog itemTypes);
				talentSlots: {CGTalentSlot fixed: talent} ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'tests' }
CGTGOverflowingTest >> testCapacityGrantLeavesTheBaseValueToTheHost [
	| weapon build context capacity rule effects |
	weapon := self weaponNamed: 'ACR' talent: 'Overflowing'.
	build := CGGearSet equippedItems: {weapon}.
	context := CGStatContext sourceItem: weapon recipient: #player.
	capacity := catalog named: 'Magazine Capacity' among: catalog attributes.
	rule := catalog statRuleFor: capacity.
	2
		timesRepeat: [ build
				receiveConfirmedEvent: (self
						reload: weapon
						from: 0
						at: 1) ].
	effects := build
			receiveConfirmedEvent: (self
					reload: weapon
					from: 0
					at: 2).
	self assert: effects size equals: 1.
	self
		assert: (build
				calculateStat: rule
				base: 30
				context: context) value
		equals: 30.
	self
		assert: (build
				calculateStat: rule
				base: 30 * effects first value
				context: context) value
		equals: 60
]

{ #category : 'tests' }
CGTGOverflowingTest >> testEachVariantIssuesOneCapacityGrantAtItsOwnThreshold [
	#(#('ACR' 'Overflowing' 3) #('Test Perfectly Overflowing Weapon' 'Perfectly Overflowing' 2))
		do: [ :example | 
			| weapon build reload issued grant confirmation |
			weapon := self weaponNamed: example first talent: example second.
			build := CGGearSet equippedItems: {weapon}.
			example third - 1
				timesRepeat: [ self
						assert: (build
								receiveConfirmedEvent: (self
										reload: weapon
										from: 0
										at: 1)) isEmpty ].
			reload := self
					reload: weapon
					from: 0
					at: 2.
			issued := build receiveConfirmedEvent: reload.
			self assert: issued size equals: 1.
			grant := issued first.
			self assert: grant kind equals: #grantBaseMagazineCapacityMultiplier.
			self assert: grant value equals: 2.
			self assert: grant target identicalTo: weapon.
			self assert: grant origin identicalTo: weapon.
			self assert: grant event identicalTo: reload.
			self assert: (build receiveConfirmedEvent: reload) isEmpty.
			confirmation := grant confirmedAt: 3.
			self assert: confirmation kind equals: #baseMagazineCapacityMultiplierApplied.
			self assert: confirmation cause identicalTo: grant.
			self assert: (build receiveConfirmedEvent: confirmation) isEmpty.
			self assert: build gameplayOutcomes last event identicalTo: confirmation.
			example third - 1
				timesRepeat: [ self
						assert: (build
								receiveConfirmedEvent: (self
										reload: weapon
										from: 0
										at: 4)) isEmpty ].
			self
				assert: (build
						receiveConfirmedEvent: (self
								reload: weapon
								from: 0
								at: 5)) size
				equals: 1 ]
]

{ #category : 'tests' }
CGTGOverflowingTest >> testPartialAndOtherWeaponReloadsLeaveTheCountIntact [
	| weapon other build separateBuild |
	weapon := self weaponNamed: 'ACR' talent: 'Overflowing'.
	other := self weaponNamed: 'ACR' talent: 'Overflowing'.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	separateBuild := CGGearSet equippedItems: {weapon}.
	self
		assert: (build
				receiveConfirmedEvent: (self
						reload: weapon
						from: 0
						at: 1)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						reload: other
						from: 0
						at: 2)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						reload: weapon
						from: 1
						at: 3)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						reload: weapon
						from: 0
						at: 4)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						reload: weapon
						from: 0
						at: 5)) size
		equals: 1.
	self
		assert: (build
				receiveConfirmedEvent: (self
						reload: other
						from: 0
						at: 6)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						reload: other
						from: 0
						at: 7)) size
		equals: 1.
	self
		assert: (separateBuild
				receiveConfirmedEvent: (self
						reload: weapon
						from: 0
						at: 8)) isEmpty
]

{ #category : 'support' }
CGTGOverflowingTest >> weaponNamed: aLabel talent: talentLabel [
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
