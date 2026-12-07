"
Exercises the ThatGame catalog authoring and publication workflow.
"
Class {
	#name : 'CGTGCatalogTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'tests' }
CGTGCatalogTest >> testAuthoringRequiresRegisteredItemType [
	| catalog foreignType itemCount |
	catalog := ThatGameCatalog buildCatalog.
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
CGTGCatalogTest >> testBuildsIndependentCatalogs [
	| catalog second damage secondDamage |
	catalog := ThatGameCatalog buildCatalog.
	second := ThatGameCatalog buildCatalog.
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
CGTGCatalogTest >> testDeveloperCanAuthorAndGenerateAnItemUsingSharedObjects [
	| catalog weaponType damage rail talent pool modType attachment socket weapon release instance |
	catalog := ThatGameCatalog buildCatalog.
	weaponType := catalog named: 'Assault Rifle' among: catalog itemTypes.
	damage := catalog named: 'Weapon Damage' among: catalog attributes.
	rail := catalog named: 'Long Underbarrel Rail' among: catalog socketInterfaces.
	talent := catalog
			define: CGTalent
			named: 'Test Passive'
			configure: [ :definition | definition comment: 'A passive talent used in the test rifle pool.' ].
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
CGTGCatalogTest >> testEveryWeaponHasAModel [
	| catalog weapons |
	catalog := ThatGameCatalog buildCatalog.
	weapons := catalog items select: #isWeapon.
	self deny: weapons isEmpty.
	self
		assert: (weapons
				allSatisfy: [ :weapon | weapon modelAssetPath notNil and: [ weapon modelAssetPath notEmpty ] ]).
	self
		assert: (catalog named: 'Police M4' among: weapons) modelAssetPath
		equals: CGTGWeaponModels rifle.
	self
		assert: (catalog named: 'The Sheriff' among: weapons) modelAssetPath
		equals: CGTGWeaponModels shotgun.
	self
		assert: (catalog named: 'Crossbow' among: weapons) modelAssetPath
		equals: CGTGWeaponModels recurveBow.
	self
		assert: (catalog named: 'P-017 Launcher' among: weapons) modelAssetPath
		equals: CGTGWeaponModels shotgun.
	self
		assert: (catalog named: 'TAC-50 C Rifle' among: weapons) modelAssetPath
		equals: CGTGWeaponModels rifle
]

{ #category : 'tests' }
CGTGCatalogTest >> testForeignReferencePreventsPublication [
	| server active catalog foreignTalent pool |
	server := CGCatalogServer new.
	active := server publish: ThatGameCatalog buildCatalog.
	catalog := ThatGameCatalog buildCatalog.
	catalog
		define: CGTalent
		named: 'Test Talent'
		configure: [ :definition | definition comment: 'Catalog talent.' ].
	foreignTalent := ThatGameCatalog buildCatalog
			define: CGTalent
			named: 'Test Talent'
			configure: [ :definition | definition comment: 'Talent from a different catalog.' ].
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
CGTGCatalogTest >> testMissingGadgetCooldownIsDiagnosedBeforePublication [
	| catalog type gadget |
	catalog := ThatGameCatalog buildCatalog.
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
CGTGCatalogTest >> testModelBackfillPreservesAnOwnedWeapon [
	| catalog definition previous owned restored |
	catalog := ThatGameCatalog buildCatalog.
	definition := catalog named: 'Tactical .308' among: catalog items.
	previous := definition copy.
	previous
		type: (definition type copy
				defaultModelAssetPath: nil;
				yourself).
	owned := previous newInstance.
	self assert: owned weaponModelAssetPath isNil.
	owned adoptWeaponModelFrom: definition.
	restored := STON fromString: (STON toString: owned).
	self assert: restored weaponModelAssetPath equals: CGTGWeaponModels rifle.
	self assert: restored item label equals: owned item label.
	self assert: restored itemLevel equals: owned itemLevel.
	self
		assert: (restored majorAttributeRolls collect: [ :roll | roll value magnitude ])
		equals: (owned majorAttributeRolls collect: [ :roll | roll value magnitude ]).
	self
		assert: (restored minorAttributeRolls collect: [ :roll | roll value magnitude ])
		equals: (owned minorAttributeRolls collect: [ :roll | roll value magnitude ]).
	self
		assert: (restored talents collect: #label)
		equals: (owned talents collect: #label)
]

{ #category : 'tests' }
CGTGCatalogTest >> testRevisionCanKeepItsSealedExpertiseIdentity [
	| server initial updated original revision type |
	server := CGCatalogServer new.
	initial := ThatGameCatalog buildCatalog.
	type := initial named: 'Rifle' among: initial itemTypes.
	original := initial
			define: CGWeapon
			named: 'Test Rifle'
			configure: [ :definition | definition type: type ].
	server publish: initial.
	updated := ThatGameCatalog buildCatalog.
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
CGTGCatalogTest >> testTalentCommentIsRequiredForPublication [
	| catalog talent |
	catalog := ThatGameCatalog buildCatalog.
	talent := catalog define: CGTalent named: 'Test Talent'.
	self
		assert: catalog validationErrors
		equals: #('Specify the comment for talent Test Talent').
	talent comment: ' '.
	self should: [ CGCatalogServer new publish: catalog ] raise: Error.
	talent comment: 'A test talent.'.
	self assert: catalog validationErrors isEmpty.
	self assert: (CGCatalogServer new publish: catalog) number equals: 1
]

{ #category : 'tests' }
CGTGCatalogTest >> testTalentCommentsAreSpecificToTheirDefinitionAndSealedOnPublish [
	| catalog standard perfect commentCopy |
	catalog := ThatGameCatalog buildCatalog.
	standard := catalog named: 'Optimist' among: catalog talents.
	perfect := catalog named: 'Perfect Optimist' among: catalog talents.
	self
		assert: standard comment
		equals: 'Increases Weapon Damage by 3.5% for each full 10% of the magazine spent.'.
	self
		assert: perfect comment
		equals: 'Increases Weapon Damage by 4.5% for each full 10% of the magazine spent.'.
	CGCatalogServer new publish: catalog.
	commentCopy := perfect comment.
	commentCopy at: 1 put: $X.
	self assert: perfect comment first equals: $I.
	self should: [ perfect comment: 'Changed' ] raise: Error
]

{ #category : 'tests' }
CGTGCatalogTest >> testThatGameCatalogOmitsWorkbookHolsters [
	| catalog excluded |
	catalog := ThatGameCatalog buildCatalog.
	excluded := #('Ammo Dump' 'Claws Out' 'Forge' 'Picaros Holster' 'Salvo' 'Spot-On' 'Centurion Scabbard' 'Dodge City Gunslinger''s Holster' 'Imperial Dynasty' 'Nimble Holster' 'Shocker Punch' 'Waveform').
	self deny: (catalog itemTypes anySatisfy: [ :type | type label = 'Holster' ]).
	self
		deny: (catalog items anySatisfy: [ :item | excluded includes: item label ]).
	self
		deny: (catalog talents anySatisfy: [ :talent | talent scope = 'Equipped holster' ])
]

{ #category : 'tests' }
CGTGCatalogTest >> testValidationReportsDuplicateNamesAndRules [
	| catalog damage |
	catalog := ThatGameCatalog buildCatalog.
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
CGTGCatalogTest >> testWeaponDamageRuleUsesTheSharedCalculationGroups [
	| catalog damage rule weaponDamage totalWeaponDamage scope |
	catalog := ThatGameCatalog buildCatalog.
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
