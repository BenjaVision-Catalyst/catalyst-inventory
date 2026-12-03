"
Verifies named assault-rifle generation and the named weapon rules.
"
Class {
	#name : 'CGTGNamedAssaultRiflesTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGNamedAssaultRiflesTest >> assaultRifleNamed: aName [
	| type |
	type := catalog named: 'Assault Rifle' among: catalog itemTypes.
	^ catalog named: aName among: (catalog itemsOfType: type)
]

{ #category : 'support' }
CGTGNamedAssaultRiflesTest >> calculate: aLabel base: aBase context: aContext in: build [
	^ (build
		calculateStat: (self statRuleNamed: aLabel)
		base: aBase
		context: aContext) value
]

{ #category : 'support' }
CGTGNamedAssaultRiflesTest >> fixedStat: aLabel on: aWeapon [
	^ (aWeapon fixedAttributes detect: [ :fixed | fixed attribute label = aLabel ])
		magnitude
]

{ #category : 'support' }
CGTGNamedAssaultRiflesTest >> generate: aName [
	| definition |
	definition := self assaultRifleNamed: aName.
	^ release
		generateItem: definition
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 23)
		requests: {CGAttributeRollRequest
					slot: definition attributeLayout majorSlots first
					minimum: 0
					maximum: 0}
]

{ #category : 'running' }
CGTGNamedAssaultRiflesTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGNamedAssaultRiflesTest >> statRuleNamed: aLabel [
	^ catalog statRuleFor: (catalog named: aLabel among: catalog attributes)
]

{ #category : 'tests' }
CGTGNamedAssaultRiflesTest >> testBlossomHarvestUsesCompleteTenthsOfThePreHitCombinedPool [
	| weapon build context |
	weapon := self generate: 'First Bloom'.
	build := CGGearSet equippedItems: {weapon}.
	context := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	self
		assert: (self
				calculate: 'Weapon Damage'
				base: 100
				context: context
				in: build)
		closeTo: 100.
	context targetArmourAndHealthRemaining: 29 maximum: 100.
	self
		assert: (self
				calculate: 'Weapon Damage'
				base: 100
				context: context
				in: build)
		closeTo: 106.6.
	context targetArmourAndHealthRemaining: 30 maximum: 100.
	self
		assert: (self
				calculate: 'Weapon Damage'
				base: 100
				context: context
				in: build)
		closeTo: 109.9.
	context targetArmourAndHealthRemaining: 100 maximum: 100.
	self
		assert: (self
				calculate: 'Weapon Damage'
				base: 100
				context: context
				in: build)
		closeTo: 133.
	self
		should: [ context targetArmourAndHealthRemaining: 101 maximum: 100 ]
		raise: Error
]

{ #category : 'tests' }
CGTGNamedAssaultRiflesTest >> testKingbreakerUsesTheSharedTypeAndTheCatalogTalent [
	| definition weapon sibling talent scope |
	definition := self assaultRifleNamed: 'Kingbreaker'.
	weapon := self generate: 'Kingbreaker'.
	sibling := self assaultRifleNamed: 'TKB-408'.
	talent := catalog named: 'Perfect Flatline' among: catalog talents.
	self assert: definition type identicalTo: sibling type.
	self assert: definition allowedTiers equals: {CGItemTier highEnd}.
	self assert: weapon item identicalTo: definition.
	self assert: weapon talents equals: {talent}.
	self assert: weapon talents first identicalTo: talent.
	self
		assert: (sibling talentSlots first talentPool members identityIncludes: talent) not.
	self
		assert: definition sockets first interface
		identicalTo: (catalog named: 'Long Underbarrel Rail' among: catalog socketInterfaces).
	self
		assert: (definition sockets first
				acceptsMod: (catalog named: 'Linked Laser Pointer' among: catalog modifications)).
	self assert: weapon majorAttributeRolls size equals: 2.
	self assert: weapon minorAttributeRolls size equals: 1.
	scope := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	scope targetStatuses: #(#pulse).
	self
		assert: (self
				calculate: 'Weapon Damage'
				base: 100
				context: scope
				in: (CGGearSet equippedItems: {weapon}))
		closeTo: 120
]

{ #category : 'tests' }
CGTGNamedAssaultRiflesTest >> testPassiveModifiersAreAppliedOnceToUnmodifiedChassisValues [
	| hand glory railsplitter build context |
	hand := self generate: 'Invisible Hand'.
	glory := self generate: 'Glory Daze'.
	railsplitter := self generate: 'The Railsplitter'.
	build := CGGearSet
			equippedItems: {hand.
					glory.
					railsplitter}.
	context := CGStatContext sourceItem: hand recipient: #wearer.
	self assert: (self fixedStat: 'Rate of Fire' on: hand) equals: 680.
	self
		assert: (self
				calculate: 'Rate of Fire'
				base: 680
				context: context
				in: build)
		closeTo: 782.
	context := CGStatContext sourceItem: glory recipient: #wearer.
	self assert: (self fixedStat: 'Optimal Range' on: glory) equals: 26.
	self
		assert: (self
				calculate: 'Optimal Range'
				base: 26
				context: context
				in: build)
		closeTo: 16.9.
	self
		assert: (self
				calculate: 'Stability'
				base: 0
				context: context
				in: build)
		closeTo: 1.0.
	context := CGStatContext sourceItem: railsplitter recipient: #wearer.
	self
		assert: (self
				calculate: 'Accuracy'
				base: 0
				context: context
				in: build)
		closeTo: 0.80
]

{ #category : 'tests' }
CGTGNamedAssaultRiflesTest >> testPerfectPressurePointUsesTheSameTriggerAsItsStandardTalent [
	| weapon base build context talent standard |
	weapon := self generate: 'Goalie'.
	base := self assaultRifleNamed: 'FAL'.
	build := CGGearSet equippedItems: {weapon}.
	context := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	talent := catalog named: 'Perfect Pressure Point' among: catalog talents.
	standard := catalog named: 'Pressure Point' among: catalog talents.
	self assert: weapon talents first identicalTo: talent.
	self assert: (talent relatedTalents identityIncludes: standard).
	self
		assert: (base talentSlots first talentPool members identityIncludes: standard).
	self
		assert: (self
				calculate: 'Weapon Damage'
				base: 100
				context: context
				in: build)
		closeTo: 100.
	context statusAffected: true.
	self
		assert: (self
				calculate: 'Weapon Damage'
				base: 100
				context: context
				in: build)
		closeTo: 120
]

{ #category : 'tests' }
CGTGNamedAssaultRiflesTest >> testUniqueAttributeVariantsHaveExplicitlyEmptyTalentSlots [
	| firstSight lexington |
	firstSight := self generate: 'First Sight'.
	lexington := self generate: 'Lexington'.
	self assert: firstSight talents isEmpty.
	self assert: lexington talents isEmpty.
	self assert: (self fixedStat: 'Headshot Damage' on: firstSight) closeTo: 0.85.
	self assert: (self fixedStat: 'Reload Time' on: firstSight) closeTo: 2.8.
	self assert: (self fixedStat: 'Weapon Damage' on: lexington) equals: 48699.5.
	self
		assert: (self fixedStat: 'Weapon Damage' on: lexington) - 1782
		equals: (self fixedStat: 'Weapon Damage' on: (self generate: 'Police M4'))
]
