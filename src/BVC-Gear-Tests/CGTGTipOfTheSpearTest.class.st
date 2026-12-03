Class {
	#name : 'CGTGTipOfTheSpearTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGTipOfTheSpearTest >> instance: aDefinition tier: aTier [
	^ aDefinition
		newInstanceAtLevel: 100
		tier: aTier
		using: (Random seed: 131)
		requests: #()
]

{ #category : 'fixtures' }
CGTGTipOfTheSpearTest >> killWith: aWeapon at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: {#defeatedTarget -> true.
				#attacker -> #wearer}
]

{ #category : 'fixtures' }
CGTGTipOfTheSpearTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			self
				instance: (catalog named: 'Tip of the Spear ' , suffix among: catalog items)
				tier: CGItemTier gearSet ]
]

{ #category : 'fixtures' }
CGTGTipOfTheSpearTest >> result: label base: value for: weapon mode: mode in: build catalog: catalog [
	| attribute context |
	attribute := catalog named: label among: catalog attributes.
	context := CGWeaponStatContext sourceItem: weapon recipient: #wearer.
	context combatMode: mode.
	^ (build
		calculateStat: (catalog statRuleFor: attribute)
		base: value
		context: context) value
]

{ #category : 'tests' }
CGTGTipOfTheSpearTest >> testEachSpecializationOwnsItsCanonicalSignatureWeaponAndSlot [
	| catalog primary signatureSlot build |
	catalog := ThatGameCatalog buildCatalog.
	self assert: catalog specializations size equals: 6.
	primary := CGEquipmentSlot primary.
	signatureSlot := CGEquipmentSlot signature.
	build := CGGearSet
			equipmentSlots: {primary.
					signatureSlot}.
	catalog specializations
		do: [ :specialization | 
			| definition carried |
			definition := specialization signatureWeapon.
			self assert: (catalog includesItem: definition).
			self assert: definition type isSignatureWeaponType.
			self assert: definition requiredSpecialization identicalTo: specialization.
			self assertEmpty: definition sockets.
			self assertEmpty: definition talentSlots.
			carried := self instance: definition tier: CGItemTier highEnd.
			self deny: (primary acceptsItem: carried).
			self assert: (signatureSlot acceptsItem: carried).
			build selectSpecialization: specialization confirmedAt: 0.
			build
				equip: carried
				in: signatureSlot
				confirmedAt: 0.
			self assert: build signatureWeapon identicalTo: carried.
			build activeHandheldSlots: {signatureSlot}.
			self assert: build activeHandheldItems first identicalTo: carried.
			build selectSpecialization: nil confirmedAt: 0.
			self assert: build signatureWeapon isNil.
			self assert: (build equippedItemAt: signatureSlot) isNil.
			self assert: (build configuredItemAt: signatureSlot) identicalTo: carried ]
]

{ #category : 'tests' }
CGTGTipOfTheSpearTest >> testPvpUsesConfirmedGrenadeDamageAndGrantsGrenadesInsteadOfSignatureAmmo [
	| catalog specialization signature regular build damage grants confirmation |
	catalog := ThatGameCatalog buildCatalog.
	specialization := catalog named: 'Gunner' among: catalog specializations.
	signature := self
			instance: specialization signatureWeapon
			tier: CGItemTier highEnd.
	regular := self
			instance: (catalog named: 'Police M4' among: catalog items)
			tier: CGItemTier highEnd.
	build := CGGearSet
			equippedItems: {signature.
					regular} , (self pieces: #('Mask' 'Vest' 'Gloves' 'Backpack') in: catalog).
	build selectSpecialization: specialization confirmedAt: 0.
	build
		receiveConfirmedEvent: (CGCombatCoverEvent
				confirmedFor: #wearer
				state: #exposed
				allies: #()
				inCombat: true
				premadeParty: false
				combatMode: #pvp
				at: 0).
	damage := self
			result: 'Weapon Damage'
			base: 100
			for: regular
			mode: #pvp
			in: build
			catalog: catalog.
	build receiveConfirmedEvent: (self killWith: signature at: 1).
	build
		receiveConfirmedEvent: (CGSignatureAmmoDepletedEvent confirmedFor: signature at: 2).
	self
		assert: (self
				result: 'Weapon Damage'
				base: 100
				for: regular
				mode: #pvp
				in: build
				catalog: catalog)
		closeTo: damage.
	build
		receiveConfirmedEvent: (CGGrenadeDamageEvent
				confirmed: 10
				to: #enemy
				from: regular
				at: 3).
	self
		assert: (self
				result: 'Weapon Damage'
				base: 100
				for: regular
				mode: #pvp
				in: build
				catalog: catalog)
		closeTo: damage * 1.15.
	build receiveConfirmedTimeTickAt: 13.
	self
		assert: (self
				result: 'Weapon Damage'
				base: 100
				for: regular
				mode: #pvp
				in: build
				catalog: catalog)
		closeTo: damage.
	grants := build receiveConfirmedTimeTickAt: 60.
	self assert: (grants collect: #kind) asArray equals: #(#grantGrenades).
	self assert: grants first target identicalTo: #wearer.
	self assert: grants first value equals: 1.
	confirmation := CGGrenadeStockEvent
			confirmedCount: 2
			for: #wearer
			at: 60
			cause: grants first.
	self assertEmpty: (build receiveConfirmedEvent: confirmation).
	self assert: confirmation cause identicalTo: grants first
]

{ #category : 'tests' }
CGTGTipOfTheSpearTest >> testSignatureKillsRewardReloadDamageAndConfirmedAmmoWithBothUpgrades [
	| catalog specialization signature regular build damage regularDamage reload grants depletion |
	catalog := ThatGameCatalog buildCatalog.
	specialization := catalog named: 'Gunner' among: catalog specializations.
	signature := self
			instance: specialization signatureWeapon
			tier: CGItemTier highEnd.
	regular := self
			instance: (catalog named: 'Police M4' among: catalog items)
			tier: CGItemTier highEnd.
	build := CGGearSet
			equippedItems: {signature.
					regular} , (self pieces: #('Mask' 'Vest' 'Gloves' 'Backpack') in: catalog).
	build selectSpecialization: specialization confirmedAt: 0.
	build receiveConfirmedTimeTickAt: 0.
	damage := self
			result: 'Weapon Damage'
			base: 100
			for: signature
			mode: #pve
			in: build
			catalog: catalog.
	regularDamage := self
			result: 'Weapon Damage'
			base: 100
			for: regular
			mode: #pve
			in: build
			catalog: catalog.
	reload := self
			result: 'Reload Speed'
			base: 0
			for: signature
			mode: #pve
			in: build
			catalog: catalog.
	self
		assertEmpty: (build receiveConfirmedEvent: (self killWith: signature at: 1)).
	self
		assert: (self
				result: 'Weapon Damage'
				base: 100
				for: signature
				mode: #pve
				in: build
				catalog: catalog)
		closeTo: damage * 1.30.
	self
		assert: (self
				result: 'Reload Speed'
				base: 0
				for: signature
				mode: #pve
				in: build
				catalog: catalog)
		closeTo: reload + 0.25.
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: signature
				roundsBeforeReload: 1
				at: 2).
	self
		assert: (self
				result: 'Reload Speed'
				base: 0
				for: signature
				mode: #pve
				in: build
				catalog: catalog)
		closeTo: reload.
	build receiveConfirmedEvent: (self killWith: signature at: 3).
	grants := build receiveConfirmedEvent: (self killWith: signature at: 4).
	self assert: (grants collect: #kind) asArray equals: #(#grantSignatureAmmo).
	self assert: grants first target identicalTo: signature.
	self assert: grants first value equals: 2.
	self assert: grants first confirmationKind equals: #signatureAmmoGranted.
	depletion := CGSignatureAmmoDepletedEvent confirmedFor: signature at: 5.
	build receiveConfirmedEvent: depletion.
	self
		assert: (self
				result: 'Weapon Damage'
				base: 100
				for: regular
				mode: #pve
				in: build
				catalog: catalog)
		closeTo: regularDamage * 1.50.
	build receiveConfirmedTimeTickAt: 14.
	self
		assert: (self
				result: 'Weapon Damage'
				base: 100
				for: signature
				mode: #pve
				in: build
				catalog: catalog)
		closeTo: damage * 1.50.
	build receiveConfirmedTimeTickAt: 20.
	self
		assert: (self
				result: 'Weapon Damage'
				base: 100
				for: regular
				mode: #pve
				in: build
				catalog: catalog)
		closeTo: regularDamage.
	self assertEmpty: (build receiveConfirmedTimeTickAt: 59).
	grants := build receiveConfirmedTimeTickAt: 60.
	self assert: (grants collect: #value) asArray equals: #(2).
	self assert: grants first event time equals: 60.
	self assert: build signatureAmmoPoints equals: 0.
	self assertEmpty: (build receiveConfirmedTimeTickAt: 60)
]

{ #category : 'tests' }
CGTGTipOfTheSpearTest >> testSignatureSetDamageIsScopedToTheSignatureWeaponInPve [
	| catalog specialization signature regular pieces build |
	catalog := ThatGameCatalog buildCatalog.
	specialization := catalog named: 'Gunner' among: catalog specializations.
	signature := self
			instance: specialization signatureWeapon
			tier: CGItemTier highEnd.
	regular := self
			instance: (catalog named: 'Police M4' among: catalog items)
			tier: CGItemTier highEnd.
	pieces := self pieces: #('Mask' 'Vest' 'Backpack') in: catalog.
	build := CGGearSet
			equippedItems: {signature.
					regular} , pieces.
	build selectSpecialization: specialization confirmedAt: 0.
	self
		assert: (self
				result: 'Weapon Damage'
				base: 100
				for: signature
				mode: #pve
				in: build
				catalog: catalog)
		closeTo: (self
				result: 'Weapon Damage'
				base: 100
				for: signature
				mode: #pvp
				in: build
				catalog: catalog) + 20.
	self
		assert: (self
				result: 'Weapon Damage'
				base: 100
				for: regular
				mode: #pve
				in: build
				catalog: catalog)
		closeTo: (self
				result: 'Weapon Damage'
				base: 100
				for: regular
				mode: #pvp
				in: build
				catalog: catalog)
]
