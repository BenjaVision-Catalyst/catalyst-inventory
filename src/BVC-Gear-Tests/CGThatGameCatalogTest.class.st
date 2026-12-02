"
Exercises the ThatGame catalog authoring and publication workflow.
"
Class {
	#name : 'CGThatGameCatalogTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'tests' }
CGThatGameCatalogTest >> testAuthoringRequiresRegisteredItemType [
	| catalog foreignType itemCount |
	catalog := CGThatGameCatalog buildCatalog.
	itemCount := catalog items size.
	foreignType := CGWeaponType new
			label: 'Other Rifle';
			yourself.
	self
		should: [ catalog
				define: CGWeapon
				named: 'Test Rifle'
				configure: [ :definition | definition type: foreignType ] ]
		raise: Error.
	self assert: catalog items size equals: itemCount.
	self deny: (catalog itemTypes identityIncludes: foreignType)
]

{ #category : 'tests' }
CGThatGameCatalogTest >> testBuildsIndependentCatalogs [
	| catalog second damage secondDamage |
	catalog := CGThatGameCatalog buildCatalog.
	second := CGThatGameCatalog buildCatalog.
	damage := catalog named: 'Weapon Damage' among: catalog attributes.
	secondDamage := second named: 'Weapon Damage' among: second attributes.
	self deny: catalog isCatalogSealed.
	self deny: damage == secondDamage.
	self assert: catalog validationErrors isEmpty.
	self assert: (catalog statRuleFor: damage) attribute identicalTo: damage.
	self assert: (catalog named: 'Pistol' among: catalog itemTypes) auxiliary.
	self deny: (catalog named: 'Assault Rifle' among: catalog itemTypes) auxiliary.
	self
		assert: ((catalog named: 'Weapon Base Stats' among: catalog pools) includes: damage)
]

{ #category : 'tests' }
CGThatGameCatalogTest >> testDeveloperCanAuthorAndGenerateAnItemUsingSharedObjects [
	| catalog weaponType damage rail talent pool modType attachment socket weapon release instance |
	catalog := CGThatGameCatalog buildCatalog.
	weaponType := catalog named: 'Assault Rifle' among: catalog itemTypes.
	damage := catalog named: 'Weapon Damage' among: catalog attributes.
	rail := catalog named: 'Long Underbarrel Rail' among: catalog socketInterfaces.
	talent := catalog define: CGTalent named: 'Test Passive'.
	pool := catalog
			define: CGTalentPool
			named: 'Test Rifle Talents'
			configure: [ :definition | definition add: talent ].
	modType := catalog
			define: CGModificationType
			named: 'Test Underbarrel Type'
			configure: [ :definition | definition socketInterfaces: {rail} ].
	attachment := catalog
			define: CGMod
			named: 'Test Underbarrel'
			configure: [ :definition | 
				definition
					type: modType;
					reusable: true ].
	socket := CGItemSocket
			interface: rail
			allowedMods: {attachment}
			valueLimits: #().
	weapon := catalog
			define: CGWeapon
			named: 'Test Rifle'
			configure: [ :definition | 
				definition
					type: weaponType;
					attributeLayout: (CGAttributeLayout
							fixed: {CGAttributeValue attribute: damage magnitude: 100}
							major: #()
							minor: #());
					talentSlots: {CGTalentSlot pool: pool};
					sockets: {socket} ].
	release := CGCatalogServer new publish: catalog.
	instance := release
			generateItem: weapon
			atLevel: 20
			tier: CGItemTier superior
			using: (Random seed: 41)
			requests: #().
	self assert: instance item identicalTo: weapon.
	self assert: instance type identicalTo: weaponType.
	self assert: instance fixedAttributes first attribute identicalTo: damage.
	self assert: instance talents first identicalTo: talent.
	self assert: instance sockets first identicalTo: socket.
	self assert: (socket acceptsMod: attachment).
	self assert: rail isCatalogSealed
]

{ #category : 'tests' }
CGThatGameCatalogTest >> testForeignReferencePreventsPublication [
	| server active catalog foreignTalent pool |
	server := CGCatalogServer new.
	active := server publish: CGThatGameCatalog buildCatalog.
	catalog := CGThatGameCatalog buildCatalog.
	catalog define: CGTalent named: 'Test Talent'.
	foreignTalent := CGThatGameCatalog buildCatalog
			define: CGTalent
			named: 'Test Talent'.
	pool := catalog
			define: CGTalentPool
			named: 'Test Talents'
			configure: [ :definition | definition add: foreignTalent ].
	self
		assert: catalog validationErrors
		equals: #('Unregistered CGTalent reference: Test Talent').
	self should: [ server publish: catalog ] raise: Error.
	self assert: server activeRelease identicalTo: active.
	self deny: catalog isCatalogSealed.
	self deny: foreignTalent isCatalogSealed.
	self assert: pool members first identicalTo: foreignTalent
]

{ #category : 'tests' }
CGThatGameCatalogTest >> testMissingGadgetCooldownIsDiagnosedBeforePublication [
	| catalog type gadget |
	catalog := CGThatGameCatalog buildCatalog.
	type := catalog named: 'Drone' among: catalog itemTypes.
	gadget := catalog
			define: CGGadget
			named: 'Test Drone'
			configure: [ :definition | definition type: type ].
	self
		assert: catalog validationErrors
		equals: #('Specify the initial cooldown for gadget Test Drone').
	gadget cooldownDuration: 10.
	self assert: catalog validationErrors isEmpty
]

{ #category : 'tests' }
CGThatGameCatalogTest >> testRevisionCanKeepItsSealedExpertiseIdentity [
	| server initial updated original revision type |
	server := CGCatalogServer new.
	initial := CGThatGameCatalog buildCatalog.
	type := initial named: 'Rifle' among: initial itemTypes.
	original := initial
			define: CGWeapon
			named: 'Test Rifle'
			configure: [ :definition | definition type: type ].
	server publish: initial.
	updated := CGThatGameCatalog buildCatalog.
	type := updated named: 'Rifle' among: updated itemTypes.
	revision := updated
			define: CGWeapon
			named: original label
			configure: [ :definition | 
				definition
					type: type;
					shareExpertiseWith: original ].
	self assert: (server publish: updated) number equals: 2.
	self assert: revision expertiseDefinition identicalTo: original
]

{ #category : 'tests' }
CGThatGameCatalogTest >> testValidationReportsDuplicateNamesAndRules [
	| catalog damage |
	catalog := CGThatGameCatalog buildCatalog.
	damage := catalog named: 'Weapon Damage' among: catalog attributes.
	catalog
		define: CGAttribute
		named: damage label
		configure: [ :each | each unit: #points ].
	catalog
		defineStatRuleFor: damage
		groups: #()
		caps: #().
	catalog define: CGTalentPool named: 'Empty Talents'.
	self
		assert: catalog validationErrors
		equals: #('Duplicate attribute name: Weapon Damage' 'Duplicate stat rule for attribute Weapon Damage' 'Pool has no members: Empty Talents').
	self
		should: [ catalog named: damage label among: catalog attributes ]
		raise: Error
]

{ #category : 'tests' }
CGThatGameCatalogTest >> testWeaponDamageRuleUsesTheSharedCalculationGroups [
	| catalog damage rule weaponDamage totalWeaponDamage scope |
	catalog := CGThatGameCatalog buildCatalog.
	damage := catalog named: 'Weapon Damage' among: catalog attributes.
	rule := catalog statRuleFor: damage.
	weaponDamage := catalog named: 'Weapon Damage' among: catalog calculationGroups.
	totalWeaponDamage := catalog
			named: 'Total Weapon Damage'
			among: catalog calculationGroups.
	scope := CGStatScope unrestricted.
	self
		assert: (rule
				valueFrom: 100
				contributions: {CGStatContribution
							groupBonus: 1 / 10
							to: damage
							group: weaponDamage
							scope: scope.
						CGStatContribution
							groupBonus: 2 / 10
							to: damage
							group: weaponDamage
							scope: scope.
						CGStatContribution
							groupBonus: 1 / 10
							to: damage
							group: totalWeaponDamage
							scope: scope})
		equals: 143
]
