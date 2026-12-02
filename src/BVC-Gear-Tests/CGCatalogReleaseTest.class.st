"
Exercises server publication, encounter pinning, and stable released item definitions.
"
Class {
	#name : 'CGCatalogReleaseTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'helpers' }
CGCatalogReleaseTest >> gearWithModifier: aBonus for: anAttribute [
	^ CGGear new
		label: 'Field vest';
		type: CGGearType new;
		gameplayRules: {CGStatModifierRule
					contributions: {CGStatContribution
								flat: aBonus
								to: anAttribute
								scope: CGStatScope equippedItem}};
		yourself
]

{ #category : 'helpers' }
CGCatalogReleaseTest >> generate: anItem in: aRelease [
	^ aRelease
		generateItem: anItem
		atLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 5)
		requests: #()
]

{ #category : 'tests' }
CGCatalogReleaseTest >> testExistingItemsUseTheirOriginalRulesAndRollsInANewEncounter [
	| server attribute slot oldDefinition revisedDefinition oldRelease newRelease original revised originalRoll encounter rule evaluate |
	server := CGCatalogServer new.
	attribute := CGAttribute new.
	slot := CGAttributeSlot
			preset: (CGAttributeValue attribute: attribute magnitude: 4).
	oldDefinition := self gearWithModifier: 5 for: attribute.
	oldDefinition
		attributeLayout: (CGAttributeLayout
				fixed: #()
				major: #()
				minor: {slot}).
	oldRelease := server
			publish: (CGCatalog new
					registerItem: oldDefinition;
					yourself).
	original := self generate: oldDefinition in: oldRelease.
	originalRoll := original minorAttributeRolls first.
	revisedDefinition := oldDefinition copy.
	revisedDefinition
		shareExpertiseWith: oldDefinition;
		gameplayRules: (self gearWithModifier: 17 for: attribute) gameplayRules;
		attributeLayout: (CGAttributeLayout
				fixed: #()
				major: #()
				minor: {CGAttributeSlot
							preset: (CGAttributeValue attribute: attribute magnitude: 7)}).
	newRelease := server
			publish: (CGCatalog new
					registerItem: revisedDefinition;
					yourself).
	revised := self generate: revisedDefinition in: newRelease.
	encounter := server
			beginEncounterWithItems: {original.
					revised}.
	rule := CGStatRule attribute: attribute groups: #().
	evaluate := [ :source | 
		(encounter
			calculateStat: rule
			base: 10
			context: (CGStatContext sourceItem: source recipient: nil)) value ].
	self assert: encounter catalogRelease identicalTo: newRelease.
	self assert: original item identicalTo: oldDefinition.
	self assert: original minorAttributeRolls first identicalTo: originalRoll.
	self assert: originalRoll value magnitude equals: 4.
	self assert: revised item identicalTo: revisedDefinition.
	self assert: revised minorAttributeRolls first value magnitude equals: 7.
	self assert: (evaluate value: original) equals: 15.
	self assert: (evaluate value: revised) equals: 27.
	self should: [ self generate: oldDefinition in: newRelease ] raise: Error
]

{ #category : 'tests' }
CGCatalogReleaseTest >> testFailedPublicationKeepsTheActiveRelease [
	| server first next |
	server := CGCatalogServer new.
	first := server publish: CGCatalog new.
	self should: [ server publish: nil ] raise: Error.
	self assert: server activeRelease identicalTo: first.
	next := server publish: CGCatalog new.
	self assert: next previousRelease identicalTo: first.
	self assert: next number equals: 2
]

{ #category : 'tests' }
CGCatalogReleaseTest >> testPublishingProtectsSharedDefinitionsAndAllowsEditableCopies [
	| server catalog definition type talent related talentPool pool bonus brand attribute draft poolDraft talentDraft |
	server := CGCatalogServer new.
	attribute := CGAttribute new.
	definition := self gearWithModifier: 3 for: attribute.
	type := definition type.
	talent := CGTalent new
			label: 'First';
			yourself.
	related := CGTalent new
			label: 'Related';
			yourself.
	talent addRelatedTalent: related.
	related addRelatedTalent: talent.
	talentPool := CGTalentPool new
			add: talent;
			yourself.
	definition talentSlots: {CGTalentSlot pool: talentPool}.
	bonus := CGSetBonus
			pieces: 1
			attributes: #()
			talents: #().
	brand := CGBrandSet new
			pieceBonuses: {bonus};
			yourself.
	definition setMembership: brand.
	pool := CGItemPool new
			add: definition;
			yourself.
	catalog := CGCatalog new
			registerItem: definition;
			registerPool: pool;
			yourself.
	server publish: catalog.
	self assert: type isCatalogSealed.
	self assert: attribute isCatalogSealed.
	self assert: related isCatalogSealed.
	self should: [ definition label: 'Changed' ] raise: Error.
	self should: [ type proficiencyTarget: 3 ] raise: Error.
	self should: [ talentPool add: CGTalent new ] raise: Error.
	self should: [ bonus statContributions: #() ] raise: Error.
	self should: [ catalog registerItem: definition copy ] raise: Error.
	draft := catalog copy.
	draft registerItem: definition copy.
	self assert: catalog items size equals: 1.
	self assert: draft items size equals: 2.
	poolDraft := pool copy.
	poolDraft add: definition copy.
	self assert: pool members size equals: 1.
	self assert: poolDraft members size equals: 2.
	talentDraft := talent copy.
	talentDraft addRelatedTalent: CGTalent new.
	self assert: talent relatedTalents size equals: 1.
	self assert: talentDraft relatedTalents size equals: 2
]

{ #category : 'tests' }
CGCatalogReleaseTest >> testServerPinsEachEncounterAndItsPoolUntilItEnds [
	| server first second firstCatalog secondCatalog firstPool secondPool oldRelease newRelease oldEncounter newEncounter slot |
	server := CGCatalogServer new.
	slot := CGEquipmentSlot accepting: CGGearType.
	self should: [ server beginEncounterWithSlots: {slot} ] raise: Error.
	first := CGGear new
			type: CGGearType new;
			yourself.
	second := first copy.
	firstPool := CGItemPool new
			add: first;
			yourself.
	secondPool := CGItemPool new
			add: second;
			yourself.
	firstCatalog := CGCatalog new
			registerItem: first;
			registerPool: firstPool;
			yourself.
	secondCatalog := CGCatalog new
			registerItem: second;
			registerPool: secondPool;
			yourself.
	oldRelease := server publish: firstCatalog.
	oldEncounter := server beginEncounterWithSlots: {slot}.
	newRelease := server publish: secondCatalog.
	newEncounter := server beginEncounterWithSlots: {slot}.
	self assert: oldEncounter catalogRelease identicalTo: oldRelease.
	self assert: newEncounter catalogRelease identicalTo: newRelease.
	self assert: newRelease previousRelease identicalTo: oldRelease.
	self assert: oldRelease number equals: 1.
	self assert: newRelease number equals: 2.
	self
		assert: (oldEncounter catalogRelease
				drawFromPool: firstPool
				atLevel: 40
				tier: CGItemTier superior
				using: (Random seed: 1)
				requests: #()) item
		identicalTo: first.
	self
		assert: (newEncounter catalogRelease
				drawFromPool: secondPool
				atLevel: 40
				tier: CGItemTier superior
				using: (Random seed: 1)
				requests: #()) item
		identicalTo: second.
	self
		should: [ self generate: second in: oldEncounter catalogRelease ]
		raise: Error.
	self should: [ oldEncounter initializeCatalogRelease: newRelease ] raise: Error.
	self assert: oldEncounter catalogRelease identicalTo: oldRelease
]
