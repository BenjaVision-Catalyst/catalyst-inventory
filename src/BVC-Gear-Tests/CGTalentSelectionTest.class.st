"
Checks shared talent pools, fixed and requested selections, and integration with item generation.
"
Class {
	#name : 'CGTalentSelectionTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'tests' }
CGTalentSelectionTest >> testExplicitTalentRequestsPreserveSlotOrder [
	| fixed poolTalent slot item request result |
	fixed := CGTalent new
			label: 'Ready';
			yourself.
	poolTalent := CGTalent new
			label: 'Swift';
			yourself.
	slot := CGTalentSlot
			pool: (CGTalentPool new
					add: poolTalent;
					yourself).
	item := self
			weaponWithTalentSlots: {CGTalentSlot fixed: fixed.
					slot}.
	request := CGTalentSelectionRequest slot: slot talent: poolTalent.
	result := item newInstanceUsing: nil requests: {request}.
	self assert: result talents size equals: 2.
	self assert: result talents first identicalTo: fixed.
	self assert: result talents second identicalTo: poolTalent
]

{ #category : 'tests' }
CGTalentSelectionTest >> testGenerationRejectsUnavailableOrDuplicateTalentRequests [
	| talent other pool slot differentSlot item request |
	talent := CGTalent new
			label: 'Ready';
			yourself.
	other := CGTalent new
			label: 'Ready';
			yourself.
	pool := CGTalentPool new
			add: talent;
			yourself.
	slot := CGTalentSlot pool: pool.
	differentSlot := CGTalentSlot pool: pool.
	item := self weaponWithTalentSlots: {slot}.
	request := CGTalentSelectionRequest slot: slot talent: other.
	self should: [ item newInstanceUsing: nil requests: {request} ] raise: Error.
	request := CGTalentSelectionRequest slot: differentSlot talent: talent.
	self should: [ item newInstanceUsing: nil requests: {request} ] raise: Error.
	request := CGTalentSelectionRequest slot: slot talent: talent.
	self
		should: [ item
				newInstanceUsing: nil
				requests: {request.
						request} ]
		raise: Error.
	item talentSlots: {CGTalentSlot pool: CGTalentPool new}.
	self should: [ item newInstanceUsing: nil requests: #() ] raise: Error
]

{ #category : 'tests' }
CGTalentSelectionTest >> testItemTypesShareATalentPoolAndKeepTheExactRolledTalent [
	| standard perfect pool catalog first second itemInstance sameSeed expected description |
	standard := CGTalent new
			label: 'Steady Aim';
			scope: 'The equipped weapon';
			yourself.
	perfect := CGTalent new
			label: 'Perfect Steady Aim';
			addRelatedTalent: standard;
			yourself.
	pool := CGTalentPool new
			add: standard;
			add: perfect;
			yourself.
	catalog := CGCatalog new
			registerTalent: standard;
			registerTalent: perfect;
			registerPool: pool;
			yourself.
	first := self weaponWithTalentSlots: {CGTalentSlot pool: pool}.
	second := self weaponWithTalentSlots: {CGTalentSlot pool: pool}.
	expected := pool members at: ((Random seed: 42) nextInteger: 2).
	itemInstance := first newInstanceUsing: (Random seed: 42) requests: #().
	sameSeed := second newInstanceUsing: (Random seed: 42) requests: #().
	self
		assert: first talentSlots first talentPool
		identicalTo: second talentSlots first talentPool.
	self assert: catalog pools first identicalTo: pool.
	self assert: catalog talents second identicalTo: perfect.
	self assert: perfect relatedTalents first identicalTo: standard.
	self deny: standard == perfect.
	self assert: itemInstance talents first identicalTo: expected.
	self assert: sameSeed talents first identicalTo: expected.
	self assert: (pool includes: first newInstance talents first).
	description := itemInstance magritteDescription children
			detect: [ :field | field label = 'Talents' ].
	self assert: (description read: itemInstance) first identicalTo: expected
]

{ #category : 'tests' }
CGTalentSelectionTest >> testNamedItemCanOverrideTheTypeWithAFixedTalent [
	| talent fixed pool item roll |
	talent := CGTalent new
			label: 'Ready';
			yourself.
	fixed := CGTalent new
			label: 'Perfect Ready';
			yourself.
	pool := CGTalentPool new
			add: talent;
			yourself.
	item := self weaponWithTalentSlots: {CGTalentSlot pool: pool}.
	item talentSlots: {CGTalentSlot fixed: fixed}.
	roll := item newInstanceUsing: nil requests: #().
	self assert: roll talents first identicalTo: fixed.
	self assert: item type talentSlots first talentPool identicalTo: pool.
	item talentSlots: #().
	self assert: (item newInstanceUsing: nil requests: #()) talents isEmpty.
	self assert: roll talents first identicalTo: fixed
]

{ #category : 'tests' }
CGTalentSelectionTest >> testPoolDrawCanHonorAttributeAndTalentRequestsTogether [
	| talent talentSlot attribute attributeSlot layout eligible ineligible pool rollRequest talentRequest result |
	talent := CGTalent new
			label: 'Ready';
			yourself.
	talentSlot := CGTalentSlot
			pool: (CGTalentPool new
					add: talent;
					yourself).
	attribute := CGAttribute new
			label: 'Range';
			yourself.
	attributeSlot := CGAttributeSlot
			rules: {CGAttributeRollRule attribute: attribute maximum: 6}.
	layout := CGAttributeLayout
			fixed: #()
			major: #()
			minor: {attributeSlot}.
	eligible := self weaponWithTalentSlots: {talentSlot}.
	ineligible := self weaponWithTalentSlots: #().
	eligible attributeLayout: layout.
	ineligible attributeLayout: layout.
	pool := CGItemPool new
			add: ineligible;
			add: eligible;
			yourself.
	rollRequest := CGAttributeRollRequest
			slot: attributeSlot
			minimum: 4
			maximum: 4.
	talentRequest := CGTalentSelectionRequest slot: talentSlot talent: talent.
	result := pool
			drawWith: (Random seed: 42)
			requests: {rollRequest.
					talentRequest}.
	self assert: result item identicalTo: eligible.
	self assert: result minorAttributeRolls first value magnitude equals: 4.
	self assert: result talents first identicalTo: talent
]

{ #category : 'fixtures' }
CGTalentSelectionTest >> weaponWithTalentSlots: someSlots [
	| type |
	type := CGWeaponType new
			talentSlots: someSlots;
			yourself.
	^ CGWeapon new
		type: type;
		yourself
]
