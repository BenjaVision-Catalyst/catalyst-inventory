Class {
	#name : 'CGTGDamageFalloffTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'fixtures' }
CGTGDamageFalloffTest >> catalog [
	^ ThatGameCatalog buildCatalog
]

{ #category : 'tests' }
CGTGDamageFalloffTest >> testConfirmedShotAndInspectorUseTheSameResolvedPoints [
	| catalog item context build shot curve weaponDamage rule damage row presentation graph descriptions rows end expected |
	catalog := self catalog.
	item := (catalog named: 'Lullaby' among: catalog items) newInstance.
	build := CGGearSet equippedItems: {item}.
	context := CGWeaponStatContext sourceItem: item recipient: #wearer.
	curve := build resolvedDamageFalloffIn: context ammunitionProfile: nil.
	context distanceMetres: curve points third first.
	shot := CGWeaponShotEvent
			confirmedFrom: item
			target: #enemy
			hit: true
			inCover: false
			at: 1.
	build receiveConfirmedEvent: shot.
	weaponDamage := item fixedAttributes
			detect: [ :entry | entry attribute label = 'Weapon Damage' ].
	rule := catalog statRuleFor: weaponDamage attribute.
	damage := (build
			calculateStat: rule
			base: weaponDamage magnitude
			context: context
			forShot: shot) value.
	expected := damage * (curve multiplierAtMetres: context distanceMetres).
	self
		assert: (build
				calculateWeaponHitDamage: rule
				base: weaponDamage magnitude
				context: context
				forShot: shot
				ammunitionProfile: nil)
		closeTo: expected.
	row := CIInventoryEquipmentSummary
			item: 'falloff-test'
			fromDefinition: (CIInventoryItemDefinition
					id: 'falloff-test'
					name: 'Falloff test'
					icon: nil)
			metadata: (Dictionary
					newFromPairs: #(#presentationKind 'weapon' #inventoryTypeCount 1)).
	presentation := CGInventoryItemPresentation on: (row withCarriedObject: item).
	rows := presentation damageFalloffSection third.
	self
		assert: (rows collect: #third)
		equals: (curve points collect: [ :point | point first asFloat ]).
	self
		assert: (rows collect: #second)
		equals: (curve points collect: [ :point | (point second * 100) asFloat ]).
	graph := CGInventoryProfileGraph
			pageFor: {row withCarriedObject: item}
			kind: 'equipmentCard'
			keyedBy: [ :ignored | 'falloff-test' ]
			details: true
			next: nil.
	descriptions := graph at: 'descriptions'.
	end := descriptions
			detect: [ :description | (description at: 'id') endsWith: ':falloff:5' ].
	self assert: ((end at: 'properties') includesKey: 'metadata:ciDistanceMetres')
]

{ #category : 'tests' }
CGTGDamageFalloffTest >> testCurveInterpolatesAndRetainsItsLastMultiplier [
	| curve resolved |
	curve := CGDamageFalloffCurve relative: #(#(0 1) #(1 1) #(2 0.5) #(3 0.25)).
	resolved := curve resolvedForOptimalRange: 20.
	self assert: (resolved multiplierAtMetres: 20) equals: 1.
	self assert: (resolved multiplierAtMetres: 30) closeTo: 0.75.
	self assert: (resolved multiplierAtMetres: 60) closeTo: 0.25.
	self assert: (resolved multiplierAtMetres: 90) closeTo: 0.25.
	resolved points first at: 2 put: 0.
	self assert: (resolved multiplierAtMetres: 0) equals: 1.
	self should: [ resolved multiplierAtMetres: -1 ] raise: Error.
	self
		should: [ CGDamageFalloffCurve metres: #(#(0 1) #(10 0.5) #(10 0.3)) ]
		raise: Error.
	self
		should: [ CGDamageFalloffCurve metres: #(#(0 1) #(10 0.5) #(20 0.7)) ]
		raise: Error
]

{ #category : 'tests' }
CGTGDamageFalloffTest >> testImportedProfilesKeepTheOriginalItemAndUseItsEffectiveRange [
	| catalog oldCatalog definition legacy instance build context baseline curve |
	catalog := self catalog.
	oldCatalog := self catalog.
	definition := catalog named: 'Lullaby' among: catalog items.
	legacy := (oldCatalog named: 'Lullaby' among: oldCatalog items) copy.
	instance := legacy newInstance.
	build := CGGearSet equippedItems: {instance}.
	context := CGWeaponStatContext sourceItem: instance recipient: #wearer.
	baseline := build resolvedDamageFalloffIn: context ammunitionProfile: nil.
	legacy
		type: (CGWeaponType new
				label: definition type label;
				yourself).
	instance adoptDamageFalloffFrom: definition.
	curve := build resolvedDamageFalloffIn: context ammunitionProfile: nil.
	self assert: instance item identicalTo: legacy.
	self assert: curve points equals: baseline points
]

{ #category : 'tests' }
CGTGDamageFalloffTest >> testRangeModifiersMoveTheWholeCurve [
	| catalog definition rule baseline item context build adjusted |
	catalog := self catalog.
	definition := (catalog named: 'Lullaby' among: catalog items) copy.
	rule := definition type falloffRangeRule.
	item := definition newInstance.
	context := CGWeaponStatContext sourceItem: item recipient: #wearer.
	build := CGGearSet equippedItems: {item}.
	baseline := build resolvedDamageFalloffIn: context ammunitionProfile: nil.
	definition
		gameplayRules: definition gameplayRules
				, {CGStatModifierRule
							contributions: {CGStatContribution
										flat: 8
										to: rule attribute
										scope: CGStatScope unrestricted}}.
	adjusted := build resolvedDamageFalloffIn: context ammunitionProfile: nil.
	self
		assert: adjusted points second first
		equals: baseline points second first + 10.
	self assert: adjusted points last second equals: baseline points last second
]

{ #category : 'tests' }
CGTGDamageFalloffTest >> testRenamedFalloffStatAndGroupPreserveLegacyRangeAfterReload [
	| current legacy definition canonical item originalRule currentRule group context before copy after |
	current := self catalog.
	legacy := self catalog.
	definition := (legacy named: 'Lullaby' among: legacy items) copy.
	canonical := current named: 'Lullaby' among: current items.
	originalRule := definition type falloffRangeRule.
	currentRule := canonical type falloffRangeRule.
	group := originalRule groups first.
	definition
		gameplayRules: definition gameplayRules
				, {CGStatModifierRule
							contributions: {CGStatContribution
										groupBonus: 0.2
										to: originalRule attribute
										group: group
										scope: CGStatScope unrestricted}}.
	item := definition newInstance.
	context := CGWeaponStatContext sourceItem: item recipient: #wearer.
	before := (CGGearSet equippedItems: {item})
			resolvedDamageFalloffIn: context
			ammunitionProfile: nil.
	originalRule attribute instVarNamed: 'catalogKey' put: nil.
	group instVarNamed: 'catalogKey' put: nil.
	currentRule attribute label: 'Renamed optimal range'.
	currentRule groups first label: 'Renamed range group'.
	item adoptDamageFalloffFrom: canonical.
	copy := STON fromString: (STON toString: item).
	context := CGWeaponStatContext sourceItem: copy recipient: #wearer.
	after := (CGGearSet equippedItems: {copy})
			resolvedDamageFalloffIn: context
			ammunitionProfile: nil.
	self assert: after points equals: before points
]

{ #category : 'tests' }
CGTGDamageFalloffTest >> testWeaponTypeAndAmmoDefaultsAllowAnItemOverride [
	| catalog ordinary context build pellets slugs unknown override tool custom sheriff |
	catalog := self catalog.
	ordinary := (catalog named: 'Lullaby' among: catalog items) newInstance.
	context := CGWeaponStatContext sourceItem: ordinary recipient: #wearer.
	build := CGGearSet equippedItems: {ordinary}.
	pellets := build resolvedDamageFalloffIn: context ammunitionProfile: nil.
	slugs := build resolvedDamageFalloffIn: context ammunitionProfile: #slug.
	unknown := build
			resolvedDamageFalloffIn: context
			ammunitionProfile: #unusedProfile.
	self assert: pellets points first equals: #(0 1).
	self assert: pellets points second first equals: slugs points second first.
	self
		assert: (slugs multiplierAtMetres: pellets points last first)
				> (pellets multiplierAtMetres: pellets points last first).
	self assert: unknown points equals: pellets points.
	override := CGDamageFalloffCurve metres: #(#(0 1) #(12 0.60)).
	tool := CGTool new
			type: ordinary type;
			damageFalloffOverride: override;
			yourself.
	custom := tool newInstance.
	context := CGWeaponStatContext sourceItem: custom recipient: #wearer.
	self
		assert: (build resolvedDamageFalloffIn: context ammunitionProfile: #slug)
		identicalTo: override.
	sheriff := (catalog named: 'The Sheriff' among: catalog items) newInstance.
	context := (CGWeaponStatContext sourceItem: sheriff recipient: #wearer)
			distanceMetres: 500;
			yourself.
	self
		assert: (build
				damageAfterFalloff: 100
				context: context
				ammunitionProfile: #slug)
		equals: 100
]
