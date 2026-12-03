Class {
	#name : 'CGTGConcentratedCompanyTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'assertions' }
CGTGConcentratedCompanyTest >> assertStat: aLabel base: aBase equals: expected in: aBuild catalog: aCatalog context: aContext [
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
CGTGConcentratedCompanyTest >> defeat: anEnemy contributors: actors at: aTime [
	^ CGEnemyDefeatEvent
		confirmed: anEnemy
		at: aTime
		nearby: nil
		facts: {#contributors -> actors}
		cause: nil
]

{ #category : 'assertions' }
CGTGConcentratedCompanyTest >> effect: aKind in: someEffects [
	^ someEffects detect: [ :effect | effect kind == aKind ]
]

{ #category : 'fixtures' }
CGTGConcentratedCompanyTest >> hit: aTarget with: aWeapon at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: aTarget
		at: aTime
		facts: {#damage -> 10}
]

{ #category : 'fixtures' }
CGTGConcentratedCompanyTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 23)
		requests: #()
]

{ #category : 'fixtures' }
CGTGConcentratedCompanyTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Concentrated Company ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 23)
				requests: #() ]
]

{ #category : 'assertions' }
CGTGConcentratedCompanyTest >> stat: aLabel base: aBase in: aBuild catalog: aCatalog context: aContext [
	| attribute |
	attribute := aCatalog named: aLabel among: aCatalog attributes.
	^ (aBuild
		calculateStat: (aCatalog statRuleFor: attribute)
		base: aBase
		context: aContext) value
]

{ #category : 'tests' }
CGTGConcentratedCompanyTest >> testCamaraderiePveMarkLimitAndOriginalExpiry [
	| catalog pieces weapon build expired effects |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Backpack') in: catalog.
	weapon := self instanceNamed: 'Police M4' in: catalog.
	build := CGGearSet equippedItems: pieces , {weapon} confirmedAt: 0.
	#(first second third fourth)
		do: [ :actor | 
			self
				assert: (self
						effect: #camaraderieMarked
						in: (build
								receiveConfirmedEvent: (self
										hit: actor
										with: weapon
										at: 1))) target
				identicalTo: actor ].
	effects := build
			receiveConfirmedEvent: (self
					hit: #fifth
					with: weapon
					at: 2).
	self
		deny: (effects anySatisfy: [ :effect | effect kind == #camaraderieMarked ]).
	effects := build
			receiveConfirmedEvent: (self
					hit: #first
					with: weapon
					at: 10).
	self
		deny: (effects anySatisfy: [ :effect | effect kind == #camaraderieMarked ]).
	effects := build
			receiveConfirmedEvent: (self
					defeat: #first
					contributors: #(wearer)
					at: 11).
	expired := effects select: [ :effect | effect kind == #camaraderieMarkCleared ].
	self
		assert: (expired collect: #target) asArray
		equals: #(first second third fourth).
	self
		deny: (effects anySatisfy: [ :effect | effect kind == #camaraderieStacksChanged ])
]

{ #category : 'tests' }
CGTGConcentratedCompanyTest >> testCamaraderiePvpChestAndBackpackUseThePublishedCapAndMagnitudes [
	| catalog pieces weapon build context baseDamage baseCritical effects |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	weapon := self instanceNamed: 'Police M4' in: catalog.
	build := CGGearSet equippedItems: pieces , {weapon} confirmedAt: 0.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	context := CGStatContext sourceItem: weapon recipient: #wearer.
	baseDamage := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	baseCritical := self
			stat: 'Critical Hit Damage'
			base: 0
			in: build
			catalog: catalog
			context: context.
	#(first second third fourth)
		do: [ :actor | 
			self
				assert: (self
						effect: #camaraderieMarked
						in: (build
								receiveConfirmedEvent: (self
										hit: actor
										with: weapon
										at: 1))) durationSeconds
				equals: 8 ].
	effects := build
			receiveConfirmedEvent: (self
					hit: #fifth
					with: weapon
					at: 1).
	self
		deny: (effects anySatisfy: [ :effect | effect kind == #camaraderieMarked ]).
	effects := build
			receiveConfirmedEvent: (self
					defeat: #first
					contributors: #(wearer allyOne allyTwo allyThree gadgetOne gadgetTwo gadgetThree)
					at: 2).
	self
		assert: (self effect: #camaraderieStacksChanged in: effects) value
		equals: 6.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseDamage + 36
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Critical Hit Damage'
		base: 0
		equals: baseCritical + 0.30
		in: build
		catalog: catalog
		context: context.
	effects := build receiveConfirmedTimeTickAt: 10.
	self
		assert: (self effect: #camaraderieStacksChanged in: effects) value
		equals: 5.
	build equippedItems: (pieces first: 3) , {weapon} confirmedAt: 11.
	build equippedItems: pieces , {weapon} confirmedAt: 12.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseDamage
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGConcentratedCompanyTest >> testCamaraderieUsesDistinctContributorsAndDecaysOneStackAtATime [
	| catalog pieces weapon build context baseDamage baseCritical sources defeat effects |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Backpack') in: catalog.
	weapon := self instanceNamed: 'Police M4' in: catalog.
	build := CGGearSet equippedItems: pieces , {weapon} confirmedAt: 0.
	context := CGStatContext sourceItem: weapon recipient: #wearer.
	baseDamage := self
			stat: 'Weapon Damage'
			base: 100
			in: build
			catalog: catalog
			context: context.
	baseCritical := self
			stat: 'Critical Hit Damage'
			base: 0
			in: build
			catalog: catalog
			context: context.
	effects := build
			receiveConfirmedEvent: (self
					hit: #target
					with: weapon
					at: 1).
	self
		assert: (self effect: #camaraderieMarked in: effects) durationSeconds
		equals: 10.
	sources := {#wearer.
			#ally.
			#deployedGadget.
			#ally}.
	defeat := self
			defeat: #target
			contributors: sources
			at: 2.
	sources at: 2 put: #newActor.
	(defeat factAt: #contributors) at: 2 put: #anotherActor.
	self
		assert: (defeat factAt: #contributors)
		equals: #(wearer ally deployedGadget ally).
	effects := build receiveConfirmedEvent: defeat.
	self
		assert: (self effect: #camaraderieMarkCleared in: effects) target
		identicalTo: #target.
	self
		assert: (self effect: #camaraderieStacksChanged in: effects) value
		equals: 3.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseDamage + 18
		in: build
		catalog: catalog
		context: context.
	self
		assertStat: 'Critical Hit Damage'
		base: 0
		equals: baseCritical + 0.09
		in: build
		catalog: catalog
		context: context.
	effects := build receiveConfirmedTimeTickAt: 12.
	self
		assert: (self effect: #camaraderieStacksChanged in: effects) value
		equals: 2.
	self
		assertStat: 'Weapon Damage'
		base: 100
		equals: baseDamage + 12
		in: build
		catalog: catalog
		context: context.
	self
		assert: (self
				effect: #camaraderieStacksChanged
				in: (build receiveConfirmedTimeTickAt: 32)) value
		equals: 0.
	self
		assertStat: 'Critical Hit Damage'
		base: 0
		equals: baseCritical
		in: build
		catalog: catalog
		context: context
]

{ #category : 'tests' }
CGTGConcentratedCompanyTest >> testUnmarkedDefeatAndMissingCreditDoNotGrantStacks [
	| catalog pieces weapon build mark effects |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest') in: catalog.
	weapon := self instanceNamed: 'Police M4' in: catalog.
	build := CGGearSet equippedItems: pieces , {weapon} confirmedAt: 0.
	mark := self
			hit: #target
			with: weapon
			at: 1.
	build receiveConfirmedEvent: mark.
	effects := build
			receiveConfirmedEvent: (self
					defeat: #other
					contributors: #(wearer ally)
					at: 2).
	self
		deny: (effects anySatisfy: [ :effect | effect kind == #camaraderieStacksChanged ]).
	effects := build
			receiveConfirmedEvent: (CGEnemyDefeatEvent
					confirmed: #target
					at: 3
					nearby: nil).
	self
		assert: (self effect: #camaraderieMarkCleared in: effects) target
		identicalTo: #target.
	self
		deny: (effects anySatisfy: [ :effect | effect kind == #camaraderieStacksChanged ])
]
