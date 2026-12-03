Class {
	#name : 'CGTGNegotiatorsDilemmaTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGNegotiatorsDilemmaTest >> criticalDamageIn: build mode: mode catalog: catalog [
	| attribute context |
	attribute := catalog named: 'Critical Hit Damage' among: catalog attributes.
	context := CGStatContext sourceItem: nil recipient: #wearer.
	context combatMode: mode.
	^ (build
		calculateStat: (catalog statRuleFor: attribute)
		base: 0
		context: context) value
]

{ #category : 'support' }
CGTGNegotiatorsDilemmaTest >> criticalHitFrom: weapon on: target damage: amount at: time mode: mode nearby: someDistances [
	^ CGWeaponHitEvent
		confirmedFrom: weapon
		target: target
		at: time
		facts: {#critical -> true.
				#damage -> amount.
				#combatMode -> mode.
				#nearbyEnemies -> someDistances}
]

{ #category : 'support' }
CGTGNegotiatorsDilemmaTest >> crowdControlEffectsIn: build for: event catalog: catalog [
	| rule |
	rule := (catalog named: 'Crowd Control' among: catalog talents) gameplayRules
			first.
	^ (build receiveConfirmedEvent: event)
		select: [ :effect | effect rule == rule ]
]

{ #category : 'support' }
CGTGNegotiatorsDilemmaTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Negotiator''s Dilemma ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 51)
				requests: #() ]
]

{ #category : 'tests' }
CGTGNegotiatorsDilemmaTest >> testPveBackpackAndDeathStackCapWithCombatReset [
	| catalog kit weapon build base effects |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Backpack' 'Gloves' 'Kneepads') in: catalog.
	weapon := self weaponIn: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	base := self
			criticalDamageIn: build
			mode: #pve
			catalog: catalog.
	#(#a #b #c #d)
		withIndexDo: [ :target :time | 
			effects := self
					crowdControlEffectsIn: build
					for: (self
							criticalHitFrom: weapon
							on: target
							damage: 100
							at: time
							mode: #pve
							nearby: #())
					catalog: catalog.
			time < 4
				ifTrue: [ self assert: effects size equals: 1 ]
				ifFalse: [ self assert: effects isEmpty ] ].
	effects := self
			crowdControlEffectsIn: build
			for: (self
					criticalHitFrom: weapon
					on: #a
					damage: 100
					at: 5
					mode: #pve
					nearby: #())
			catalog: catalog.
	self assert: (effects collect: #target) asArray equals: #(#b #c).
	self assert: (effects allSatisfy: [ :effect | effect value closeTo: 112 ]).
	11
		timesRepeat: [ self
				crowdControlEffectsIn: build
				for: (CGEnemyDefeatEvent
						confirmed: #a
						at: 6
						nearby: nil)
				catalog: catalog.
			self
				crowdControlEffectsIn: build
				for: (self
						criticalHitFrom: weapon
						on: #a
						damage: 100
						at: 6
						mode: #pve
						nearby: #())
				catalog: catalog ].
	self
		assert: ((self
				criticalDamageIn: build
				mode: #pve
				catalog: catalog) closeTo: base + 1).
	effects := self
			crowdControlEffectsIn: build
			for: (CGGameplayEvent
					confirmed: #combatEnded
					source: #wearer
					target: nil
					at: 7)
			catalog: catalog.
	self assert: effects first value equals: 0.
	self
		assert: ((self
				criticalDamageIn: build
				mode: #pve
				catalog: catalog) closeTo: base)
]

{ #category : 'tests' }
CGTGNegotiatorsDilemmaTest >> testPveSharesConfirmedDamageOnlyFromAnExistingMarkAndKeepsItsCause [
	| catalog kit weapon build base hit effects share confirmed rehit expiry |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Gloves' 'Kneepads') in: catalog.
	weapon := self weaponIn: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	base := self
			criticalDamageIn: build
			mode: #pve
			catalog: catalog.
	hit := self
			criticalHitFrom: weapon
			on: #first
			damage: 100
			at: 1
			mode: #pve
			nearby: #().
	effects := self
			crowdControlEffectsIn: build
			for: hit
			catalog: catalog.
	self assert: (effects collect: #kind) asArray equals: #(crowdControlMarked).
	self assert: effects first value equals: 20.
	hit := self
			criticalHitFrom: weapon
			on: #second
			damage: 100
			at: 2
			mode: #pve
			nearby: #().
	effects := self
			crowdControlEffectsIn: build
			for: hit
			catalog: catalog.
	self assert: (effects collect: #kind) asArray equals: #(crowdControlMarked).
	rehit := self
			criticalHitFrom: weapon
			on: #first
			damage: 120
			at: 3
			mode: #pve
			nearby: #().
	share := (self
			crowdControlEffectsIn: build
			for: rehit
			catalog: catalog) first.
	self assert: share kind equals: #applyDamage.
	self assert: share event identicalTo: rehit.
	self assert: share target identicalTo: #second.
	self assert: (share value closeTo: 72).
	confirmed := CGDamageAppliedEvent
			confirmedDamage: 52
			to: #second
			from: weapon
			defeated: true
			at: 3
			cause: share.
	effects := self
			crowdControlEffectsIn: build
			for: confirmed
			catalog: catalog.
	self
		assert: (effects collect: #kind) asArray
		equals: #(crowdControlDeathStacks).
	self assert: effects first value equals: 1.
	self
		assert: ((self
				criticalDamageIn: build
				mode: #pve
				catalog: catalog) closeTo: base + 0.10).
	self
		assert: (self
				crowdControlEffectsIn: build
				for: (CGEnemyDefeatEvent
						confirmed: #second
						at: 4
						nearby: nil)
				catalog: catalog) isEmpty.
	self
		assert: (self
				crowdControlEffectsIn: build
				for: (self
						criticalHitFrom: weapon
						on: #first
						damage: 100
						at: 20
						mode: #pve
						nearby: #())
				catalog: catalog) isEmpty.
	expiry := self
			criticalHitFrom: weapon
			on: #first
			damage: 100
			at: 21
			mode: #pve
			nearby: #().
	self
		assert: ((self
				crowdControlEffectsIn: build
				for: expiry
				catalog: catalog) collect: #kind) asArray
		equals: #(crowdControlMarked)
]

{ #category : 'tests' }
CGTGNegotiatorsDilemmaTest >> testPvpUsesItsMarkCapTransferRadiusAndBackpackFraction [
	| catalog kit weapon build base effects share confirmation |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Backpack' 'Gloves') in: catalog.
	weapon := self weaponIn: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	base := self
			criticalDamageIn: build
			mode: #pvp
			catalog: catalog.
	#(#a #b #c #d #e)
		withIndexDo: [ :target :time | 
			effects := self
					crowdControlEffectsIn: build
					for: (self
							criticalHitFrom: weapon
							on: target
							damage: 100
							at: time
							mode: #pvp
							nearby: #())
					catalog: catalog.
			time < 5
				ifTrue: [ self assert: effects first value equals: 10 ]
				ifFalse: [ self assert: effects isEmpty ] ].
	effects := self
			crowdControlEffectsIn: build
			for: (self
					criticalHitFrom: weapon
					on: #a
					damage: 100
					at: 6
					mode: #pvp
					nearby: {#b -> 12.
							#c -> 12.01.
							#e -> 1})
			catalog: catalog.
	self assert: effects size equals: 1.
	share := effects first.
	self assert: share target identicalTo: #b.
	self assert: (share value closeTo: 70).
	self assert: share combatMode equals: #pvp.
	confirmation := CGDamageAppliedEvent
			confirmedDamage: 70
			to: #b
			from: weapon
			defeated: true
			at: 6
			cause: share.
	self
		crowdControlEffectsIn: build
		for: confirmation
		catalog: catalog.
	self
		assert: ((self
				criticalDamageIn: build
				mode: #pvp
				catalog: catalog) closeTo: base + 0.02)
]

{ #category : 'support' }
CGTGNegotiatorsDilemmaTest >> weaponIn: catalog [
	^ (catalog named: 'Police M4' among: catalog items)
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 51)
		requests: #()
]
