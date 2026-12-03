"
Checks shared and independent stack expiry, caps and Perfect weapon talent values.
"
Class {
	#name : 'CGTGStackingTalentsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGStackingTalentsTest >> damageFor: aWeapon in: aBuild [
	| damage rule |
	damage := catalog named: 'Weapon Damage' among: catalog attributes.
	rule := catalog statRuleFor: damage.
	^ (aBuild
		calculateStat: rule
		base: 100
		context: (CGStatContext sourceItem: aWeapon recipient: #player)) value
]

{ #category : 'support' }
CGTGStackingTalentsTest >> generate: aWeapon withTalent: aLabel [
	| talent |
	talent := catalog named: aLabel among: catalog talents.
	^ release
		generateItem: aWeapon
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 19)
		requests: {CGAttributeRollRequest
					slot: aWeapon attributeLayout majorSlots first
					minimum: 0
					maximum: 0.
				CGTalentSelectionRequest slot: aWeapon talentSlots first talent: talent}
]

{ #category : 'running' }
CGTGStackingTalentsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'tests' }
CGTGStackingTalentsTest >> testOverwhelmKeepsIndependentExpiriesAtCap [
	| weapon build |
	weapon := self
			generate: (catalog named: 'Stoner LAMG' among: catalog items)
			withTalent: 'Overwhelm'.
	build := CGGearSet equippedItems: {weapon}.
	build
		receiveConfirmedEvent: (CGWeaponSuppressionEvent
				confirmedFrom: weapon
				target: #enemy
				previouslySuppressed: true
				at: 1).
	self assert: (self damageFor: weapon in: build) equals: 100.
	2
		to: 6
		do: [ :seconds | 
			build
				receiveConfirmedEvent: (CGWeaponSuppressionEvent
						confirmedFrom: weapon
						target: #enemy
						previouslySuppressed: false
						at: seconds) ].
	self assert: (self damageFor: weapon in: build) equals: 140.
	build advanceConfirmedTimeTo: 14.
	self assert: (self damageFor: weapon in: build) equals: 130.
	build
		receiveConfirmedEvent: (CGWeaponSuppressionEvent
				confirmedFrom: weapon
				target: #enemy
				previouslySuppressed: false
				at: 14).
	self assert: (self damageFor: weapon in: build) equals: 140.
	build advanceConfirmedTimeTo: 15.
	self assert: (self damageFor: weapon in: build) equals: 130
]

{ #category : 'tests' }
CGTGStackingTalentsTest >> testPerfectTalentsHaveTheirOwnStackValues [
	{{'Perfect Rifleman'.
			'Rifle'.
			7.
			166.
			[ :weapon :time | 
			CGWeaponHitEvent
				confirmedFrom: weapon
				target: #enemy
				at: time
				facts: {#headshot -> true} ]}.
		{'Perfect Overwhelm'.
			'Light Machine Gun'.
			5.
			148.
			[ :weapon :time | 
			CGWeaponSuppressionEvent
				confirmedFrom: weapon
				target: #enemy
				previouslySuppressed: false
				at: time ]}.
		{'Perfect Pumped Up'.
			'Shotgun'.
			6.
			130.
			[ :weapon :time | 
			CGWeaponReloadEvent
				confirmedFrom: weapon
				roundsBeforeReload: 0
				at: time ]}}
		do: [ :example | 
			| type talent definition weapon build |
			catalog := ThatGameCatalog buildCatalog.
			type := catalog named: example second among: catalog itemTypes.
			talent := catalog named: example first among: catalog talents.
			definition := catalog
					define: CGWeapon
					named: 'Test ' , talent label
					configure: [ :item | 
						item
							type: type;
							talentSlots: {CGTalentSlot fixed: talent} ].
			release := CGCatalogServer new publish: catalog.
			weapon := self generate: definition withTalent: talent label.
			build := CGGearSet equippedItems: {weapon}.
			1
				to: example third
				do: [ :index | build receiveConfirmedEvent: (example fifth value: weapon value: index / 10) ].
			self
				assert: ((self damageFor: weapon in: build) - example fourth) abs < 0.000001 ]
]

{ #category : 'tests' }
CGTGStackingTalentsTest >> testPumpedUpCapsAndExpiresReloadStacksIndividually [
	| weapon build |
	weapon := self
			generate: (catalog named: 'Tactical Super 90 SBS' among: catalog items)
			withTalent: 'Pumped Up'.
	build := CGGearSet equippedItems: {weapon}.
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: weapon
				roundsBeforeReload: 2
				at: 1 / 10).
	self assert: ((self damageFor: weapon in: build) - 101.2) abs < 0.000001.
	2
		to: 26
		do: [ :index | 
			build
				receiveConfirmedEvent: (CGWeaponReloadEvent
						confirmedFrom: weapon
						roundsBeforeReload: 0
						at: index / 10) ].
	self assert: ((self damageFor: weapon in: build) - 130) abs < 0.000001.
	build advanceConfirmedTimeTo: 101 / 10.
	self assert: ((self damageFor: weapon in: build) - 128.8) abs < 0.000001.
	build advanceConfirmedTimeTo: 125 / 10.
	self assert: (self damageFor: weapon in: build) equals: 100
]

{ #category : 'tests' }
CGTGStackingTalentsTest >> testRiflemanRefreshesAllStacksAtCap [
	| weapon build event |
	weapon := self
			generate: (catalog named: 'ACR SS' among: catalog items)
			withTalent: 'Rifleman'.
	build := CGGearSet equippedItems: {weapon}.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: weapon
				target: #enemy
				at: 1
				facts: {#headshot -> false}).
	self assert: (self damageFor: weapon in: build) equals: 100.
	2
		to: 6
		do: [ :seconds | 
			build
				receiveConfirmedEvent: (CGWeaponHitEvent
						confirmedFrom: weapon
						target: #enemy
						at: seconds
						facts: {#headshot -> true}) ].
	self assert: (self damageFor: weapon in: build) equals: 150.
	event := CGWeaponHitEvent
			confirmedFrom: weapon
			target: #enemy
			at: 10
			facts: {#headshot -> true}.
	build receiveConfirmedEvent: event.
	build advanceConfirmedTimeTo: 14.99.
	self assert: (self damageFor: weapon in: build) equals: 150.
	build advanceConfirmedTimeTo: 15.
	self assert: (self damageFor: weapon in: build) equals: 100.
	self assert: (build receiveConfirmedEvent: event) isEmpty.
	build
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: weapon
				target: #enemy
				at: 15
				facts: {#headshot -> true}).
	self assert: ((self damageFor: weapon in: build) - 110) abs < 0.000001
]
