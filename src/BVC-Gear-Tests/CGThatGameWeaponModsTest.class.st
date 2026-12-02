"
Tests ThatGame weapon modification compatibility, calculations and confirmed effects.
"
Class {
	#name : 'CGThatGameWeaponModsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGThatGameWeaponModsTest >> generate: aName release: aRelease [
	| catalog type |
	catalog := aRelease catalog.
	type := catalog named: 'Assault Rifle' among: catalog itemTypes.
	^ aRelease
		generateItem: (catalog named: aName among: (catalog itemsOfType: type))
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 42)
		requests: #()
]

{ #category : 'tests' }
CGThatGameWeaponModsTest >> testAttachmentContributionAppliesToItsWeapon [
	| catalog release a b socket grip gearSet stat |
	catalog := CGThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog.
	a := self generate: 'ACR' release: release.
	b := self generate: 'Police M4' release: release.
	socket := a sockets first.
	grip := catalog named: 'Vertical Grip' among: catalog modifications.
	a fit: grip in: socket.
	gearSet := CGGearSet
			equippedItems: {a.
					b}.
	stat := catalog
			statRuleFor: (catalog named: 'Accuracy' among: catalog attributes).
	self
		assert: ((gearSet
				calculateStat: stat
				base: 0.4
				context: (CGStatContext sourceItem: a recipient: #player)) value - 0.7) abs
				< 0.000001.
	self
		assert: (gearSet
				calculateStat: stat
				base: 0.4
				context: (CGStatContext sourceItem: b recipient: #player)) value
		equals: 0.4
]

{ #category : 'tests' }
CGThatGameWeaponModsTest >> testCorroboratedUnderbarrelsUseTheSameInterface [
	| catalog interface weapons pointer handstop unresolved smg |
	catalog := CGThatGameCatalog buildCatalog.
	interface := catalog
			named: 'Long Underbarrel Rail'
			among: catalog socketInterfaces.
	weapons := catalog items
			select: [ :item | item sockets anySatisfy: [ :socket | socket interface == interface ] ].
	self assert: weapons size >= 70.
	pointer := catalog named: 'Linked Laser Pointer' among: catalog modifications.
	handstop := catalog named: 'Handstop' among: catalog modifications.
	unresolved := catalog
			named: 'QDC Sound Suppressor'
			among: catalog modifications.
	weapons
		do: [ :weapon | 
			| socket |
			socket := weapon sockets detect: [ :each | each interface == interface ].
			self assert: (socket acceptsMod: pointer).
			self assert: (socket acceptsMod: handstop).
			self deny: (socket acceptsMod: unresolved) ].
	smg := catalog
			itemsOfType: (catalog named: 'Submachine Gun' among: catalog itemTypes).
	self
		deny: ((catalog named: 'PP-19' among: smg) sockets
				anySatisfy: [ :socket | socket acceptsMod: pointer ])
]

{ #category : 'tests' }
CGThatGameWeaponModsTest >> testMagazineAndRateOfFireUseTheirOwnCalculations [
	| catalog type socket weapon release item gearSet context magazine rate |
	catalog := CGThatGameCatalog buildCatalog.
	type := catalog named: 'Light Machine Gun' among: catalog itemTypes.
	socket := CGItemSocket
			interface: (catalog named: 'Ammunition Belt' among: catalog socketInterfaces).
	weapon := catalog
			define: CGWeapon
			named: 'Test Belt Feed'
			configure: [ :definition | 
				definition
					type: type;
					sockets: {socket} ].
	release := CGCatalogServer new publish: catalog.
	item := release
			generateItem: weapon
			atLevel: 40
			tier: CGItemTier highEnd
			using: (Random seed: 17)
			requests: #().
	gearSet := CGGearSet equippedItems: {item}.
	context := CGStatContext sourceItem: item recipient: #player.
	magazine := catalog
			statRuleFor: (catalog named: 'Magazine Capacity' among: catalog attributes).
	rate := catalog
			statRuleFor: (catalog named: 'Rate of Fire' among: catalog attributes).
	item
		fit: (catalog named: 'Large Pouch' among: catalog modifications)
		in: socket.
	self
		assert: (gearSet
				calculateStat: magazine
				base: 100
				context: context) value
		equals: 135.
	item
		fit: (catalog named: 'Nimble Link Belt' among: catalog modifications)
		in: socket.
	self
		assert: (gearSet
				calculateStat: magazine
				base: 100
				context: context) value
		equals: 100.
	self
		assert: (gearSet
				calculateStat: rate
				base: 600
				context: context) value
		equals: 630
]

{ #category : 'tests' }
CGThatGameWeaponModsTest >> testPulseRequiresAnActiveTechnicianFittingAndAnAimTarget [
	| catalog release weapon other fitted gearSet technician event effects followOn |
	catalog := CGThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog.
	weapon := self generate: 'ACR' release: release.
	other := self generate: 'Police M4' release: release.
	fitted := weapon
			fit: (catalog named: 'Linked Laser Pointer' among: catalog modifications)
			in: weapon sockets first.
	gearSet := CGGearSet
			equippedItems: {weapon.
					other}.
	technician := catalog named: 'Technician' among: catalog specializations.
	self
		assert: (gearSet
				receiveConfirmedEvent: (CGGameplayEvent
						confirmed: #weaponAimed
						source: weapon
						target: #enemy
						at: 1)) isEmpty.
	self assert: (gearSet activeFittingAt: weapon sockets first in: weapon) isNil.
	gearSet selectSpecialization: technician confirmedAt: 2.
	self
		assert: (gearSet activeFittingAt: weapon sockets first in: weapon)
		identicalTo: fitted.
	self
		assert: (gearSet
				receiveConfirmedEvent: (CGGameplayEvent
						confirmed: #weaponAimed
						source: other
						target: #enemy
						at: 3)) isEmpty.
	self
		assert: (gearSet
				receiveConfirmedEvent: (CGGameplayEvent
						confirmed: #weaponAimed
						source: weapon
						target: nil
						at: 4)) isEmpty.
	event := CGGameplayEvent
			confirmed: #weaponAimed
			source: weapon
			target: #enemy
			at: 5.
	effects := gearSet receiveConfirmedEvent: event.
	self assert: effects size equals: 1.
	self assert: effects first kind equals: #applyStatus.
	self assert: effects first value equals: #pulse.
	self assert: effects first target equals: #enemy.
	self assert: effects first origin identicalTo: fitted.
	self assert: effects first event identicalTo: event.
	followOn := effects first confirmedAt: 6.
	self assert: followOn kind equals: #statusApplied.
	self assert: followOn cause identicalTo: effects first.
	self assert: (gearSet receiveConfirmedEvent: followOn) isEmpty.
	gearSet selectSpecialization: nil confirmedAt: 7.
	self assert: (gearSet activeFittingAt: weapon sockets first in: weapon) isNil.
	self assert: (weapon fittingAt: weapon sockets first) identicalTo: fitted
]
