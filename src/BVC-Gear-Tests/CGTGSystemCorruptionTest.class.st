Class {
	#name : 'CGTGSystemCorruptionTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGSystemCorruptionTest >> activationAt: aTime armor: current mode: aMode [
	^ CGArmorKitAbilityEvent
		confirmedWith: (CGArmorSnapshot
				of: #wearer
				current: current
				maximum: 1000)
		combatMode: aMode
		at: aTime
]

{ #category : 'support' }
CGTGSystemCorruptionTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'System Corruption ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 83)
				requests: #() ]
]

{ #category : 'support' }
CGTGSystemCorruptionTest >> stat: label base: value bonusArmorFraction: armor mode: mode in: build catalog: catalog [
	| attribute context |
	attribute := catalog named: label among: catalog attributes.
	context := CGStatContext sourceItem: nil recipient: #wearer.
	context
		combatMode: mode;
		wearerBonusArmorFraction: armor.
	^ (build
		calculateStat: (catalog statRuleFor: attribute)
		base: value
		context: context) value
]

{ #category : 'tests' }
CGTGSystemCorruptionTest >> testConfirmedBonusArmorAmplifiesAllFourDamageChannelsWithModeCaps [
	| catalog kit build base |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Backpack' 'Gloves' 'Kneepads') in: catalog.
	build := CGGearSet equippedItems: kit confirmedAt: 0.
	#('Weapon Damage' 'Gadget Damage' 'Melee Damage' 'Grenade Damage')
		do: [ :label | 
			base := self
					stat: label
					base: 100
					bonusArmorFraction: 0
					mode: #pve
					in: build
					catalog: catalog.
			self
				assert: ((self
						stat: label
						base: 100
						bonusArmorFraction: 0.299
						mode: #pve
						in: build
						catalog: catalog) closeTo: base * 1.10).
			self
				assert: ((self
						stat: label
						base: 100
						bonusArmorFraction: 0.30
						mode: #pve
						in: build
						catalog: catalog) closeTo: base * 1.12).
			self
				assert: ((self
						stat: label
						base: 100
						bonusArmorFraction: 1
						mode: #pve
						in: build
						catalog: catalog) closeTo: base * 1.20).
			base := self
					stat: label
					base: 100
					bonusArmorFraction: 0
					mode: #pvp
					in: build
					catalog: catalog.
			self
				assert: ((self
						stat: label
						base: 100
						bonusArmorFraction: 0.50
						mode: #pvp
						in: build
						catalog: catalog) closeTo: base * 1.24).
			self
				assert: ((self
						stat: label
						base: 100
						bonusArmorFraction: 1
						mode: #pvp
						in: build
						catalog: catalog) closeTo: base * 1.26) ]
]

{ #category : 'tests' }
CGTGSystemCorruptionTest >> testHackstepReplacesArmorKitsAndKeepsItsCooldownThroughEquipmentChanges [
	| catalog kit build normal action effects call |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Backpack' 'Gloves' 'Kneepads') in: catalog.
	build := CGGearSet equippedItems: kit confirmedAt: 0.
	self assert: build armorKitReplacement talent label equals: 'Hackstep Protocol'.
	self assert: (build armorKitReplacement remainingAt: 0) equals: 0.
	normal := CGArmorKitUseEvent
			confirmedFor: #wearer
			kit: #kit
			chanceSample: 0.5
			combatMode: #pve
			at: 1.
	self should: [ build receiveConfirmedEvent: normal ] raise: Error.
	action := self
			activationAt: 1
			armor: 700
			mode: #pve.
	effects := build receiveConfirmedEvent: action.
	self
		assert: (effects collect: #kind) asArray
		equals: #(repairArmor grantBonusArmor hideNameplate).
	self assert: effects first value equals: 200.
	self assert: effects second armorFraction equals: 1.
	self assert: effects second durationSeconds equals: 5.
	self assert: effects third durationSeconds equals: 5.
	self assert: effects second event identicalTo: action.
	self assert: (build armorKitReplacement remainingAt: 1) equals: 15.
	self
		should: [ build
				receiveConfirmedEvent: (self
						activationAt: 14
						armor: 700
						mode: #pve) ]
		raise: Error.
	build equippedItems: (kit copyFrom: 1 to: 3) confirmedAt: 2.
	self assert: build armorKitReplacement isNil.
	call := CGArmorKitUseEvent
			confirmedFor: #wearer
			kit: #kit
			chanceSample: 0.5
			combatMode: #pve
			at: 2.
	self assert: (build receiveConfirmedEvent: call) isEmpty.
	build equippedItems: kit confirmedAt: 3.
	self assert: (build armorKitReplacement remainingAt: 3) equals: 13.
	effects := build
			receiveConfirmedEvent: (self
					activationAt: 16
					armor: 700
					mode: #pve).
	self assert: effects size equals: 3
]

{ #category : 'tests' }
CGTGSystemCorruptionTest >> testPvpRepairBonusArmorAndCooldownUseTheLatestProfile [
	| catalog kit build effects |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Backpack' 'Gloves') in: catalog.
	build := CGGearSet equippedItems: kit confirmedAt: 0.
	effects := build
			receiveConfirmedEvent: (self
					activationAt: 1
					armor: 900
					mode: #pvp).
	self assert: effects first value equals: 100.
	self assert: effects second armorFraction equals: 0.50.
	self assert: effects second durationSeconds equals: 5.
	self assert: (build armorKitReplacement remainingAt: 1) equals: 14.
	self
		assert: ((self
				stat: 'Armour on Kill'
				base: 0
				bonusArmorFraction: 0
				mode: #pvp
				in: build
				catalog: catalog) closeTo: 0.12).
	self
		assert: ((self
				stat: 'Disrupt Resistance'
				base: 0
				bonusArmorFraction: 0
				mode: #pvp
				in: build
				catalog: catalog) closeTo: 0.50)
]
