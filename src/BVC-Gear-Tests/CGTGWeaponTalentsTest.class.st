"
Checks weapon talent generation, scoped stat calculations, and confirmed shot effects.
"
Class {
	#name : 'CGTGWeaponTalentsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGWeaponTalentsTest >> generate: aWeapon withTalent: aLabel [
	| talent |
	talent := catalog named: aLabel among: catalog talents.
	^ release
		generateItem: aWeapon
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 413)
		requests: {CGAttributeRollRequest
					slot: aWeapon attributeLayout majorSlots first
					minimum: 0
					maximum: 0.
				CGTalentSelectionRequest slot: aWeapon talentSlots first talent: talent}
]

{ #category : 'running' }
CGTGWeaponTalentsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'tests' }
CGTGWeaponTalentsTest >> testCloseAndPersonalUsesRangeAndKeepsTheOriginalExpiry [
	| weapon build context |
	weapon := self
			generate: (self weaponNamed: 'ACR')
			withTalent: 'Close & Personal'.
	build := CGGearSet equippedItems: {weapon}.
	context := CGStatContext sourceItem: weapon recipient: #player.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: weapon
				target: #enemy
				at: 1
				facts: {#defeatedTarget -> true}).
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: weapon
				target: #enemy
				at: 2
				facts: {#defeatedTarget -> true.
						#distanceMetres -> 7.1}).
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 100.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: weapon
				target: #enemy
				at: 3
				facts: {#defeatedTarget -> true.
						#distanceMetres -> 7}).
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 130.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: weapon
				target: #enemy
				at: 9
				facts: {#defeatedTarget -> true.
						#distanceMetres -> 6}).
	build advanceConfirmedTimeTo: 12.999.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 130.
	build advanceConfirmedTimeTo: 13.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 100.
	self
		should: [ build
				receiveConfirmedEvent: (CGWeaponHitEvent
						confirmedFrom: weapon
						target: #enemy
						at: 12
						facts: {#defeatedTarget -> true.
								#distanceMetres -> 6}) ]
		raise: Error.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 100.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: weapon
				target: #enemy
				at: 13
				facts: {#defeatedTarget -> true.
						#distanceMetres -> 6}).
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 130
]

{ #category : 'tests' }
CGTGWeaponTalentsTest >> testGenerationUsesSharedPoolsAndOverrides [
	| acr m249 mp7 p90 optimist perfect instance |
	acr := self weaponNamed: 'ACR'.
	m249 := self weaponNamed: 'M249 B'.
	mp7 := self weaponNamed: 'MP7'.
	p90 := self weaponNamed: 'P90'.
	self
		assert: mp7 talentSlots first talentPool
		identicalTo: p90 talentSlots first talentPool.
	self
		assert: (self weaponNamed: 'D50') talentSlots first talentPool
		identicalTo: (self weaponNamed: 'ACS-12') talentSlots first talentPool.
	self
		assert: ((self weaponNamed: 'D50') talentSlots first talentPool members collect: #label)
				asArray
		equals: #('Optimist' 'Preservation' 'In Sync').
	self
		assert: (acr talentSlots first talentPool members collect: #label) asArray
		equals: #('Optimist' 'Fast Hands' 'Preservation' 'In Sync' 'Future Perfect' 'Perpetuation' 'Breadbasket' 'Killer' 'Strained' 'Close & Personal' 'Sadist' 'Eyeless' 'Ignited' 'Vindictive' 'Steady Handed' 'Spike' 'Reformation' 'Flatline' 'Sledgehammer' 'Thunder Strike' 'Pressure Point' 'Streamline' 'Immobilize' 'Soft Spot' 'Head Scratcher' 'Near Sighted' 'On Empty' 'Overflowing' 'Precision Strike' 'Back and Forth' 'Measured' 'Stabilize').
	self
		assert: (m249 talentSlots first talentPool members collect: #label) asArray
		equals: #('Optimist' 'Fast Hands' 'Preservation').
	optimist := catalog named: 'Optimist' among: catalog talents.
	perfect := catalog named: 'Perfect Optimist' among: catalog talents.
	self assert: (optimist relatedTalents identityIncludes: perfect).
	self assert: (perfect relatedTalents identityIncludes: optimist).
	self should: [ self generate: acr withTalent: perfect label ] raise: Error.
	instance := self generate: acr withTalent: optimist label.
	self assert: instance talents first identicalTo: optimist
]

{ #category : 'tests' }
CGTGWeaponTalentsTest >> testKillerKeepsStatePerWeaponAndEncounter [
	| first second build other firstContext secondContext |
	first := self generate: (self weaponNamed: 'ACR') withTalent: 'Killer'.
	second := self generate: (self weaponNamed: 'ACR') withTalent: 'Killer'.
	build := CGGearSet
			equippedItems: {first.
					second}.
	other := CGGearSet equippedItems: {first}.
	firstContext := CGStatContext sourceItem: first recipient: #player.
	secondContext := CGStatContext sourceItem: second recipient: #player.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: first
				target: #enemy
				at: 1
				facts: {#critical -> true.
						#defeatedTarget -> false}).
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: first
				target: #enemy
				at: 2
				facts: {#critical -> false.
						#defeatedTarget -> true}).
	self
		assert: (self
				valueOf: 'Critical Hit Damage'
				base: 0
				in: build
				context: firstContext)
		equals: 0.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: first
				target: #enemy
				at: 3
				facts: {#critical -> true.
						#defeatedTarget -> true}).
	self
		assert: (self
				valueOf: 'Critical Hit Damage'
				base: 0
				in: build
				context: firstContext)
		equals: 0.70.
	self
		assert: (self
				valueOf: 'Critical Hit Damage'
				base: 0
				in: build
				context: secondContext)
		equals: 0.
	other advanceConfirmedTimeTo: 3.
	self
		assert: (self
				valueOf: 'Critical Hit Damage'
				base: 0
				in: other
				context: firstContext)
		equals: 0.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: second
				target: #enemy
				at: 5
				facts: {#critical -> true.
						#defeatedTarget -> true}).
	build advanceConfirmedTimeTo: 13.
	self
		assert: (self
				valueOf: 'Critical Hit Damage'
				base: 0
				in: build
				context: firstContext)
		equals: 0.
	self
		assert: (self
				valueOf: 'Critical Hit Damage'
				base: 0
				in: build
				context: secondContext)
		equals: 0.70
]

{ #category : 'tests' }
CGTGWeaponTalentsTest >> testLuckyShotReturnsARoundAfterAConfirmedMissFromCover [
	| rifle other build context event effects effect outcome |
	rifle := self generate: (self weaponNamed: 'ACR SS') withTalent: 'Lucky Shot'.
	other := self generate: (self weaponNamed: 'ACR') withTalent: 'Optimist'.
	build := CGGearSet
			equippedItems: {rifle.
					other}.
	context := CGStatContext sourceItem: rifle recipient: #player.
	self
		assert: (self
				valueOf: 'Magazine Capacity'
				base: 20
				in: build
				context: context)
		equals: 24.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponShotEvent
						confirmedFrom: other
						target: nil
						hit: false
						inCover: true
						at: 1)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponShotEvent
						confirmedFrom: rifle
						target: nil
						hit: false
						inCover: false
						at: 2)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponShotEvent
						confirmedFrom: rifle
						target: #enemy
						hit: true
						inCover: true
						at: 3)) isEmpty.
	event := CGWeaponShotEvent
			confirmedFrom: rifle
			target: nil
			hit: false
			inCover: true
			at: 4.
	effects := build receiveConfirmedEvent: event.
	self assert: effects size equals: 1.
	effect := effects first.
	self assert: effect kind equals: #restoreMagazineRounds.
	self assert: effect target identicalTo: rifle.
	self assert: effect value equals: 1.
	self assert: effect event identicalTo: event.
	self assert: (build receiveConfirmedEvent: event) isEmpty.
	outcome := effect confirmedAt: 5.
	self assert: outcome kind equals: #magazineRoundsRestored.
	self assert: outcome cause identicalTo: effect.
	self assert: (build receiveConfirmedEvent: outcome) isEmpty
]

{ #category : 'tests' }
CGTGWeaponTalentsTest >> testNakedUsesArmorFactsAndItsOwnDuration [
	| rifleType perfect ordinaryItem perfectItem build ordinaryContext perfectContext |
	catalog := ThatGameCatalog buildCatalog.
	rifleType := catalog named: 'Marksman Rifle' among: catalog itemTypes.
	perfect := catalog
			define: CGWeapon
			named: 'Test Perfectly Naked Rifle'
			configure: [ :weapon | 
				weapon
					type: rifleType;
					talentSlots: {CGTalentSlot fixed: (catalog named: 'Perfectly Naked' among: catalog talents)} ].
	release := CGCatalogServer new publish: catalog.
	ordinaryItem := self
			generate: (self weaponNamed: 'M700 Carbon')
			withTalent: 'Naked'.
	perfectItem := self generate: perfect withTalent: 'Perfectly Naked'.
	build := CGGearSet
			equippedItems: {ordinaryItem.
					perfectItem}.
	ordinaryContext := CGStatContext sourceItem: ordinaryItem recipient: #player.
	perfectContext := CGStatContext sourceItem: perfectItem recipient: #player.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: ordinaryItem
				target: #enemy
				at: 1
				facts: #()).
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: ordinaryItem
				target: #enemy
				at: 2
				facts: {#targetArmored -> true}).
	self
		assert: (self
				valueOf: 'Headshot Damage'
				base: 0
				in: build
				context: ordinaryContext)
		equals: 0.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: ordinaryItem
				target: #enemy
				at: 3
				facts: {#targetArmored -> false}).
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: perfectItem
				target: #enemy
				at: 3
				facts: {#targetArmored -> false}).
	self
		assert: (self
				valueOf: 'Headshot Damage'
				base: 0
				in: build
				context: ordinaryContext)
		equals: 0.50.
	build advanceConfirmedTimeTo: 8.
	self
		assert: (self
				valueOf: 'Headshot Damage'
				base: 0
				in: build
				context: ordinaryContext)
		equals: 0.
	self
		assert: (self
				valueOf: 'Headshot Damage'
				base: 0
				in: build
				context: perfectContext)
		equals: 0.50.
	build advanceConfirmedTimeTo: 11.
	self
		assert: (self
				valueOf: 'Headshot Damage'
				base: 0
				in: build
				context: perfectContext)
		equals: 0
]

{ #category : 'tests' }
CGTGWeaponTalentsTest >> testOnEmptyRequiresAConfirmedReloadFromEmpty [
	| weapon build context |
	weapon := self generate: (self weaponNamed: 'ACR') withTalent: 'On Empty'.
	build := CGGearSet equippedItems: {weapon}.
	context := CGStatContext sourceItem: weapon recipient: #player.
	build
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #weaponReloaded
				source: weapon
				target: nil
				at: 1).
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: weapon
				roundsBeforeReload: 1
				at: 2).
	self
		assert: (self
				valueOf: 'Weapon Handling'
				base: 0
				in: build
				context: context)
		equals: 0.
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: weapon
				roundsBeforeReload: 0
				at: 3).
	self
		assert: (self
				valueOf: 'Weapon Handling'
				base: 0
				in: build
				context: context)
		equals: 0.60.
	build advanceConfirmedTimeTo: 13.
	self
		assert: (self
				valueOf: 'Weapon Handling'
				base: 0
				in: build
				context: context)
		equals: 0
]

{ #category : 'tests' }
CGTGWeaponTalentsTest >> testOptimistCountsWholeTenthsMissing [
	| rifle build context |
	rifle := self generate: (self weaponNamed: 'ACR') withTalent: 'Optimist'.
	build := CGGearSet equippedItems: {rifle}.
	context := CGWeaponStatContext sourceItem: rifle recipient: #player.
	context magazineCapacity: 30 remaining: 28.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 100.
	context magazineCapacity: 30 remaining: 27.
	self
		assert: ((self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context) - 103.5) abs < 0.000001.
	context magazineCapacity: 30 remaining: 24.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 107.
	self should: [ context magazineCapacity: 30 remaining: 31 ] raise: Error
]

{ #category : 'tests' }
CGTGWeaponTalentsTest >> testOutsiderGrantsBothStatsOnDefeat [
	| weapon build context |
	weapon := self generate: (self weaponNamed: 'MP7') withTalent: 'Outsider'.
	build := CGGearSet equippedItems: {weapon}.
	context := CGStatContext sourceItem: weapon recipient: #player.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: weapon
				target: #enemy
				at: 1
				facts: {#defeatedTarget -> true}).
	self
		assert: (self
				valueOf: 'Optimal Range'
				base: 20
				in: build
				context: context)
		equals: 40.
	self
		assert: (self
				valueOf: 'Accuracy'
				base: 0.50
				in: build
				context: context)
		equals: 1.50.
	build advanceConfirmedTimeTo: 11.
	self
		assert: (self
				valueOf: 'Optimal Range'
				base: 20
				in: build
				context: context)
		equals: 20.
	self
		assert: (self
				valueOf: 'Accuracy'
				base: 0.50
				in: build
				context: context)
		equals: 0.50
]

{ #category : 'tests' }
CGTGWeaponTalentsTest >> testPassiveHandlingModifiersStayWithTheirWeapon [
	| rifle lmg build context |
	rifle := self generate: (self weaponNamed: 'ACR') withTalent: 'Near Sighted'.
	lmg := self generate: (self weaponNamed: 'IWI NEGEV') withTalent: 'Unhinged'.
	build := CGGearSet
			equippedItems: {rifle.
					lmg}.
	context := CGStatContext sourceItem: rifle recipient: #player.
	self
		assert: ((self
				valueOf: 'Stability'
				base: 0.3
				in: build
				context: context) - 1.1) abs < 0.000001.
	self
		assert: (self
				valueOf: 'Optimal Range'
				base: 30
				in: build
				context: context)
		equals: 19.5.
	context := CGStatContext sourceItem: lmg recipient: #player.
	self
		assert: (self
				valueOf: 'Stability'
				base: 0.5
				in: build
				context: context)
		equals: 0.25.
	self
		assert: (self
				valueOf: 'Accuracy'
				base: 0.5
				in: build
				context: context)
		equals: 0.25.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 118
]

{ #category : 'tests' }
CGTGWeaponTalentsTest >> testPerfectVariantsUseTheirOwnValues [
	| rifleType ranger optimist rangerItem optimistItem build context |
	catalog := ThatGameCatalog buildCatalog.
	rifleType := catalog named: 'Rifle' among: catalog itemTypes.
	ranger := catalog
			define: CGWeapon
			named: 'Test Perfect Ranger Rifle'
			configure: [ :weapon | 
				weapon
					type: rifleType;
					talentSlots: {CGTalentSlot fixed: (catalog named: 'Perfect Ranger' among: catalog talents)} ].
	optimist := catalog
			define: CGWeapon
			named: 'Test Perfect Optimist Rifle'
			configure: [ :weapon | 
				weapon
					type: rifleType;
					talentSlots: {CGTalentSlot fixed: (catalog named: 'Perfect Optimist' among: catalog talents)} ].
	release := CGCatalogServer new publish: catalog.
	rangerItem := self generate: ranger withTalent: 'Perfect Ranger'.
	optimistItem := self generate: optimist withTalent: 'Perfect Optimist'.
	build := CGGearSet
			equippedItems: {rangerItem.
					optimistItem}.
	context := CGWeaponStatContext sourceItem: rangerItem recipient: #player.
	context distanceMetres: 3.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 102.
	context := CGWeaponStatContext sourceItem: optimistItem recipient: #player.
	context magazineCapacity: 30 remaining: 27.
	self
		assert: ((self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context) - 104.5) abs < 0.000001
]

{ #category : 'tests' }
CGTGWeaponTalentsTest >> testRangerAmplifiesOnlyCompleteIntervalsForItsWeapon [
	| rifle other build context |
	rifle := self generate: (self weaponNamed: 'Classic M1A') withTalent: 'Ranger'.
	other := self generate: (self weaponNamed: 'ACR') withTalent: 'Optimist'.
	build := CGGearSet
			equippedItems: {rifle.
					other}.
	context := CGWeaponStatContext sourceItem: rifle recipient: #player.
	context distanceMetres: 3.99.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 100.
	context distanceMetres: 4.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 102.
	context distanceMetres: 12.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 106.
	context := CGWeaponStatContext sourceItem: other recipient: #player.
	context distanceMetres: 12.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 100
]

{ #category : 'tests' }
CGTGWeaponTalentsTest >> testTargetTalentsRequireTheRelevantFact [
	| behind pressure build context |
	behind := self generate: (self weaponNamed: 'ACR SS') withTalent: 'Behind You'.
	pressure := self
			generate: (self weaponNamed: 'ACR')
			withTalent: 'Pressure Point'.
	build := CGGearSet
			equippedItems: {behind.
					pressure}.
	context := CGWeaponStatContext sourceItem: behind recipient: #player.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 100.
	context targetingWearer: true.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 100.
	context targetingWearer: false.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 120.
	context := CGWeaponStatContext sourceItem: pressure recipient: #player.
	context statusAffected: false.
	self
		assert: (self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context)
		equals: 100.
	context statusAffected: true.
	self
		assert: ((self
				valueOf: 'Weapon Damage'
				base: 100
				in: build
				context: context) - 115) abs < 0.000001
]

{ #category : 'support' }
CGTGWeaponTalentsTest >> valueOf: aStat base: aBase in: aBuild context: aContext [
	| attribute |
	attribute := catalog named: aStat among: catalog attributes.
	^ (aBuild
		calculateStat: (catalog statRuleFor: attribute)
		base: aBase
		context: aContext) value
]

{ #category : 'support' }
CGTGWeaponTalentsTest >> weaponNamed: aName [
	^ catalog named: aName among: catalog items
]
