"
Verifies authored backpack damage talents and their confirmed server effects.
"
Class {
	#name : 'CGTGBackpackDamageTalentsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGBackpackDamageTalentsTest >> assertActivationFrom: anEvent duration: seconds in: aBuild for: aBackpack [
	| effect |
	effect := (aBuild receiveConfirmedEvent: anEvent)
			detect: [ :each | each kind == #talentBonusActivated ].
	self assert: effect event identicalTo: anEvent.
	self assert: effect origin identicalTo: aBackpack.
	self assert: effect durationSeconds equals: seconds
]

{ #category : 'fixtures' }
CGTGBackpackDamageTalentsTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 17)
		requests: #()
]

{ #category : 'fixtures' }
CGTGBackpackDamageTalentsTest >> itemNamed: anItemName withTalent: aTalentName in: aCatalog [
	| item talent |
	item := aCatalog named: anItemName among: aCatalog items.
	talent := aCatalog named: aTalentName among: aCatalog talents.
	^ item
		newInstanceUsing: (Random seed: 17)
		requests: {CGTalentSelectionRequest slot: item talentSlots first talent: talent}
]

{ #category : 'fixtures' }
CGTGBackpackDamageTalentsTest >> stat: aLabel in: aBuild catalog: aCatalog from: aSource mode: aMode [
	| stat context |
	stat := aCatalog
			statRuleFor: (aCatalog named: aLabel among: aCatalog attributes).
	context := (CGStatContext sourceItem: aSource recipient: #enemy)
			combatMode: aMode;
			yourself.
	^ (aBuild
		calculateStat: stat
		base: 100
		context: context) value
]

{ #category : 'fixtures' }
CGTGBackpackDamageTalentsTest >> statusAppliedToEnemy: isEnemy mode: mode at: time [
	^ CGStatusAppliedEvent
		confirmed: #shock
		from: #wearer
		target: #target
		enemy: isEnemy
		combatMode: mode
		at: time
		cause: nil
]

{ #category : 'tests' }
CGTGBackpackDamageTalentsTest >> testBackpackPoolAndNamedPerfectDefinitions [
	| catalog pool backpacks |
	catalog := ThatGameCatalog buildCatalog.
	pool := catalog named: 'Backpack Talents' among: catalog pools.
	self
		assert: (#('Combined Arms' 'Shock and Awe' 'Tech Support' 'Vigilance' 'Wicked')
				allSatisfy: [ :label | pool members anySatisfy: [ :talent | talent label = label ] ]).
	backpacks := catalog items select: [ :item | item type label = 'Backpack' ].
	self
		assert: (backpacks
				count: [ :item | item talentSlots anySatisfy: [ :slot | slot talentPool == pool ] ])
		equals: 37.
	#(#('Force Multiplier' 'Perfect Combined Arms' 'Combined Arms') #('Percussive Maintenance' 'Perfect Tech Support' 'Tech Support') #('Strategic Alignment' 'Perfect Shock and Awe' 'Shock and Awe') #('The Gift' 'Perfect Vigilance' 'Vigilance') #('Anarchist''s Cookbook' 'Perfectly Wicked' 'Wicked'))
		do: [ :row | 
			| standard perfect instance |
			standard := catalog named: row third among: catalog talents.
			perfect := catalog named: row second among: catalog talents.
			instance := self instanceNamed: row first in: catalog.
			self assert: instance talents first identicalTo: perfect.
			self assert: (perfect relatedTalents identityIncludes: standard).
			self deny: (pool members identityIncludes: perfect) ]
]

{ #category : 'tests' }
CGTGBackpackDamageTalentsTest >> testCombinedArmsRefreshesWithoutStackingAndRejectsAllies [
	| catalog standard perfect weapon outsider gadget |
	catalog := ThatGameCatalog buildCatalog.
	standard := self
			itemNamed: 'Gila Guard Backpack'
			withTalent: 'Combined Arms'
			in: catalog.
	perfect := self instanceNamed: 'Force Multiplier' in: catalog.
	weapon := self
			itemNamed: 'ACR'
			withTalent: 'Steady Handed'
			in: catalog.
	outsider := self
			itemNamed: 'ACR'
			withTalent: 'Steady Handed'
			in: catalog.
	gadget := self instanceNamed: 'Assault Turret' in: catalog.
	{{standard.
			#pve.
			0.25.
			3}.
		{standard.
			#pvp.
			0.12.
			4}.
		{perfect.
			#pve.
			0.30.
			3}.
		{perfect.
			#pvp.
			0.16.
			4}}
		do: [ :row | 
			| backpack mode build baseline value |
			backpack := row first.
			mode := row second.
			build := CGGearSet
					equippedItems: {backpack.
							weapon.
							gadget}
					confirmedAt: 0.
			value := [ self
					stat: 'Gadget Damage'
					in: build
					catalog: catalog
					from: gadget
					mode: mode ].
			baseline := value value.
			self
				assert: (build
						receiveConfirmedEvent: (self
								weaponHitFrom: weapon
								enemy: false
								mode: mode
								at: 1)) isEmpty.
			self
				assert: (build
						receiveConfirmedEvent: (self
								weaponHitFrom: outsider
								enemy: true
								mode: mode
								at: 2)) isEmpty.
			self assert: value value equals: baseline.
			self
				assertActivationFrom: (self
						weaponHitFrom: weapon
						enemy: true
						mode: mode
						at: 3)
				duration: row fourth
				in: build
				for: backpack.
			self assert: (value value - (baseline * (1 + row third))) abs < 0.000001.
			self
				assertActivationFrom: (self
						weaponHitFrom: weapon
						enemy: true
						mode: mode
						at: 4)
				duration: row fourth
				in: build
				for: backpack.
			build advanceConfirmedTimeTo: 3 + row fourth.
			self assert: (value value - (baseline * (1 + row third))) abs < 0.000001.
			build advanceConfirmedTimeTo: 4 + row fourth.
			self assert: value value equals: baseline ]
]

{ #category : 'tests' }
CGTGBackpackDamageTalentsTest >> testHostileStatusActivatesTheAuthoredDamageAndRepairGroups [
	| catalog shock perfectShock wicked perfectWicked |
	catalog := ThatGameCatalog buildCatalog.
	shock := self
			itemNamed: 'Gila Guard Backpack'
			withTalent: 'Shock and Awe'
			in: catalog.
	perfectShock := self instanceNamed: 'Strategic Alignment' in: catalog.
	wicked := self
			itemNamed: 'Gila Guard Backpack'
			withTalent: 'Wicked'
			in: catalog.
	perfectWicked := self instanceNamed: 'Anarchist''s Cookbook' in: catalog.
	{{shock.
			#pve.
			0.20.
			20.
			#('Gadget Damage' 'Gadget Repair')}.
		{shock.
			#pvp.
			0.08.
			15.
			#('Gadget Damage' 'Gadget Repair')}.
		{perfectShock.
			#pve.
			0.20.
			27.
			#('Gadget Damage' 'Gadget Repair')}.
		{perfectShock.
			#pvp.
			0.12.
			20.
			#('Gadget Damage' 'Gadget Repair')}.
		{wicked.
			#pve.
			0.18.
			20.
			#('Weapon Damage')}.
		{perfectWicked.
			#pvp.
			0.18.
			27.
			#('Weapon Damage')}}
		do: [ :row | 
			| build values baselines otherMode |
			build := CGGearSet equippedItems: {row first} confirmedAt: 0.
			values := [ :mode | 
				row fifth
					collect: [ :label | 
						self
							stat: label
							in: build
							catalog: catalog
							from: nil
							mode: mode ] ].
			baselines := values value: row second.
			otherMode := row second == #pvp ifTrue: [ #pve ] ifFalse: [ #pvp ].
			self
				assert: (build
						receiveConfirmedEvent: (self
								statusAppliedToEnemy: false
								mode: row second
								at: 1)) isEmpty.
			self assert: (values value: row second) equals: baselines.
			self
				assertActivationFrom: (self
						statusAppliedToEnemy: true
						mode: row second
						at: 2)
				duration: row fourth
				in: build
				for: row first.
			self assert: (values value: otherMode) equals: baselines.
			(values value: row second)
				with: baselines
				do: [ :active :base | self assert: (active - (base * (1 + row third))) abs < 0.000001 ].
			build advanceConfirmedTimeTo: 2 + row fourth.
			self assert: (values value: row second) equals: baselines ]
]

{ #category : 'tests' }
CGTGBackpackDamageTalentsTest >> testReequippingTheSameBackpackEndsItsPreviousBonus [
	| catalog backpack slot build value |
	catalog := ThatGameCatalog buildCatalog.
	backpack := self
			itemNamed: 'Gila Guard Backpack'
			withTalent: 'Wicked'
			in: catalog.
	slot := CGEquipmentSlot accepting: CGGearType.
	build := CGGearSet equipmentSlots: {slot}.
	build
		equip: backpack
		in: slot
		confirmedAt: 0.
	value := [ self
			stat: 'Weapon Damage'
			in: build
			catalog: catalog
			from: nil
			mode: #pve ].
	self
		assertActivationFrom: (self
				statusAppliedToEnemy: true
				mode: #pve
				at: 1)
		duration: 20
		in: build
		for: backpack.
	self assert: value value closeTo: 118.
	build
		replaceEquipmentAssignments: {slot -> backpack} asDictionary
		confirmedAt: 2.
	self assert: value value closeTo: 118.
	build unequipAt: slot confirmedAt: 3.
	build
		equip: backpack
		in: slot
		confirmedAt: 4.
	self assert: value value equals: 100
]

{ #category : 'tests' }
CGTGBackpackDamageTalentsTest >> testTechSupportRequiresAnEquippedGadgetDefeat [
	| catalog standard perfect gadget outsider |
	catalog := ThatGameCatalog buildCatalog.
	standard := self
			itemNamed: 'Gila Guard Backpack'
			withTalent: 'Tech Support'
			in: catalog.
	perfect := self instanceNamed: 'Percussive Maintenance' in: catalog.
	gadget := self instanceNamed: 'Assault Turret' in: catalog.
	outsider := self instanceNamed: 'Assault Turret' in: catalog.
	{{standard.
			#pve.
			0.25.
			25}.
		{standard.
			#pvp.
			0.12.
			8}.
		{perfect.
			#pve.
			0.25.
			27}.
		{perfect.
			#pvp.
			0.16.
			12}}
		do: [ :row | 
			| build baseline value defeat |
			build := CGGearSet
					equippedItems: {row first.
							gadget}
					confirmedAt: 0.
			value := [ self
					stat: 'Gadget Damage'
					in: build
					catalog: catalog
					from: gadget
					mode: row second ].
			baseline := value value.
			defeat := [ :source :time | 
				CGGadgetHitEvent
					confirmedDefeatFrom: source
					target: #enemy
					at: time
					combatMode: row second
					chanceSample: nil ].
			self
				assert: (build receiveConfirmedEvent: (defeat value: outsider value: 1)) isEmpty.
			self
				assert: (build
						receiveConfirmedEvent: (CGGadgetHitEvent
								confirmedFrom: gadget
								target: #enemy
								at: 2
								combatMode: row second)) isEmpty.
			self assert: value value equals: baseline.
			self
				assertActivationFrom: (defeat value: gadget value: 3)
				duration: row fourth
				in: build
				for: row first.
			build advanceConfirmedTimeTo: 3 + row fourth - 0.5.
			self assert: (value value - (baseline * (1 + row third))) abs < 0.000001.
			build advanceConfirmedTimeTo: 3 + row fourth.
			self assert: value value equals: baseline ]
]

{ #category : 'tests' }
CGTGBackpackDamageTalentsTest >> testVigilanceUsesPositiveDamageAndTheLatestSuppression [
	| catalog standard perfect |
	catalog := ThatGameCatalog buildCatalog.
	standard := self
			itemNamed: 'Gila Guard Backpack'
			withTalent: 'Vigilance'
			in: catalog.
	perfect := self instanceNamed: 'The Gift' in: catalog.
	{{standard.
			4}.
		{perfect.
			3}}
		do: [ :row | 
			| build value damage effect active baseline |
			build := CGGearSet equippedItems: {row first} confirmedAt: 0.
			value := [ self
					stat: 'Weapon Damage'
					in: build
					catalog: catalog
					from: nil
					mode: #pve ].
			damage := [ :amount :time | 
				CGWearerDamagedEvent
					confirmedFor: #wearer
					amount: amount
					from: #enemy
					at: time ].
			active := value value.
			self
				assert: (build receiveConfirmedEvent: (damage value: 0 value: 1)) isEmpty.
			self assert: value value equals: active.
			effect := (build receiveConfirmedEvent: (damage value: 5 value: 2)) first.
			self assert: effect kind equals: #talentBonusSuppressed.
			self assert: effect durationSeconds equals: row second.
			baseline := value value.
			self assert: (active - (baseline * 1.25)) abs < 0.000001.
			build receiveConfirmedEvent: (damage value: 1 value: 3).
			build advanceConfirmedTimeTo: 2 + row second.
			self assert: value value equals: baseline.
			build advanceConfirmedTimeTo: 3 + row second.
			self assert: value value equals: active ]
]

{ #category : 'fixtures' }
CGTGBackpackDamageTalentsTest >> weaponHitFrom: aWeapon enemy: isEnemy mode: mode at: time [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #target
		at: time
		facts: {#targetIsEnemy -> isEnemy.
				#combatMode -> mode}
]
