Class {
	#name : 'CGTGReserveAmmoTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'fixtures' }
CGTGReserveAmmoTest >> cover: state inCombat: fighting at: time [
	^ CGCombatCoverEvent
		confirmedFor: #owner
		state: state
		allies: #(ally)
		inCombat: fighting
		premadeParty: false
		combatMode: #pve
		at: time
]

{ #category : 'fixtures' }
CGTGReserveAmmoTest >> select: specializationName perk: perkName in: aBuild catalog: catalog [
	| specialization |
	specialization := catalog
			named: specializationName
			among: catalog specializations.
	aBuild
		selectSpecialization: specialization
		perks: {specialization perkNamed: perkName}
		confirmedAt: 0
]

{ #category : 'tests' }
CGTGReserveAmmoTest >> testRoundAfterRoundGrantsFiveRoundsPerClassAfterQualificationAndAFullInterval [
	| catalog build grants |
	catalog := ThatGameCatalog buildCatalog.
	build := CGGearSet equippedItems: #().
	self
		select: 'Sharpshooter'
		perk: 'Round After Round'
		in: build
		catalog: catalog.
	build
		receiveConfirmedEvent: (self
				cover: #inCover
				inCombat: false
				at: 5).
	self assertEmpty: (build receiveConfirmedTimeTickAt: 25).
	self assertEmpty: (build receiveConfirmedTimeTickAt: 34).
	grants := build receiveConfirmedTimeTickAt: 35.
	self
		assert: (grants collect: #kind) asArray
		equals: #(#grantReserveAmmo #grantReserveAmmo).
	self
		assert: (grants collect: [ :grant | grant value weaponType label asString ]) asSet
		equals: #('Rifle' 'Marksman Rifle') asSet.
	self
		assert: (grants
				allSatisfy: [ :grant | grant target == #owner and: [ grant value rounds = 5 ] ]).
	self assertEmpty: (build receiveConfirmedTimeTickAt: 35).
	build
		receiveConfirmedEvent: (self
				cover: #exposed
				inCombat: false
				at: 40).
	self assertEmpty: (build receiveConfirmedTimeTickAt: 45).
	build
		receiveConfirmedEvent: (self
				cover: #inCover
				inCombat: false
				at: 50).
	self assertEmpty: (build receiveConfirmedTimeTickAt: 79).
	self assert: (build receiveConfirmedTimeTickAt: 80) size equals: 2
]

{ #category : 'tests' }
CGTGReserveAmmoTest >> testScrapingByUsesTheCurrentlyActiveWeaponDuringConfirmedCombatMovement [
	| catalog slot weapon build grants |
	catalog := ThatGameCatalog buildCatalog.
	slot := CGEquipmentSlot primary.
	weapon := (catalog named: 'Police M4' among: catalog items)
			newInstanceAtLevel: 100
			tier: CGItemTier highEnd
			using: (Random seed: 181)
			requests: #().
	build := CGGearSet equipmentSlots: {slot}.
	self
		select: 'Survivalist'
		perk: 'Scraping By'
		in: build
		catalog: catalog.
	build
		equip: weapon
		in: slot
		confirmedAt: 0.
	build activeHandheldSlots: {slot}.
	build
		receiveConfirmedEvent: (self
				cover: #coverToCover
				inCombat: false
				at: 1).
	self assertEmpty: (build receiveConfirmedTimeTickAt: 2).
	build
		receiveConfirmedEvent: (self
				cover: #coverToCover
				inCombat: true
				at: 3).
	self assertEmpty: (build receiveConfirmedTimeTickAt: 3).
	grants := build receiveConfirmedTimeTickAt: 5.
	self assert: grants size equals: 1.
	self assert: grants first value weapon identicalTo: weapon.
	self assert: grants first value rounds equals: 10.
	build
		receiveConfirmedEvent: (self
				cover: #inCover
				inCombat: true
				at: 5).
	self assertEmpty: (build receiveConfirmedTimeTickAt: 6)
]

{ #category : 'tests' }
CGTGReserveAmmoTest >> testSupplyLineAccruesOwnerAndPartyCapacityFractionsFromConfirmedSelection [
	| catalog build grants personal ally confirmation |
	catalog := ThatGameCatalog buildCatalog.
	build := CGGearSet equippedItems: #().
	self
		select: 'Gunner'
		perk: 'Supply Line'
		in: build
		catalog: catalog.
	build
		receiveConfirmedEvent: (self
				cover: #exposed
				inCombat: true
				at: 2).
	self assertEmpty: (build receiveConfirmedTimeTickAt: 59).
	grants := build receiveConfirmedTimeTickAt: 60.
	personal := grants detect: [ :grant | grant target == #owner ].
	ally := grants detect: [ :grant | grant target == #ally ].
	self assert: personal value capacityFraction closeTo: 0.10.
	self assert: ally value capacityFraction closeTo: 0.05.
	confirmation := CGGameplayEvent
			confirmed: #reserveAmmoGranted
			source: #owner
			target: #owner
			at: 60
			cause: personal.
	self assertEmpty: (build receiveConfirmedEvent: confirmation).
	grants := build receiveConfirmedTimeTickAt: 180.
	self
		assert: (grants detect: [ :grant | grant target == #owner ]) value capacityFraction
		closeTo: 0.20.
	self
		assert: (grants detect: [ :grant | grant target == #ally ]) value capacityFraction
		closeTo: 0.10.
	self assertEmpty: (build receiveConfirmedTimeTickAt: 180)
]
