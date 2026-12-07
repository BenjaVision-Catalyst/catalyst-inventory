"
Verifies that source declarations are resolved against the catalog being built.
"
Class {
	#name : 'CGCatalogBuilderTest',
	#superclass : 'TestCase',
	#instVars : [
		'attributeName'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'definitions' }
CGCatalogBuilderTest >> exampleRewards [
	<itemPoolDefinition>
	^ CGPoolSpec new
		poolClass: CGItemPool;
		label: 'Example Rewards';
		members: #(exampleRifle);
		yourself
]

{ #category : 'definitions' }
CGCatalogBuilderTest >> exampleRifle [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		type: #rifleType;
		label: 'Example Rifle';
		comment: 'A general-purpose rifle.';
		addTalentPool: #rifleTalents;
		yourself
]

{ #category : 'definitions' }
CGCatalogBuilderTest >> healthDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Health Damage';
		unit: #fraction;
		yourself
]

{ #category : 'definitions' }
CGCatalogBuilderTest >> rapid [
	<talentDefinition>
	^ CGTalent new
		label: 'Rapid';
		yourself
]

{ #category : 'definitions' }
CGCatalogBuilderTest >> rifleTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Rifle Talents';
		comment: 'Talents available to rifles.';
		members: #(rapid);
		yourself
]

{ #category : 'definitions' }
CGCatalogBuilderTest >> rifleType [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGWeaponType;
		label: 'Example Rifle Type';
		comment: 'The shared layout for rifles.';
		addMajor: attributeName maximum: 0.21;
		yourself
]

{ #category : 'running' }
CGCatalogBuilderTest >> setUp [
	super setUp.
	attributeName := #healthDamage
]

{ #category : 'tests' }
CGCatalogBuilderTest >> testDuplicateNameIdentifiesTheSource [
	self
		should: [ CGCatalogBuilder
				build: CGCatalog
				from: {self.
						self} ]
		raise: Error
		withExceptionDo: [ :error | 
			self
				assert: error messageText
				equals: 'CGCatalogBuilderTest>>healthDamage: Duplicate definition name #healthDamage' ]
]

{ #category : 'tests' }
CGCatalogBuilderTest >> testReadsAWeaponSpecDirectly [
	| spec |
	spec := CGTGAssaultRifles new acr.
	self assert: spec type equals: #assaultRifle.
	self assert: spec label equals: 'ACR'.
	self assert: spec fixedAttributes first equals: #weaponDamage -> 58896.5
]

{ #category : 'tests' }
CGCatalogBuilderTest >> testResolvesNamesWithinEachBuild [
	| first second firstAttribute secondAttribute weapon pool |
	first := CGCatalogBuilder build: CGCatalog from: {self}.
	second := CGCatalogBuilder build: CGCatalog from: {self}.
	firstAttribute := first attributes first.
	secondAttribute := second attributes first.
	self deny: firstAttribute == secondAttribute.
	self
		assert: first itemTypes first attributeLayout majorSlots first rules first attribute
		identicalTo: firstAttribute.
	self
		assert: second itemTypes first attributeLayout majorSlots first rules first attribute
		identicalTo: secondAttribute.
	weapon := first items first.
	pool := first named: 'Rifle Talents' among: first pools.
	self assert: weapon type identicalTo: first itemTypes first.
	self assert: weapon comment equals: 'A general-purpose rifle.'.
	self assert: weapon type comment equals: 'The shared layout for rifles.'.
	self assert: pool comment equals: 'Talents available to rifles.'.
	self assert: weapon talentSlots first talentPool identicalTo: pool.
	self assert: pool members first identicalTo: first talents first.
	self
		assert: (first named: 'Example Rewards' among: first pools) members first
		identicalTo: weapon
]

{ #category : 'tests' }
CGCatalogBuilderTest >> testStatKeySurvivesRenameAndSerialization [
	| left right unrelated |
	left := (CGCatalogBuilder build: CGCatalog from: {self}) attributes first.
	right := (CGCatalogBuilder build: CGCatalog from: {self}) attributes first.
	right label: 'Damage to health'.
	right := STON fromString: (STON toString: right).
	unrelated := CGAttribute new
			catalogKey: #anotherStat;
			label: left label;
			unit: left unit;
			yourself.
	self assert: left catalogKey equals: #healthDamage.
	self assert: right catalogKey equals: left catalogKey.
	self assert: (left hasSameStatIdentityAs: right).
	self deny: (left hasSameStatIdentityAs: unrelated)
]

{ #category : 'tests' }
CGCatalogBuilderTest >> testUnknownNameIdentifiesTheSource [
	attributeName := #missingDamage.
	self
		should: [ CGCatalogBuilder build: CGCatalog from: {self} ]
		raise: Error
		withExceptionDo: [ :error | 
			self
				assert: error messageText
				equals: 'CGCatalogBuilderTest>>rifleType: Unknown definition #missingDamage' ]
]
