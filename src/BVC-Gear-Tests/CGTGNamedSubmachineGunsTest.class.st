"
Exercises named Submachine Gun generation, Unwavering, and Hidden Rock.
"
Class {
	#name : 'CGTGNamedSubmachineGunsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGNamedSubmachineGunsTest >> generate: aName [
	^ release
		generateItem: (self itemNamed: aName)
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 24)
		requests: #()
]

{ #category : 'support' }
CGTGNamedSubmachineGunsTest >> hitFrom: aWeapon headshot: isHeadshot defeat: isDefeat at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: {#headshot -> isHeadshot.
				#defeatedTarget -> isDefeat}
]

{ #category : 'support' }
CGTGNamedSubmachineGunsTest >> itemNamed: aName [
	^ catalog named: aName among: (catalog itemsOfType: self submachineGunType)
]

{ #category : 'running' }
CGTGNamedSubmachineGunsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	catalog
		define: CGWeapon
		named: 'Test Unwavering'
		configure: [ :item | 
			item
				type: self submachineGunType;
				talentSlots: {CGTalentSlot fixed: (catalog named: 'Unwavering' among: catalog talents)} ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGNamedSubmachineGunsTest >> submachineGunType [
	^ catalog named: 'Submachine Gun' among: catalog itemTypes
]

{ #category : 'support' }
CGTGNamedSubmachineGunsTest >> swapFrom: outgoing to: incoming at: aTime in: build [
	^ build
		receiveConfirmedEvent: (CGWeaponSwapEvent
				confirmedFrom: outgoing
				to: incoming
				at: aTime)
]

{ #category : 'tests' }
CGTGNamedSubmachineGunsTest >> testHiddenRockRequiresTheTalentWeaponsHeadshotAndPreservesTheCause [
	| weapon ordinary build hit effect confirmation |
	weapon := self generate: 'The Sleigher'.
	ordinary := self generate: 'Slingshot'.
	build := CGGearSet
			equippedItems: {weapon.
					ordinary}.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: ordinary
						headshot: true
						defeat: false
						at: 1)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						headshot: false
						defeat: false
						at: 2)) isEmpty.
	hit := self
			hitFrom: weapon
			headshot: true
			defeat: false
			at: 3.
	effect := (build receiveConfirmedEvent: hit) first.
	self assert: effect kind equals: #applyStatus.
	self assert: effect value equals: #confuse.
	self assert: effect target identicalTo: #enemy.
	self assert: effect origin identicalTo: weapon.
	self assert: effect event identicalTo: hit.
	confirmation := effect confirmedAt: 4.
	self assert: confirmation cause identicalTo: effect.
	self assert: (build receiveConfirmedEvent: confirmation) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						headshot: true
						defeat: false
						at: 22)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						headshot: true
						defeat: false
						at: 23)) first value
		equals: #confuse
]

{ #category : 'tests' }
CGTGNamedSubmachineGunsTest >> testSlingshotUsesTheRecordedTotalAndNamedRailsShareTheCatalogInterface [
	| slingshot stock range interface darkWinter pointer |
	slingshot := self generate: 'Slingshot'.
	stock := self generate: 'Tactical UMP-45'.
	range := catalog named: 'Optimal Range' among: catalog attributes.
	self assert: slingshot talents isEmpty.
	self
		assert: (slingshot fixedAttributes detect: [ :stat | stat attribute == range ])
				magnitude
		equals: 60.
	self
		assert: (stock fixedAttributes detect: [ :stat | stat attribute == range ]) magnitude
		equals: 16.
	interface := catalog
			named: 'Long Underbarrel Rail'
			among: catalog socketInterfaces.
	self assert: slingshot sockets first interface identicalTo: interface.
	self
		assert: (self itemNamed: 'Cabaret') sockets first interface
		identicalTo: interface.
	darkWinter := self itemNamed: 'Dark Winter'.
	pointer := catalog named: 'Linked Laser Pointer' among: catalog modifications.
	self assert: (darkWinter sockets first acceptsMod: pointer)
]

{ #category : 'tests' }
CGTGNamedSubmachineGunsTest >> testUnwaveringRefreshesOnlyFromItsOwnDefeatsDuringTheActiveWindow [
	| ordinary perfect build |
	ordinary := self generate: 'Slingshot'.
	perfect := self generate: 'Swap Chain'.
	build := CGGearSet
			equippedItems: {ordinary.
					perfect}.
	self
		swapFrom: ordinary
		to: perfect
		at: 1
		in: build.
	build
		receiveConfirmedEvent: (self
				hitFrom: perfect
				headshot: false
				defeat: true
				at: 5).
	build advanceConfirmedTimeTo: 9.
	self assert: (self weaponHandlingOf: perfect in: build) equals: 4.
	build
		receiveConfirmedEvent: (self
				hitFrom: ordinary
				headshot: false
				defeat: true
				at: 9).
	build
		receiveConfirmedEvent: (self
				hitFrom: perfect
				headshot: false
				defeat: true
				at: 10).
	self assert: (self weaponHandlingOf: perfect in: build) equals: 0
]

{ #category : 'tests' }
CGTGNamedSubmachineGunsTest >> testUnwaveringSharesTheLockoutAcrossBothProfilesAndWeaponCopies [
	| ordinary standard perfect build anotherBuild |
	ordinary := self generate: 'Slingshot'.
	standard := self generate: 'Test Unwavering'.
	perfect := self generate: 'Swap Chain'.
	build := CGGearSet
			equippedItems: {ordinary.
					standard.
					perfect}.
	anotherBuild := CGGearSet
			equippedItems: {ordinary.
					perfect}.
	self
		swapFrom: ordinary
		to: standard
		at: 1
		in: build.
	self assert: (self weaponHandlingOf: standard in: build) equals: 3.
	self
		swapFrom: standard
		to: perfect
		at: 2
		in: build.
	self assert: (self weaponHandlingOf: perfect in: build) equals: 0.
	self assert: (self weaponHandlingOf: standard in: build) equals: 0.
	self
		swapFrom: ordinary
		to: perfect
		at: 2
		in: anotherBuild.
	self assert: (self weaponHandlingOf: perfect in: anotherBuild) equals: 4.
	self
		swapFrom: perfect
		to: ordinary
		at: 3
		in: build.
	self
		swapFrom: ordinary
		to: perfect
		at: 8
		in: build.
	self assert: (self weaponHandlingOf: perfect in: build) equals: 4
]

{ #category : 'support' }
CGTGNamedSubmachineGunsTest >> weaponHandlingOf: aWeapon in: build [
	| attribute |
	attribute := catalog named: 'Weapon Handling' among: catalog attributes.
	^ (build
		calculateStat: (catalog statRuleFor: attribute)
		base: 0
		context: (CGStatContext sourceItem: aWeapon recipient: #wearer)) value
]
