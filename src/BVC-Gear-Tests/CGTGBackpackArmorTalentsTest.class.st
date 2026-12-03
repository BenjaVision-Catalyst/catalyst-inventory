"
Verifies the armor backpack talents and fixed named gear.
"
Class {
	#name : 'CGTGBackpackArmorTalentsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGBackpackArmorTalentsTest >> armorAt: points [
	^ CGArmorSnapshot
		of: #wearer
		current: points
		maximum: 1000
]

{ #category : 'fixtures' }
CGTGBackpackArmorTalentsTest >> backpackWith: aName in: aCatalog [
	^ self
		itemNamed: 'Gila Guard Backpack'
		withTalent: aName
		in: aCatalog
]

{ #category : 'fixtures' }
CGTGBackpackArmorTalentsTest >> criticalHitFrom: aWeapon armor: points mode: mode at: time [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: time
		facts: {#critical -> true.
				#combatMode -> mode.
				#wearerArmor -> (self armorAt: points)}
]

{ #category : 'fixtures' }
CGTGBackpackArmorTalentsTest >> defeatAt: time mode: mode wearer: wasWearer [
	^ CGEnemyDefeatEvent
		confirmed: #enemy
		at: time
		nearby: nil
		facts: {#wearerDefeat -> wasWearer.
				#combatMode -> mode.
				#wearerArmor -> (self armorAt: 500)}
		cause: nil
]

{ #category : 'fixtures' }
CGTGBackpackArmorTalentsTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 31)
		requests: #()
]

{ #category : 'fixtures' }
CGTGBackpackArmorTalentsTest >> itemNamed: aLabel withTalent: aName in: aCatalog [
	| item talent |
	item := aCatalog named: aLabel among: aCatalog items.
	talent := aCatalog named: aName among: aCatalog talents.
	^ item
		newInstanceUsing: (Random seed: 31)
		requests: {CGTalentSelectionRequest slot: item talentSlots first talent: talent}
]

{ #category : 'tests' }
CGTGBackpackArmorTalentsTest >> testAdrenalineRushUsesIndividualEnemyTimersAndAnInclusiveRadius [
	| catalog standard perfect |
	catalog := ThatGameCatalog buildCatalog.
	standard := self backpackWith: 'Adrenaline Rush' in: catalog.
	perfect := self instanceNamed: 'Matador' in: catalog.
	{{standard.
			#pve.
			200.
			10.
			5.
			3}.
		{perfect.
			#pve.
			230.
			10.
			5.
			3}.
		{standard.
			#pvp.
			60.
			8.
			4.
			2}.
		{perfect.
			#pvp.
			100.
			10.
			4.
			2}}
		do: [ :row | 
			| build observe effects radius duration cap |
			radius := row fourth.
			duration := row fifth.
			cap := row sixth.
			build := CGGearSet equippedItems: {row first} confirmedAt: 0.
			observe := [ :distances :time | 
				build
					receiveConfirmedEvent: (CGEnemyProximityEvent
							confirmedWithArmor: (self armorAt: 250)
							enemies: distances
							combatMode: row second
							at: time) ].
			effects := observe
					value: {#a -> radius.
							#outside -> (radius + 0.1)}
					value: 1.
			self assert: effects size equals: 1.
			self assert: effects first value closeTo: row third.
			self assert: effects first durationSeconds equals: duration.
			self assert: (observe value: {#a -> radius} value: 1.5) isEmpty.
			effects := observe
					value: {#a -> radius.
							#b -> 0.
							#c -> 0.
							#d -> 0}
					value: 2.
			self assert: effects size equals: cap - 1.
			self assert: (observe value: {#d -> 0} value: 2.5) isEmpty.
			effects := observe
					value: {#d -> 0.
							#a -> radius}
					value: 1 + duration.
			self assert: effects size equals: 1.
			effects := observe
					value: {#d -> 0.
							#a -> radius.
							#c -> 0.
							#b -> 0}
					value: 2 + duration.
			self assert: effects size equals: cap - 1 ]
]

{ #category : 'tests' }
CGTGBackpackArmorTalentsTest >> testBloodsuckerRefreshesCapWithoutRestoringConsumedStacks [
	| catalog standard perfect |
	catalog := ThatGameCatalog buildCatalog.
	standard := self backpackWith: 'Bloodsucker' in: catalog.
	perfect := self instanceNamed: 'Liquid Engineer' in: catalog.
	{{standard.
			#pve.
			100.
			10}.
		{standard.
			#pvp.
			150.
			2}.
		{perfect.
			#pve.
			120.
			10}.
		{perfect.
			#pvp.
			250.
			2}}
		do: [ :row | 
			| build event effect mode cap |
			mode := row second.
			cap := row fourth.
			build := CGGearSet equippedItems: {row first} confirmedAt: 0.
			self
				assert: (build
						receiveConfirmedEvent: (self
								defeatAt: 1
								mode: mode
								wearer: false)) isEmpty.
			event := self
					defeatAt: 2
					mode: mode
					wearer: true.
			effect := (build receiveConfirmedEvent: event) first.
			self assert: effect event identicalTo: event.
			self assert: effect target identicalTo: #wearer.
			self assert: effect addedArmorPoints closeTo: row third.
			self assert: effect stackCount equals: 1.
			build receiveConfirmedEvent: (effect confirmedAt: 2).
			effect := (build
					receiveConfirmedEvent: (CGGrenadeResolvedEvent
							confirmedFor: #grenade
							armor: (self armorAt: 400)
							defeats: 10
							combatMode: mode
							at: 3)) first.
			self assert: effect stackCount equals: cap.
			self assert: effect armorCapacity closeTo: cap * row third.
			self assert: effect addedArmorPoints closeTo: (cap - 1) * row third.
			effect := (build
					receiveConfirmedEvent: (self
							defeatAt: 12
							mode: mode
							wearer: true)) first.
			self assert: effect stackCount equals: cap.
			self assert: effect addedArmorPoints equals: 0.
			self assert: effect durationSeconds equals: 10.
			effect := (build
					receiveConfirmedEvent: (self
							defeatAt: 22
							mode: mode
							wearer: true)) first.
			self assert: effect stackCount equals: 1.
			self assert: effect addedArmorPoints closeTo: row third ]
]

{ #category : 'tests' }
CGTGBackpackArmorTalentsTest >> testClutchUsesStrictThresholdAndModeSpecificDefeatWindow [
	| catalog standard perfect weapon redCore fixedGear |
	catalog := ThatGameCatalog buildCatalog.
	standard := self backpackWith: 'Clutch' in: catalog.
	perfect := self instanceNamed: 'Devil''s Due' in: catalog.
	weapon := self
			itemNamed: 'ACR'
			withTalent: 'Steady Handed'
			in: catalog.
	redCore := catalog named: 'Weapon Damage Bonus' among: catalog attributes.
	fixedGear := CGGear new
			type: CGGearType new;
			attributeLayout: (CGAttributeLayout
					fixed: {CGAttributeValue attribute: redCore magnitude: 0.15}
					major: #()
					minor: #());
			yourself.
	{{standard.
			#pve.
			150.
			0.025.
			4.
			0}.
		{standard.
			#pve.
			150.
			0.025.
			10.
			7}.
		{perfect.
			#pve.
			200.
			0.025.
			5.
			0}.
		{standard.
			#pvp.
			150.
			0.04.
			8.
			7}.
		{perfect.
			#pvp.
			250.
			0.04.
			6.
			0}}
		do: [ :row | 
			| build hit effects mode threshold |
			mode := row second.
			threshold := row third.
			build := CGGearSet
					equippedItems: {row first.
							weapon} , ((1 to: row sixth) collect: [ :index | fixedGear newInstance ])
					confirmedAt: 0.
			hit := [ :armor :time | 
				build
					receiveConfirmedEvent: (self
							criticalHitFrom: weapon
							armor: armor
							mode: mode
							at: time) ].
			self assert: (hit value: threshold value: 1) isEmpty.
			effects := hit value: threshold - 1 value: 2.
			self assert: effects first kind identicalTo: #repairArmor.
			self assert: effects first value closeTo: (1001 - threshold) * row fourth.
			build
				receiveConfirmedEvent: (self
						defeatAt: 3
						mode: mode
						wearer: true).
			self assert: (hit value: 1000 value: 3.5) isEmpty.
			self
				assert: (hit value: 900 value: 2.9 + row fifth) first value
				closeTo: 100 * row fourth.
			self assert: (hit value: 900 value: 3 + row fifth) isEmpty ]
]

{ #category : 'tests' }
CGTGBackpackArmorTalentsTest >> testGalvanizeScopesTheGrantFromTheAffectedEnemy [
	| catalog standard perfect |
	catalog := ThatGameCatalog buildCatalog.
	standard := self backpackWith: 'Galvanize' in: catalog.
	perfect := self instanceNamed: 'Lavoisier' in: catalog.
	{{standard.
			#pve.
			400.
			20.
			10.
			0}.
		{perfect.
			#pve.
			500.
			30.
			10.
			0}.
		{standard.
			#pvp.
			250.
			8.
			3.
			3}.
		{perfect.
			#pvp.
			300.
			14.
			3.
			3}}
		do: [ :row | 
			| build status effects dist |
			build := CGGearSet equippedItems: {row first} confirmedAt: 0.
			dist := row fourth.
			status := [ :name :target :time | 
				CGStatusAppliedEvent
					confirmed: name
					from: #wearer
					target: target
					armor: (self armorAt: 900)
					allyDistances: {#edge -> dist.
							#outside -> (dist + 0.1).
							#wearer -> 0}
					combatMode: row second
					at: time
					cause: nil ].
			self
				assert: (build
						receiveConfirmedEvent: (status
								value: #burn
								value: #enemy
								value: 1)) isEmpty.
			effects := build
					receiveConfirmedEvent: (status
							value: #blind
							value: #enemy
							value: 2).
			self assert: (effects collect: #target) asArray equals: #(wearer edge).
			effects
				do: [ :effect | 
					self assert: effect value closeTo: row third.
					self assert: effect durationSeconds equals: row fifth ].
			row sixth > 0
				ifTrue: [ self
						assert: (build
								receiveConfirmedEvent: (status
										value: #shock
										value: #otherEnemy
										value: 4.9)) isEmpty ].
			#(ensnare confuse shock)
				withIndexDo: [ :name :index | 
					effects := build
							receiveConfirmedEvent: (status
									value: name
									value: #otherEnemy
									value: 2 + (index * row sixth)).
					self assert: effects size equals: 2 ] ]
]

{ #category : 'tests' }
CGTGBackpackArmorTalentsTest >> testLeadershipOnlyUsesCompletedMovesAndSharesTheWearerGrant [
	| catalog standard perfect |
	catalog := ThatGameCatalog buildCatalog.
	standard := self backpackWith: 'Leadership' in: catalog.
	perfect := self instanceNamed: 'Cap''n' in: catalog.
	{{standard.
			#pve.
			150.
			300}.
		{perfect.
			#pve.
			200.
			600}.
		{standard.
			#pvp.
			80.
			160}.
		{perfect.
			#pvp.
			80.
			240}}
		do: [ :row | 
			| build complete effects mode |
			mode := row second.
			build := CGGearSet equippedItems: {row first} confirmedAt: 0.
			complete := [ :distance :time | 
				CGCoverMoveCompletedEvent
					confirmedWithArmor: (self armorAt: 300)
					nearestEnemyMetres: distance
					allies: #(ally)
					combatMode: mode
					at: time ].
			self
				assert: (build
						receiveConfirmedEvent: (CGCoverChangedEvent
								confirmedFor: #wearer
								state: #coverToCover
								allies: #(ally)
								combatMode: mode
								at: 1)) isEmpty.
			effects := build receiveConfirmedEvent: (complete value: 10.01 value: 2).
			self assert: (effects collect: #target) asArray equals: #(wearer ally).
			effects
				do: [ :effect | 
					self assert: effect value closeTo: row third.
					self assert: effect durationSeconds equals: 10 ].
			self
				assert: (build receiveConfirmedEvent: (complete value: 10 value: 11.9)) isEmpty.
			effects := build receiveConfirmedEvent: (complete value: 10 value: 12).
			effects do: [ :effect | self assert: effect value closeTo: row fourth ].
			self assert: (build coverObservation factAt: #coverState) equals: #inCover ]
]

{ #category : 'tests' }
CGTGBackpackArmorTalentsTest >> testNamedBackpacksKeepFixedPerfectTalentsAndStandardPool [
	| catalog pool |
	catalog := ThatGameCatalog buildCatalog.
	pool := catalog named: 'Backpack Talents' among: catalog pools.
	self
		assert: (#('Bloodsucker' 'Leadership' 'Protector' 'Adrenaline Rush' 'Galvanize' 'Clutch' 'Safeguard')
				allSatisfy: [ :label | pool members anySatisfy: [ :talent | talent label = label ] ]).
	#(#('Liquid Engineer' 'Perfect Bloodsucker') #('Cap''n' 'Perfect Leadership') #('Matador' 'Perfect Adrenaline Rush') #('Lavoisier' 'Perfect Galvanize') #('Devil''s Due' 'Perfect Clutch') #('Momma Badger' 'Perfect Safeguard'))
		do: [ :row | 
			| carried talent |
			carried := self instanceNamed: row first in: catalog.
			talent := catalog named: row second among: catalog talents.
			self assert: carried talents first identicalTo: talent.
			self deny: (pool members identityIncludes: talent) ]
]

{ #category : 'tests' }
CGTGBackpackArmorTalentsTest >> testProtectorRequiresDamageToTheEquippedDeployedShield [
	| catalog backpack shield outsider build hit effects ready |
	catalog := ThatGameCatalog buildCatalog.
	backpack := self backpackWith: 'Protector' in: catalog.
	shield := self instanceNamed: 'Bulwark Shield' in: catalog.
	outsider := self instanceNamed: 'Bulwark Shield' in: catalog.
	build := CGGearSet
			equippedItems: {backpack.
					shield}
			confirmedAt: 0.
	hit := [ :aShield :amount :time | 
		CGShieldDamagedEvent
			confirmedFor: aShield
			amount: amount
			armor: (self armorAt: 400)
			allies: #(ally wearer teammate)
			combatMode: #pve
			at: time ].
	self
		assert: (build
				receiveConfirmedEvent: (hit
						value: shield
						value: 110
						value: 1)) isEmpty.
	ready := shield item cooldownDuration.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: shield
				at: ready
				nearby: nil).
	self
		assert: (build
				receiveConfirmedEvent: (hit
						value: outsider
						value: 110
						value: ready)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (hit
						value: shield
						value: 0
						value: ready)) isEmpty.
	effects := build
			receiveConfirmedEvent: (hit
					value: shield
					value: 100
					value: ready).
	self assert: (effects collect: #target) asArray equals: #(wearer ally teammate).
	self assert: (effects collect: #value) asArray equals: #(50.0 150.0 150.0).
	self assert: (effects allSatisfy: [ :effect | effect durationSeconds = 3 ]).
	self
		assert: (build
				receiveConfirmedEvent: (hit
						value: shield
						value: 50
						value: ready + 2.9)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (hit
						value: shield
						value: 50
						value: ready + 3)) size
		equals: 3
]

{ #category : 'tests' }
CGTGBackpackArmorTalentsTest >> testSafeguardUsesRegularArmorAtTheStatQuery [
	| catalog standard perfect repair |
	catalog := ThatGameCatalog buildCatalog.
	standard := self backpackWith: 'Safeguard' in: catalog.
	perfect := self instanceNamed: 'Momma Badger' in: catalog.
	repair := catalog
			statRuleFor: (catalog named: 'Gadget Repair' among: catalog attributes).
	{{standard.
			2.30}.
		{perfect.
			2.60}}
		do: [ :row | 
			| build context value baseline |
			build := CGGearSet equippedItems: {row first} confirmedAt: 0.
			context := CGStatContext sourceItem: nil recipient: #ally.
			value := [ (build
					calculateStat: repair
					base: 100
					context: context) value ].
			baseline := value value.
			context wearerArmor: (self armorAt: 999).
			self assert: value value equals: baseline.
			context wearerArmor: (self armorAt: 1000).
			self assert: value value closeTo: baseline * row second.
			context wearerArmor: (self armorAt: 0).
			self assert: value value equals: baseline ]
]
