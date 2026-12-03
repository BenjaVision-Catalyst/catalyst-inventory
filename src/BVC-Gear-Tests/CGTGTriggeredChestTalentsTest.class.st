"
Tests confirmed event rules and their named chest definitions.
"
Class {
	#name : 'CGTGTriggeredChestTalentsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGTriggeredChestTalentsTest >> damageStatIn: aCatalog [
	^ aCatalog
		statRuleFor: (aCatalog named: 'Weapon Damage' among: aCatalog attributes)
]

{ #category : 'fixtures' }
CGTGTriggeredChestTalentsTest >> depletionIn: aBuild mode: mode at: time [
	^ aBuild
		receiveConfirmedEvent: (CGArmorDepletedEvent
				confirmedFor: #wearer
				maximumArmor: 1000
				combatMode: mode
				at: time)
]

{ #category : 'fixtures' }
CGTGTriggeredChestTalentsTest >> gadgetDefeatFrom: aGadget sample: aSample mode: aMode at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGGadgetHitEvent
				confirmedDefeatFrom: aGadget
				target: #enemy
				at: aTime
				combatMode: aMode
				chanceSample: aSample)
]

{ #category : 'fixtures' }
CGTGTriggeredChestTalentsTest >> gadgetHitFrom: aGadget target: anEnemy mode: mode at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGGadgetHitEvent
				confirmedFrom: aGadget
				target: anEnemy
				at: aTime
				combatMode: mode)
]

