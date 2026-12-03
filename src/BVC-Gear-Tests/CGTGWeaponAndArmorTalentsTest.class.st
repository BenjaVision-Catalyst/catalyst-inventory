"
Checks armor triggers, headshot damage chaining and confirmed auxiliary ammunition grants.
"
Class {
	#name : 'CGTGWeaponAndArmorTalentsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGWeaponAndArmorTalentsTest >> damageStatIn: aCatalog [
	^ aCatalog
		statRuleFor: (aCatalog named: 'Weapon Damage' among: aCatalog attributes)
]

{ #category : 'fixtures' }
CGTGWeaponAndArmorTalentsTest >> defeatIn: aBuild mode: aMode at: aTime byWearer: didDefeat [
	^ aBuild
		receiveConfirmedEvent: (CGEnemyDefeatEvent
				confirmed: #enemy
				at: aTime
				nearby: nil
				facts: {#wearerDefeat -> didDefeat.
						#combatMode -> aMode}
				cause: nil)
]

{ #category : 'fixtures' }
CGTGWeaponAndArmorTalentsTest >> entrenchHitFrom: aWeapon currentArmor: current mode: mode headshot: headshot covered: covered at: time in: aBuild [
	| armor |
	armor := CGArmorSnapshot
			of: #wearer
			current: current
			maximum: 1000.
	^ aBuild
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: aWeapon
				target: #enemy
				at: time
				facts: {#wearerArmor -> armor.
						#headshot -> headshot.
						#inCover -> covered.
						#combatMode -> mode})
]

{ #category : 'fixtures' }
CGTGWeaponAndArmorTalentsTest >> headhunterComponentsFrom: aWeapon mode: aMode at: aTime hit: didHit headshotDamage: aFraction in: aBuild [
	| shot |
	shot := self
			shotFrom: aWeapon
			mode: aMode
			at: aTime
			hit: didHit
			additionalFacts: {#weaponDamage -> 100.
					#headshotDamage -> aFraction}.
	^ (aBuild receiveConfirmedEvent: shot) select: #isHeadhunterDamage
]

{ #category : 'fixtures' }
CGTGWeaponAndArmorTalentsTest >> headshotDefeatFrom: aWeapon damage: damage mode: mode at: time in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGWeaponHitEvent
				confirmedFrom: aWeapon
				target: #enemyA
				at: time
				facts: {#headshot -> true.
						#defeatedTarget -> true.
						#damage -> damage.
						#combatMode -> mode})
]

{ #category : 'fixtures' }
CGTGWeaponAndArmorTalentsTest >> itemNamed: aLabel in: aCatalog [
	^ aCatalog named: aLabel among: aCatalog items
]

{ #category : 'fixtures' }
CGTGWeaponAndArmorTalentsTest >> shotFrom: aWeapon mode: aMode at: aTime hit: didHit additionalFacts: additionalFacts [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: #enemy
		hit: didHit
		inCover: false
		at: aTime
		facts: {#targetIsEnemy -> true.
				#combatMode -> aMode} , additionalFacts
]

{ #category : 'tests' }
CGTGWeaponAndArmorTalentsTest >> testEntrenchUsesTheStrictArmorThresholdAndNamedCooldown [
	| catalog standard named weapon |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Entrench' in: catalog.
	named := (self itemNamed: 'Bober' in: catalog) newInstance.
	weapon := (self itemNamed: 'ACR' in: catalog) newInstance.
	{{standard.
			#pve.
			300.
			2.
			200}.
		{standard.
			#pvp.
			400.
			3.
			200}.
		{named.
			#pve.
			300.
			2.
			300}.
		{named.
			#pvp.
			400.
			5.
			400}}
		do: [ :row | 
			| build hit effects |
			build := CGGearSet
					equippedItems: {row first.
							weapon}.
			hit := [ :current :head :cover :at | 
				self
					entrenchHitFrom: weapon
					currentArmor: current
					mode: row second
					headshot: head
					covered: cover
					at: at
					in: build ].
			self
				assert: (hit
						value: row third
						value: true
						value: true
						value: 0) isEmpty.
			self
				assert: (hit
						value: 10
						value: false
						value: true
						value: 1) isEmpty.
			self
				assert: (hit
						value: 10
						value: true
						value: false
						value: 2) isEmpty.
			effects := hit
					value: row third - 1
					value: true
					value: true
					value: 3.
			self assert: effects first value equals: row fifth.
			self assert: effects first target identicalTo: #wearer.
			self
				assert: (hit
						value: 10
						value: true
						value: true
						value: 3 + row fourth - 0.01) isEmpty.
			self
				assert: (hit
						value: 10
						value: true
						value: true
						value: 3 + row fourth) first value
				equals: row fifth ]
]

{ #category : 'tests' }
CGTGWeaponAndArmorTalentsTest >> testHeadhunterUsesExactExpiryAndStrictCapsThenConsumesOnce [
	| catalog standard named weapon other |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Headhunter' in: catalog.
	named := (self itemNamed: 'Chainkiller' in: catalog) newInstance.
	weapon := (self itemNamed: 'ACR' in: catalog) newInstance.
	other := (self itemNamed: 'MP7' in: catalog) newInstance.
	{{standard.
			#pve.
			125.
			800.
			1250.
			30}.
		{standard.
			#pvp.
			30.
			300.
			450.
			8}.
		{named.
			#pve.
			150.
			800.
			1250.
			30}.
		{named.
			#pvp.
			50.
			300.
			450.
			8}}
		do: [ :row | 
			| build shot effects mode |
			mode := row second.
			build := CGGearSet
					equippedItems: {row first.
							weapon.
							other}.
			self
				headshotDefeatFrom: weapon
				damage: 100
				mode: mode
				at: 0
				in: build.
			self
				assert: (self
						headhunterComponentsFrom: other
						mode: mode
						at: 1
						hit: false
						headshotDamage: 1.5
						in: build) isEmpty.
			effects := self
					headhunterComponentsFrom: other
					mode: mode
					at: 1
					hit: true
					headshotDamage: 1.5
					in: build.
			self assert: effects size equals: 1.
			self assert: effects first value magnitude equals: row third.
			self assert: effects first target identicalTo: other.
			self
				assert: (self
						headhunterComponentsFrom: other
						mode: mode
						at: 1
						hit: true
						headshotDamage: 1.5
						in: build) isEmpty.
			self
				headshotDefeatFrom: weapon
				damage: 10000
				mode: mode
				at: 2
				in: build.
			effects := self
					headhunterComponentsFrom: other
					mode: mode
					at: 3
					hit: true
					headshotDamage: 1.5
					in: build.
			self assert: effects first value magnitude equals: row fourth.
			self
				headshotDefeatFrom: other
				damage: 10000
				mode: mode
				at: 3
				in: build.
			effects := self
					headhunterComponentsFrom: weapon
					mode: mode
					at: 4
					hit: true
					headshotDamage: 1.51
					in: build.
			self assert: effects first value magnitude equals: row fifth.
			self
				headshotDefeatFrom: weapon
				damage: 100
				mode: mode
				at: 5
				in: build.
			shot := self
					shotFrom: other
					mode: mode
					at: 5 + row sixth
					hit: true
					additionalFacts: {#weaponDamage -> 100.
							#headshotDamage -> 2.
							#headhunterBonus -> 999}.
			self
				assert: ((build receiveConfirmedEvent: shot) select: #isHeadhunterDamage) isEmpty ]
]

{ #category : 'tests' }
CGTGWeaponAndArmorTalentsTest >> testIntimidateAccruesMultiplicativeStacksAndResetsOnArmorLoss [
	| catalog standard named weapon stat |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Intimidate' in: catalog.
	named := (self itemNamed: 'Hunter-Killer' in: catalog) newInstance.
	weapon := (self itemNamed: 'ACR' in: catalog) newInstance.
	stat := self damageStatIn: catalog.
	{{standard.
			#pve.
			1.04.
			9}.
		{standard.
			#pvp.
			1.02.
			9}.
		{named.
			#pve.
			1.04.
			10}.
		{named.
			#pvp.
			1.02.
			12}}
		do: [ :row | 
			| build context damage base |
			build := CGGearSet
					equippedItems: {row first.
							weapon}.
			context := (CGWeaponStatContext sourceItem: weapon recipient: #enemy)
					combatMode: row second;
					distanceMetres: 10;
					yourself.
			damage := [ (build
					calculateStat: stat
					base: 100
					context: context) value ].
			base := damage value.
			build
				receiveConfirmedEvent: (CGBonusArmorChangedEvent
						confirmedFor: #wearer
						amount: 50
						at: 0).
			build advanceConfirmedTimeTo: 0.99.
			self assert: damage value equals: base.
			build
				receiveConfirmedEvent: (CGBonusArmorChangedEvent
						confirmedFor: #wearer
						amount: 25
						at: 1).
			self assert: (damage value - (base * (row third raisedTo: 3))) abs < 0.000001.
			build advanceConfirmedTimeTo: 4.
			self
				assert: (damage value - (base * (row third raisedTo: row fourth))) abs < 0.000001.
			context distanceMetres: 10.01.
			self assert: damage value equals: base.
			context distanceMetres: 10.
			build
				receiveConfirmedEvent: (CGBonusArmorChangedEvent
						confirmedFor: #wearer
						amount: 0
						at: 5).
			self assert: damage value equals: base.
			build
				receiveConfirmedEvent: (CGBonusArmorChangedEvent
						confirmedFor: #wearer
						amount: 50
						at: 6).
			build advanceConfirmedTimeTo: 7.
			self assert: (damage value - (base * (row third raisedTo: 3))) abs < 0.000001 ]
]

{ #category : 'tests' }
CGTGWeaponAndArmorTalentsTest >> testReassignedDiscardsAChoiceForAReplacedSidearm [
	| catalog vest old new build auxiliary vestSlot first second |
	catalog := ThatGameCatalog buildCatalog.
	vest := self vestWith: 'Reassigned' in: catalog.
	old := (self itemNamed: 'D50' in: catalog) newInstance.
	new := (self itemNamed: '93R' in: catalog) newInstance.
	auxiliary := CGEquipmentSlot auxiliary.
	vestSlot := CGEquipmentSlot accepting: CGGearType.
	build := CGGearSet
			equipmentSlots: {auxiliary.
					vestSlot}.
	build equip: vest in: vestSlot.
	build equip: old in: auxiliary.
	first := (self
			defeatIn: build
			mode: #pve
			at: 1
			byWearer: true) first.
	build equip: new in: auxiliary.
	second := (self
			defeatIn: build
			mode: #pve
			at: 2
			byWearer: true) first.
	self assert: second target identicalTo: new.
	self
		assert: (build
				receiveConfirmedEvent: (CGSpecialAmmoSelectedEvent
						confirmed: #incendiary
						for: first
						at: 2)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGSpecialAmmoSelectedEvent
						confirmed: #incendiary
						for: second
						at: 2)) first target
		identicalTo: new
]

{ #category : 'tests' }
CGTGWeaponAndArmorTalentsTest >> testReassignedUsesTheEquippedAuxiliaryWeaponAndConfirmedAmmoChoice [
	| catalog vest pistol rifle |
	catalog := ThatGameCatalog buildCatalog.
	vest := self vestWith: 'Reassigned' in: catalog.
	pistol := (self itemNamed: 'D50' in: catalog) newInstance.
	rifle := (self itemNamed: 'ACR' in: catalog) newInstance.
	#(#(pve 15 1) #(pvp 8 2))
		do: [ :row | 
			| build vestSlot auxiliary primary request effects grant |
			primary := CGEquipmentSlot primary.
			auxiliary := CGEquipmentSlot auxiliary.
			vestSlot := CGEquipmentSlot accepting: CGGearType.
			build := CGGearSet
					equipmentSlots: {primary.
							auxiliary.
							vestSlot}.
			build equip: vest in: vestSlot.
			build equip: rifle in: primary.
			self
				assert: (self
						defeatIn: build
						mode: row first
						at: 0
						byWearer: true) isEmpty.
			build equip: pistol in: auxiliary.
			self
				assert: (self
						defeatIn: build
						mode: row first
						at: 0
						byWearer: false) isEmpty.
			request := (self
					defeatIn: build
					mode: row first
					at: 1
					byWearer: true) first.
			self assert: request kind equals: #chooseSpecialAmmo.
			self assert: request target identicalTo: pistol.
			self
				assert: (self
						defeatIn: build
						mode: row first
						at: 2
						byWearer: true) isEmpty.
			self
				assert: (build
						receiveConfirmedEvent: (CGSpecialAmmoSelectedEvent
								confirmed: nil
								for: request
								at: 2)) isEmpty.
			request := (self
					defeatIn: build
					mode: row first
					at: 2
					byWearer: true) first.
			effects := build
					receiveConfirmedEvent: (CGSpecialAmmoSelectedEvent
							confirmed: #incendiary
							for: request
							at: 3).
			grant := effects first.
			self assert: grant kind equals: #grantSpecialAmmo.
			self assert: grant target identicalTo: pistol.
			self assert: grant value identicalTo: #incendiary.
			self assert: grant rounds equals: row third.
			self assert: grant event cause identicalTo: request.
			self assert: (build receiveConfirmedEvent: (grant confirmedAt: 3)) isEmpty.
			self
				assert: (self
						defeatIn: build
						mode: row first
						at: 3 + row second - 0.01
						byWearer: true) isEmpty.
			self
				assert: (self
						defeatIn: build
						mode: row first
						at: 3 + row second
						byWearer: true) size
				equals: 1 ]
]

{ #category : 'tests' }
CGTGWeaponAndArmorTalentsTest >> testShroudAmplifiesAuthoritativeHeadhunterOnlyOnce [
	| catalog vest shroud build first second roster received context stat ordinary empowered |
	catalog := ThatGameCatalog buildCatalog.
	vest := self vestWith: 'Headhunter' in: catalog.
	shroud := (self itemNamed: 'Shroud' in: catalog) newInstance.
	build := CGGearSet
			equippedItems: {vest.
					shroud}.
	roster := CGHostileRoster enemiesAndRoles: {#enemy -> #hunter}.
	context := CGStatContext sourceItem: shroud recipient: #enemy.
	stat := self damageStatIn: catalog.
	first := self
			shotFrom: shroud
			mode: #pve
			at: 0
			hit: true
			additionalFacts: {#hostilesInCombat -> roster.
					#weaponDamage -> 100.
					#headshotDamage -> 1.5}.
	build receiveConfirmedEvent: first.
	ordinary := (build
			calculateStat: stat
			base: 100
			context: context
			forShot: first) value.
	self
		headshotDefeatFrom: shroud
		damage: 200
		mode: #pve
		at: 1
		in: build.
	second := self
			shotFrom: shroud
			mode: #pve
			at: 2
			hit: true
			additionalFacts: {#hostilesInCombat -> roster.
					#weaponDamage -> 100.
					#headshotDamage -> 1.5.
					#headhunterBonus -> 999}.
	received := (build receiveConfirmedEvent: second) select: #isHeadhunterDamage.
	self
		assert: (received collect: [ :effect | effect value magnitude ]) asSet
		equals: #(250 562.5) asSet.
	empowered := (build
			calculateStat: stat
			base: 100
			context: context
			forShot: second) value.
	self assert: (empowered - ordinary - 562.5) abs < 0.000001
]

{ #category : 'tests' }
CGTGWeaponAndArmorTalentsTest >> testVanguardProtectsTheShieldAndGrantsOnlyOtherAlliesBonusArmor [
	| catalog standard named armor |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Vanguard' in: catalog.
	named := (self itemNamed: 'Pointman' in: catalog) newInstance.
	armor := CGArmorSnapshot
			of: #wearer
			current: 300
			maximum: 1000.
	{{standard.
			#pve.
			5.
			450.
			20.
			25}.
		{standard.
			#pvp.
			3.
			300.
			5.
			30}.
		{named.
			#pve.
			5.
			500.
			20.
			25}.
		{named.
			#pvp.
			3.
			400.
			5.
			30}}
		do: [ :row | 
			| shield gadget build deploy end effects late |
			shield := CGGadget new
					type: CGShieldType new;
					cooldownDuration: 1;
					newInstance.
			gadget := CGGadget new
					type: CGGadgetType new;
					cooldownDuration: 1;
					newInstance.
			build := CGGearSet
					equippedItems: {row first.
							shield.
							gadget}
					confirmedAt: -1.
			deploy := [ :time | 
				build
					receiveConfirmedEvent: (CGShieldDeployedEvent
							confirmedFor: shield
							at: time
							nearby: nil
							armor: armor
							allies: #(#wearer #alice #bob)
							combatMode: row second) ].
			end := [ :time | 
				build
					receiveConfirmedEvent: (CGGameplayEvent
							confirmed: #gadgetDeploymentEnded
							source: shield
							target: nil
							at: time) ].
			self
				assert: (build
						receiveConfirmedEvent: (CGGadgetDeployedEvent
								confirmedFor: gadget
								at: 0
								nearby: nil)) isEmpty.
			effects := deploy value: 1.
			self assert: effects size equals: 3.
			self assert: effects first target identicalTo: shield.
			self assert: effects first kind equals: #grantShieldInvulnerability.
			self assert: effects first durationSeconds equals: row third.
			self
				assert: (effects allButFirst collect: #target) asSet
				equals: #(#alice #bob) asSet.
			effects allButFirst
				do: [ :effect | 
					self assert: effect kind equals: #grantBonusArmorPoints.
					self assert: effect value equals: row fourth.
					self assert: effect durationSeconds equals: row fifth ].
			effects
				do: [ :effect | build receiveConfirmedEvent: (effect confirmedAt: 1) ].
			self assert: (deploy value: 2) isEmpty.
			end value: 2.
			late := 1 + row sixth.
			self assert: (deploy value: late - 0.01) isEmpty.
			end value: late - 0.01.
			self assert: (deploy value: late) size equals: 3 ]
]

{ #category : 'fixtures' }
CGTGWeaponAndArmorTalentsTest >> vestWith: aTalentName in: aCatalog [
	| vest talent |
	vest := self itemNamed: 'Gila Guard Vest' in: aCatalog.
	talent := aCatalog named: aTalentName among: aCatalog talents.
	^ vest
		newInstanceUsing: (Random seed: 17)
		requests: {CGTalentSelectionRequest slot: vest talentSlots first talent: talent}
]
