Class {
	#name : 'CGTGCavalierTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'assertions' }
CGTGCavalierTest >> assertStat: aLabel base: aBase equals: expected in: aBuild catalog: aCatalog context: aContext [
	| actual |
	actual := self
			stat: aLabel
			base: aBase
			in: aBuild
			catalog: aCatalog
			context: aContext.
	self
		assert: (actual closeTo: expected)
		description: [ aLabel , ' expected ' , expected printString , ', received '
				, actual printString ]
]

{ #category : 'fixtures' }
CGTGCavalierTest >> cover: position inCombat: fighting mode: mode premade: premade at: aTime [
	^ CGCombatCoverEvent
		confirmedFor: #wearer
		state: position
		allies: #(ally)
		inCombat: fighting
		premadeParty: premade
		combatMode: mode
		at: aTime
]

{ #category : 'assertions' }
CGTGCavalierTest >> effect: aKind in: someEffects [
	^ someEffects detect: [ :effect | effect kind == aKind ]
]

{ #category : 'fixtures' }
CGTGCavalierTest >> gadgetDamageTo: anActor [
	^ (CGIncomingDamageStatContext recipient: anActor enemyDistanceMetres: 10)
		incomingGadgetDamage: true;
		yourself
]

{ #category : 'fixtures' }
CGTGCavalierTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 23)
		requests: #()
]

{ #category : 'fixtures' }
CGTGCavalierTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Cavalier ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 23)
				requests: #() ]
]

{ #category : 'assertions' }
CGTGCavalierTest >> stat: aLabel base: aBase in: aBuild catalog: aCatalog context: aContext [
	| attribute |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: aBase
		context: aContext) value
]

{ #category : 'tests' }
CGTGCavalierTest >> testCavalierChargesOnlyOutOfCoverAndSharesTheFullPveWindow [
	| catalog pieces pack build gadgetDamage weaponDamage effects charge grant recipient protection hazardRule damageRule immunityRule |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads') in: catalog.
	pack := self instanceNamed: 'NinjaBike Messenger Backpack' in: catalog.
	build := CGGearSet equippedItems: pieces , {pack} confirmedAt: 0.
	gadgetDamage := self gadgetDamageTo: #wearer.
	weaponDamage := CGIncomingDamageStatContext
			recipient: #wearer
			enemyDistanceMetres: 10.
	build
		receiveConfirmedEvent: (self
				cover: #exposed
				inCombat: true
				mode: #pve
				premade: false
				at: 0).
	build receiveConfirmedTimeTickAt: 2.5.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 90
		in: build
		catalog: catalog
		context: gadgetDamage.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 100
		in: build
		catalog: catalog
		context: weaponDamage.
	build
		receiveConfirmedEvent: (self
				cover: #inCover
				inCombat: true
				mode: #pve
				premade: false
				at: 4).
	build receiveConfirmedTimeTickAt: 9.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 80
		in: build
		catalog: catalog
		context: gadgetDamage.
	build
		receiveConfirmedEvent: (self
				cover: #exposed
				inCombat: true
				mode: #pve
				premade: false
				at: 9).
	effects := build receiveConfirmedTimeTickAt: 15.
	charge := self effect: #cavalierCharged in: effects.
	grant := self effect: #grantTimedStatBonus in: effects.
	self assert: charge durationSeconds equals: 10.
	self assert: grant target identicalTo: #ally.
	self assert: grant expiresAt equals: 25.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 50
		in: build
		catalog: catalog
		context: gadgetDamage.
	self
		assertStat: 'Movement Debuff Immunity'
		base: 0
		equals: 1
		in: build
		catalog: catalog
		context: gadgetDamage.
	hazardRule := catalog
			statRuleFor: (catalog named: 'Hazard Protection' among: catalog attributes).
	damageRule := catalog
			statRuleFor: (catalog named: 'Damage Taken' among: catalog attributes).
	immunityRule := catalog
			statRuleFor: (catalog named: 'Movement Debuff Immunity' among: catalog attributes).
	protection := (build
			calculateStat: hazardRule
			base: 0
			context: gadgetDamage) value.
	recipient := CGGearSet equippedItems: #() confirmedAt: 15.
	self
		assert: ((recipient
				calculateStat: hazardRule
				base: 0
				context: (self gadgetDamageTo: #ally)
				applyingTimedEffects: {grant}) value closeTo: protection).
	self
		assert: (recipient
				calculateStat: damageRule
				base: 100
				context: (self gadgetDamageTo: #ally)
				applyingTimedEffects: {grant}) value
		equals: 50.
	self
		assert: (recipient
				calculateStat: immunityRule
				base: 0
				context: (self gadgetDamageTo: #ally)
				applyingTimedEffects: {grant}) value
		equals: 1.
	self
		assert: (recipient
				calculateStat: damageRule
				base: 100
				context: (CGIncomingDamageStatContext
						recipient: #ally
						enemyDistanceMetres: 10)
				applyingTimedEffects: {grant}) value
		equals: 100.
	build receiveConfirmedTimeTickAt: 25.
	recipient receiveConfirmedTimeTickAt: 25.
	self
		assert: (recipient
				calculateStat: damageRule
				base: 100
				context: (self gadgetDamageTo: #ally)
				applyingTimedEffects: {grant}) value
		equals: 100.
	build receiveConfirmedTimeTickAt: 26.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 95
		in: build
		catalog: catalog
		context: gadgetDamage
]

{ #category : 'tests' }
CGTGCavalierTest >> testCavalierUsesArmourCoresAndCanonicalThresholds [
	| catalog definition pieces build active |
	catalog := ThatGameCatalog buildCatalog.
	definition := catalog named: 'Cavalier' among: catalog classifiedSets.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	pieces
		do: [ :piece | 
			| core |
			self assert: piece setMembership identicalTo: definition.
			self assert: piece tier identicalTo: CGItemTier gearSet.
			self assert: piece talents isEmpty.
			core := piece item attributeLayout majorSlots first rules first.
			self assert: core attribute label equals: 'Armour'.
			self assert: core minimum equals: 16594.
			self assert: core maximum equals: 170000.
			self assert: piece item attributeLayout minorSlots size equals: 1 ].
	build := CGGearSet equippedItems: (pieces first: 3) confirmedAt: 0.
	active := (build activationFor: definition) activeBonuses.
	self assert: (active collect: #requiredPieces) asArray equals: #(2 3).
	self
		assert: ((active flatCollect: #statContributions)
				collect: [ :stat | 
					{stat attribute label.
						stat magnitude} ]) asArray
		equals: #(#('Hazard Protection' 0.30) #('Gadget Repair Bonus' 0.40)).
	self assert: (build activationFor: definition) activeTalents isEmpty
]

{ #category : 'tests' }
CGTGCavalierTest >> testLeavingCombatClearsPartialChargeAndPvpSoloKeepsOnlyPersonalProtection [
	| catalog pieces build context effects |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest') in: catalog.
	build := CGGearSet equippedItems: pieces confirmedAt: 0.
	context := self gadgetDamageTo: #wearer.
	build
		receiveConfirmedEvent: (self
				cover: #exposed
				inCombat: true
				mode: #pvp
				premade: false
				at: 0).
	build
		receiveConfirmedEvent: (self
				cover: #exposed
				inCombat: false
				mode: #pvp
				premade: false
				at: 2).
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 100
		in: build
		catalog: catalog
		context: context.
	build
		receiveConfirmedEvent: (self
				cover: #exposed
				inCombat: true
				mode: #pvp
				premade: false
				at: 3).
	self assert: (build receiveConfirmedTimeTickAt: 11.999) isEmpty.
	effects := build receiveConfirmedTimeTickAt: 12.
	self assert: (effects collect: #kind) asArray equals: #(cavalierCharged).
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 28
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Movement Debuff Immunity'
		base: 0
		equals: 1
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGCavalierTest >> testPvpUpgradesUseThePublishedRateCapAndPremadeAllyDuration [
	| catalog pieces build context effects charge grant |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	build := CGGearSet equippedItems: pieces confirmedAt: 0.
	context := self gadgetDamageTo: #wearer.
	build
		receiveConfirmedEvent: (self
				cover: #exposed
				inCombat: true
				mode: #pvp
				premade: true
				at: 0).
	build receiveConfirmedTimeTickAt: 5.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 40
		in: build
		catalog: catalog
		context: context.
	effects := build receiveConfirmedTimeTickAt: 6.
	charge := self effect: #cavalierCharged in: effects.
	grant := self effect: #grantTimedStatBonus in: effects.
	self assert: charge durationSeconds equals: 18.
	self assert: grant expiresAt equals: 24.
	self assert: grant combatMode equals: #pvp.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 28
		in: build
		catalog: catalog
		context: context.
	build receiveConfirmedTimeTickAt: 25.
	self
		assertStat: 'Damage Taken'
		base: 100
		equals: 88
		in: build
		catalog: catalog
		context: context
]