{ #category : 'fixtures' }
CGTGTriggeredChestTalentsTest >> gadgetWithCooldown: seconds [
	^ CGGadget new
		type: CGGadgetType new;
		cooldownDuration: seconds;
		newInstance
]

{ #category : 'fixtures' }
CGTGTriggeredChestTalentsTest >> itemNamed: aLabel in: aCatalog [
	^ aCatalog named: aLabel among: aCatalog items
]

{ #category : 'fixtures' }
CGTGTriggeredChestTalentsTest >> startCooldownFor: aGadget at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #gadgetCooldownStarted
				source: aGadget
				target: nil
				at: aTime)
]

{ #category : 'tests' }
CGTGTriggeredChestTalentsTest >> testFocusUsesFullSecondsAndResetsOnLowMagnificationOrSwap [
	| catalog standard named weapon other stat |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Focus' in: catalog.
	named := (self itemNamed: 'Pristine Example' in: catalog) newInstance.
	weapon := self
			weaponNamed: 'ACR'
			withTalent: 'Steady Handed'
			in: catalog.
	other := self
			weaponNamed: 'MP7'
			withTalent: 'Steady Handed'
			in: catalog.
	stat := self damageStatIn: catalog.
	{{standard.
			#pve.
			1.05.
			1.50}.
		{standard.
			#pvp.
			1.07.
			1.50}.
		{named.
			#pve.
			1.06.
			1.60}.
		{named.
			#pvp.
			1.10.
			1.60}}
		do: [ :row | 
			| build context base damage |
			build := CGGearSet
					equippedItems: {row first.
							weapon.
							other}.
			context := (CGStatContext sourceItem: weapon recipient: #enemy)
					combatMode: row second;
					yourself.
			damage := [ (build
					calculateStat: stat
					base: 100
					context: context) value ].
			base := damage value.
			build
				receiveConfirmedEvent: (CGWeaponScopeEvent
						scopedWith: 7.9
						for: weapon
						at: 0).
			build advanceConfirmedTimeTo: 2.
			self assert: damage value equals: base.
			build
				receiveConfirmedEvent: (CGWeaponScopeEvent
						scopedWith: 8
						for: weapon
						at: 3).
			build
				receiveConfirmedEvent: (CGWeaponScopeEvent
						scopedWith: 12
						for: weapon
						at: 3.5).
			build advanceConfirmedTimeTo: 3.9.
			self assert: damage value equals: base.
			build advanceConfirmedTimeTo: 4.
			self assert: (damage value - (base * row third)) abs < 0.000001.
			build advanceConfirmedTimeTo: 19.
			self assert: (damage value - (base * row fourth)) abs < 0.000001.
			build
				receiveConfirmedEvent: (CGWeaponSwapEvent
						confirmedFrom: weapon
						to: other
						at: 19).
			self assert: damage value equals: base.
			build
				receiveConfirmedEvent: (CGWeaponScopeEvent
						scopedWith: 8
						for: weapon
						at: 20).
			build advanceConfirmedTimeTo: 21.
			build receiveConfirmedEvent: (CGWeaponScopeEvent unscopedFor: weapon at: 21).
			self assert: damage value equals: base ]
]

{ #category : 'tests' }
CGTGTriggeredChestTalentsTest >> testPendingReductionsOnTheSameCooldownCompose [
	| catalog vest weapon gadget build first second |
	catalog := ThatGameCatalog buildCatalog.
	vest := self vestWith: 'Tag Team' in: catalog.
	weapon := (self itemNamed: 'ACR' in: catalog) newInstance.
	gadget := self gadgetWithCooldown: 50.
	build := CGGearSet
			equippedItems: {vest.
					weapon.
					gadget}
			confirmedAt: 0.
	self
		gadgetHitFrom: gadget
		target: #first
		mode: #pve
		at: 1
		in: build.
	first := (self
			weaponHitFrom: weapon
			target: #first
			zone: #leg
			mode: #pve
			at: 2
			in: build) first.
	self
		gadgetHitFrom: gadget
		target: #second
		mode: #pve
		at: 6
		in: build.
	second := (self
			weaponHitFrom: weapon
			target: #second
			zone: #leg
			mode: #pve
			at: 6
			in: build) first.
	self assert: first value identicalTo: second value.
	build receiveConfirmedEvent: (first confirmedAt: 7).
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 37.
	build receiveConfirmedEvent: (second confirmedAt: 7).
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 31
]

{ #category : 'tests' }
CGTGTriggeredChestTalentsTest >> testSkilledBanksOneResetAndConsumesItWhenTheNextCooldownStarts [
	| catalog gear gadget build effects |
	catalog := ThatGameCatalog buildCatalog.
	gear := self vestWith: 'Skilled' in: catalog.
	gadget := self gadgetWithCooldown: 5.
	build := CGGearSet
			equippedItems: {gear.
					gadget}
			confirmedAt: 0.
	self
		assert: (self
				gadgetDefeatFrom: gadget
				sample: 0
				mode: #pve
				at: 5
				in: build) isEmpty.
	self
		assert: (self
				gadgetDefeatFrom: gadget
				sample: 0
				mode: #pve
				at: 6
				in: build) isEmpty.
	effects := self
			startCooldownFor: gadget
			at: 7
			in: build.
	self assert: effects size equals: 1.
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 5.
	build receiveConfirmedEvent: (effects first confirmedAt: 7).
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 0.
	self
		assert: (self
				startCooldownFor: gadget
				at: 8
				in: build) isEmpty.
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 5
]

{ #category : 'tests' }
CGTGTriggeredChestTalentsTest >> testSkilledUsesAuthoritativeSamplesAndConfirmsResets [
	| catalog standard named |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Skilled' in: catalog.
	named := (self itemNamed: 'Caesar''s Guard' in: catalog) newInstance.
	{{standard.
			#pve.
			0.25}.
		{standard.
			#pvp.
			0.20}.
		{named.
			#pve.
			0.30}.
		{named.
			#pvp.
			0.25}}
		do: [ :row | 
			| build ready cooling effects |
			ready := self gadgetWithCooldown: 1.
			cooling := self gadgetWithCooldown: 20.
			build := CGGearSet
					equippedItems: {row first.
							ready.
							cooling}
					confirmedAt: 0.
			self
				assert: (self
						gadgetDefeatFrom: ready
						sample: row third
						mode: row second
						at: 1
						in: build) isEmpty.
			effects := self
					gadgetDefeatFrom: ready
					sample: row third - 0.01
					mode: row second
					at: 2
					in: build.
			self assert: effects size equals: 1.
			self assert: effects first target identicalTo: cooling.
			self assert: (build gadgetCooldownRemainingFor: cooling) equals: 18.
			build receiveConfirmedEvent: (effects first confirmedAt: 2).
			self assert: (build gadgetCooldownRemainingFor: cooling) equals: 0.
			self assert: (build gadgetCooldownRemainingFor: ready) equals: 0 ]
]

{ #category : 'tests' }
CGTGTriggeredChestTalentsTest >> testSparkKeepsTheOriginalWindowAndEmitsItsModeDuration [
	| catalog standard named gadget outsider stat |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Spark' in: catalog.
	named := (self itemNamed: 'Door-Kicker’s Knock' in: catalog) newInstance.
	gadget := self gadgetWithCooldown: 10.
	outsider := self gadgetWithCooldown: 10.
	stat := self damageStatIn: catalog.
	{{standard.
			#pve.
			15.
			1.15}.
		{standard.
			#pvp.
			8.
			1.14}.
		{named.
			#pve.
			20.
			1.18}.
		{named.
			#pvp.
			12.
			1.18}}
		do: [ :row | 
			| build context damage base effects expiry |
			build := CGGearSet
					equippedItems: {row first.
							gadget}
					confirmedAt: 0.
			context := (CGStatContext sourceItem: nil recipient: #enemy)
					combatMode: row second;
					yourself.
			damage := [ (build
					calculateStat: stat
					base: 100
					context: context) value ].
			base := damage value.
			self
				assert: (self
						gadgetHitFrom: outsider
						target: #enemy
						mode: row second
						at: 1
						in: build) isEmpty.
			effects := self
					gadgetHitFrom: gadget
					target: #enemy
					mode: row second
					at: 2
					in: build.
			self assert: effects first kind equals: #sparkActivated.
			self assert: effects first durationSeconds equals: row third.
			self assert: (damage value - (base * row fourth)) abs < 0.000001.
			self
				assert: (self
						gadgetHitFrom: gadget
						target: #enemy
						mode: row second
						at: 3
						in: build) isEmpty.
			expiry := 2 + row third.
			build advanceConfirmedTimeTo: expiry.
			self assert: damage value equals: base.
			self
				assert: (self
						gadgetHitFrom: gadget
						target: #enemy
						mode: row second
						at: expiry
						in: build) size
				equals: 1 ]
]

{ #category : 'tests' }
CGTGTriggeredChestTalentsTest >> testTagTeamRetainsMarksWithoutActiveCooldownsAndRejectsStaleReductions [
	| catalog vest weapon long short build effects pending |
	catalog := ThatGameCatalog buildCatalog.
	vest := self vestWith: 'Tag Team' in: catalog.
	weapon := (self itemNamed: 'ACR' in: catalog) newInstance.
	long := self gadgetWithCooldown: 20.
	short := self gadgetWithCooldown: 5.
	build := CGGearSet
			equippedItems: {vest.
					weapon.
					long.
					short}
			confirmedAt: 0.
	self
		assert: (self
				gadgetHitFrom: long
				target: #first
				mode: #pve
				at: 1
				in: build) first target
		identicalTo: #first.
	effects := self
			gadgetHitFrom: short
			target: #second
			mode: #pve
			at: 2
			in: build.
	self
		assert: (effects collect: #kind) asArray
		equals: #(clearTagTeamMark markTagTeamTarget).
	self
		assert: (self
				weaponHitFrom: weapon
				target: #first
				zone: #leg
				mode: #pve
				at: 3
				in: build) isEmpty.
	effects := self
			weaponHitFrom: weapon
			target: #second
			zone: #leg
			mode: #pve
			at: 4
			in: build.
	self
		assert: (effects collect: #kind) asArray
		equals: #(reduceGadgetCooldown reduceGadgetCooldown clearTagTeamMark).
	(effects select: [ :effect | effect confirmationKind notNil ])
		do: [ :effect | build receiveConfirmedEvent: (effect confirmedAt: 4) ].
	self assert: (build gadgetCooldownRemainingFor: long) equals: 10.
	self assert: (build gadgetCooldownRemainingFor: short) equals: 0.
	self
		assert: (self
				gadgetHitFrom: long
				target: #third
				mode: #pve
				at: 7.9
				in: build) isEmpty.
	self
		assert: (self
				gadgetHitFrom: long
				target: #third
				mode: #pve
				at: 8
				in: build) size
		equals: 1.
	self
		assert: (self
				weaponHitFrom: weapon
				target: #third
				zone: #leg
				mode: #pve
				at: 14
				in: build) isEmpty.
	self
		startCooldownFor: long
		at: 14
		in: build.
	pending := (self
			weaponHitFrom: weapon
			target: #third
			zone: #leg
			mode: #pve
			at: 14
			in: build) first.
	self
		startCooldownFor: long
		at: 34
		in: build.
	build receiveConfirmedEvent: (pending confirmedAt: 34).
	self assert: (build gadgetCooldownRemainingFor: long) equals: 20
]

{ #category : 'tests' }
CGTGTriggeredChestTalentsTest >> testTraumaUsesSeparateHeadAndChestTimers [
	| catalog standard named weapon |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Trauma' in: catalog.
	named := (self itemNamed: 'Cherished' in: catalog) newInstance.
	weapon := (self itemNamed: 'ACR' in: catalog) newInstance.
	{{standard.
			#pve.
			30}.
		{standard.
			#pvp.
			35}.
		{named.
			#pve.
			20}.
		{named.
			#pvp.
			25}}
		do: [ :row | 
			| build attack effects |
			build := CGGearSet
					equippedItems: {row first.
							weapon}.
			attack := [ :zone :time | 
				self
					weaponHitFrom: weapon
					target: #enemy
					zone: zone
					mode: row second
					at: time
					in: build ].
			self assert: (attack value: #body value: 0) isEmpty.
			effects := attack value: #head value: 1.
			self assert: effects first value equals: #blind.
			self assert: effects first durationSeconds isNil.
			self assert: (attack value: #chest value: 2) first value equals: #bleed.
			self assert: (attack value: #head value: 3) isEmpty.
			self assert: (attack value: #chest value: 1 + row third) isEmpty.
			self
				assert: (attack value: #head value: 1 + row third) first value
				equals: #blind.
			self
				assert: (attack value: #chest value: 2 + row third) first value
				equals: #bleed ]
]

{ #category : 'tests' }
CGTGTriggeredChestTalentsTest >> testUnbreakableRepairsTheDocumentedAmountAtItsExactCooldown [
	| catalog standard named |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Unbreakable' in: catalog.
	named := (self itemNamed: 'Zero F’s' in: catalog) newInstance.
	{{standard.
			#pve.
			60.
			950}.
		{standard.
			#pvp.
			30.
			200}.
		{named.
			#pve.
			55.
			1000}.
		{named.
			#pvp.
			30.
			350}}
		do: [ :row | 
			| build effect |
			build := CGGearSet equippedItems: {row first}.
			effect := (self
					depletionIn: build
					mode: row second
					at: 0) first.
			self assert: effect kind equals: #repairArmor.
			self assert: effect target identicalTo: #wearer.
			self assert: effect value equals: row fourth.
			self assert: (build receiveConfirmedEvent: (effect confirmedAt: 0)) isEmpty.
			self
				assert: (self
						depletionIn: build
						mode: row second
						at: row third - 0.01) isEmpty.
			self
				assert: (self
						depletionIn: build
						mode: row second
						at: row third) first value
				equals: row fourth ]
]

{ #category : 'fixtures' }
CGTGTriggeredChestTalentsTest >> vestWith: aTalentName in: aCatalog [
	| vest talent |
	vest := self itemNamed: 'Gila Guard Vest' in: aCatalog.
	talent := aCatalog named: aTalentName among: aCatalog talents.
	^ vest
		newInstanceUsing: (Random seed: 17)
		requests: {CGTalentSelectionRequest slot: vest talentSlots first talent: talent}
]

{ #category : 'fixtures' }
CGTGTriggeredChestTalentsTest >> weaponHitFrom: aWeapon target: anEnemy zone: aZone mode: aMode at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: aWeapon
				target: anEnemy
				at: aTime
				facts: {#hitZone -> aZone.
						#combatMode -> aMode})
]

{ #category : 'fixtures' }
CGTGTriggeredChestTalentsTest >> weaponNamed: aWeaponName withTalent: aTalentName in: aCatalog [
	| weapon talent |
	weapon := self itemNamed: aWeaponName in: aCatalog.
	talent := aCatalog named: aTalentName among: aCatalog talents.
	^ weapon
		newInstanceUsing: (Random seed: 17)
		requests: {CGTalentSelectionRequest slot: weapon talentSlots first talent: talent}
]
