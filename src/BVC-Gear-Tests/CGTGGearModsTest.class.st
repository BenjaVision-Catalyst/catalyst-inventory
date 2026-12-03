"
Verifies gear modification rolls, socket compatibility and fitted stats.
"
Class {
	#name : 'CGTGGearModsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGGearModsTest >> statNamed: aLabel in: aCatalog [
	^ aCatalog statRuleFor: (aCatalog named: aLabel among: aCatalog attributes)
]

{ #category : 'tests' }
CGTGGearModsTest >> testCarriedGearModContributesUntilRemovedAndCannotBeShared [
	| catalog release mask vest definition slot request mod socket fitting build context stat base fitted weaponMod |
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog.
	mask := (catalog named: 'Gila Guard Mask' among: catalog items) newInstance.
	vest := (catalog named: 'Gila Guard Vest' among: catalog items) newInstance.
	definition := catalog named: 'Gadget Duration' among: catalog modifications.
	slot := definition attributeLayout majorSlots first.
	request := CGAttributeRollRequest
			slot: slot
			minimum: 0.05
			maximum: 0.05.
	mod := release
			generateItem: definition
			atLevel: 40
			tier: CGItemTier highEnd
			using: (Random seed: 29)
			requests: {request}.
	socket := mask sockets first.
	build := CGGearSet
			equippedItems: {mask.
					vest}
			catalogRelease: release.
	context := CGStatContext sourceItem: nil recipient: #player.
	stat := self statNamed: 'Gadget Duration' in: catalog.
	base := (build
			calculateStat: stat
			base: 100
			context: context) value.
	self should: [ mask fit: definition in: socket ] raise: Error.
	weaponMod := catalog named: 'Digital Scope' among: catalog modifications.
	self deny: (socket acceptsMod: weaponMod).
	fitting := mask fit: mod in: socket.
	self assert: fitting modInstance identicalTo: mod.
	self assert: fitting attributeValues first magnitude equals: 0.05.
	self should: [ vest fit: mod in: vest sockets first ] raise: Error.
	fitted := (build
			calculateStat: stat
			base: 100
			context: context) value.
	self assert: (fitted - base - 5) abs < 0.000001.
	self assert: (mask removeFittingAt: socket) identicalTo: mod.
	self
		assert: (build
				calculateStat: stat
				base: 100
				context: context) value
		equals: base.
	self
		assert: (vest fit: mod in: vest sockets first) modInstance
		identicalTo: mod
]

{ #category : 'tests' }
CGTGGearModsTest >> testEveryGearSocketAcceptsTheseModsAndUsesTheirBounds [
	| catalog type mods gear sockets cases |
	catalog := ThatGameCatalog buildCatalog.
	type := catalog named: 'Gear Modification' among: catalog itemTypes.
	mods := catalog itemsOfType: type.
	self assert: mods size equals: 11.
	gear := catalog items select: [ :item | item setMembership notNil ].
	sockets := (gear flatCollect: #sockets)
			select: [ :socket | socket interface label = 'Gear Mod' ].
	self assert: sockets size >= 111.
	cases := mods
			flatCollect: [ :mod | 
				mod attributeLayout majorSlots , mod attributeLayout minorSlots
					flatCollect: #rules ].
	self assert: cases size equals: 18.
	sockets
		do: [ :socket | 
			self assert: (mods allSatisfy: [ :mod | socket acceptsMod: mod ]).
			self assert: socket valueLimits size equals: cases size.
			cases
				do: [ :rule | 
					| limit |
					limit := socket valueLimits
							detect: [ :each | each attribute == rule attribute ].
					self assert: limit minimum equals: rule minimum.
					self assert: limit maximum equals: rule maximum ] ]
]

{ #category : 'tests' }
CGTGGearModsTest >> testStatusResistanceRollsForOneStatusAndEnforcesItsBounds [
	| catalog definition slot burn request mod carrier socket context build stat |
	catalog := ThatGameCatalog buildCatalog.
	definition := catalog
			named: 'Status Effect Resistance'
			among: catalog modifications.
	slot := definition attributeLayout minorSlots first.
	burn := catalog named: 'Burn Resistance' among: catalog attributes.
	self assert: slot attributePool members size equals: 8.
	request := CGAttributeRollRequest
			slot: slot
			attribute: burn
			minimum: -0.1
			maximum: 0.1.
	self
		should: [ definition newInstanceUsing: (Random seed: 11) requests: {request} ]
		raise: Error.
	request := CGAttributeRollRequest
			slot: slot
			attribute: burn
			minimum: 0.1
			maximum: 0.1.
	mod := definition newInstanceUsing: (Random seed: 11) requests: {request}.
	self assert: mod attributeValues size equals: 1.
	self assert: mod attributeValues first attribute identicalTo: burn.
	carrier := (catalog named: 'Gila Guard Mask' among: catalog items) newInstance.
	socket := carrier sockets first.
	self
		should: [ socket validateValue: (CGAttributeValue attribute: burn magnitude: 0.11) ]
		raise: Error.
	carrier fit: mod in: socket.
	context := CGStatContext sourceItem: nil recipient: #player.
	build := CGGearSet equippedItems: {carrier}.
	stat := self statNamed: 'Burn Resistance' in: catalog.
	self
		assert: (build
				calculateStat: stat
				base: 0
				context: context) value
		equals: 0.1.
	stat := self statNamed: 'Bleed Resistance' in: catalog.
	self
		assert: (build
				calculateStat: stat
				base: 0
				context: context) value
		equals: 0
]
