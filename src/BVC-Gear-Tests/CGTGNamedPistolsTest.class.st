"
Verifies named Pistol specialization eligibility, variant values and active weapon bonuses.
"
Class {
	#name : 'CGTGNamedPistolsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGNamedPistolsTest >> buildWith: aWeapon specialization: aName [
	| slot build |
	slot := CGEquipmentSlot auxiliary.
	build := CGGearSet equipmentSlots: {slot} catalogRelease: release.
	build selectSpecialization: (self specializationNamed: aName) confirmedAt: 1.
	build
		replaceEquipmentAssignments: {slot -> aWeapon} asDictionary
		confirmedAt: 1.
	^ build
]

{ #category : 'support' }
CGTGNamedPistolsTest >> generate: aName [
	| definition |
	definition := catalog named: aName among: catalog items.
	^ release
		generateItem: definition
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 31)
		requests: {CGAttributeRollRequest
					slot: definition attributeLayout majorSlots first
					minimum: 0
					maximum: 0}
]

{ #category : 'running' }
CGTGNamedPistolsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGNamedPistolsTest >> specializationNamed: aName [
	^ catalog named: aName among: catalog specializations
]

{ #category : 'support' }
CGTGNamedPistolsTest >> statNamed: aLabel [
	^ catalog statRuleFor: (catalog named: aLabel among: catalog attributes)
]

{ #category : 'tests' }
CGTGNamedPistolsTest >> testKardKeepsItsFixedMinorAndAddsGadgetTierOnlyWhileDrawn [
	| kard rifle main auxiliary build rule context roll |
	kard := self generate: 'TDI "Kard" Custom'.
	rifle := self generate: 'ACR SS'.
	roll := kard minorAttributeRolls first.
	self assert: roll value attribute label equals: 'Gadget Tier'.
	self assert: roll value magnitude equals: 1.
	self assert: roll slot presetValue identicalTo: roll value.
	self assert: kard talents isEmpty.
	main := CGEquipmentSlot primary.
	auxiliary := CGEquipmentSlot auxiliary.
	build := CGGearSet
			equipmentSlots: {main.
					auxiliary}
			catalogRelease: release.
	build
		replaceEquipmentAssignments: {main -> rifle.
				auxiliary -> kard} asDictionary
		confirmedAt: 1.
	rule := self statNamed: 'Gadget Tier'.
	context := CGStatContext sourceItem: nil recipient: #wearer.
	build activeHandheldSlots: {main}.
	self
		assert: (build
				calculateStat: rule
				base: 4
				context: context) value
		equals: 4.
	build activeHandheldSlots: {auxiliary}.
	self
		assert: (build
				calculateStat: rule
				base: 4
				context: context) value
		equals: 5.
	self
		assert: (build
				calculateStat: rule
				base: 6
				context: context) value
		equals: 6.
	build activeHandheldSlots: {main}.
	self
		assert: (build
				calculateStat: rule
				base: 4
				context: context) value
		equals: 4
]

{ #category : 'tests' }
CGTGNamedPistolsTest >> testP320UsesTwelvePercentRepairAndDicerosUsesFourPercentSteps [
	| p320 diceros build bodyRepair headRepair context |
	p320 := self generate: 'P320 XCompact'.
	build := self buildWith: p320 specialization: 'Gunner'.
	bodyRepair := (build
			receiveConfirmedEvent: (CGWeaponHitEvent
					confirmedFrom: p320
					target: #enemy
					at: 2
					facts: {#defeatedTarget -> true.
							#headshot -> false})) first value.
	headRepair := (build
			receiveConfirmedEvent: (CGWeaponHitEvent
					confirmedFrom: p320
					target: #enemy
					at: 3
					facts: {#defeatedTarget -> true.
							#headshot -> true})) first value.
	self assert: bodyRepair fraction closeTo: 0.12.
	self assert: headRepair fraction closeTo: 0.24.
	self assert: headRepair durationSeconds equals: 5.
	diceros := self generate: 'Diceros Special'.
	build := self buildWith: diceros specialization: 'Demolitionist'.
	context := CGWeaponStatContext sourceItem: diceros recipient: #wearer.
	context magazineCapacity: 6 remaining: 3.
	self
		assert: (build
				calculateStat: (self statNamed: 'Weapon Damage')
				base: 100
				context: context) value
		closeTo: 120
]

{ #category : 'tests' }
CGTGNamedPistolsTest >> testQuickstepRequiresBeingDrawnAndNoOtherActiveMovementBonus [
	| quickstep rifle main auxiliary build context rule |
	quickstep := self generate: 'Quickstep'.
	rifle := self generate: 'ACR SS'.
	main := CGEquipmentSlot primary.
	auxiliary := CGEquipmentSlot auxiliary.
	build := CGGearSet
			equipmentSlots: {main.
					auxiliary}
			catalogRelease: release.
	build
		replaceEquipmentAssignments: {main -> rifle.
				auxiliary -> quickstep} asDictionary
		confirmedAt: 1.
	build activeHandheldSlots: {main}.
	context := CGMovementStatContext sourceItem: nil recipient: #wearer.
	context otherMovementBonusActive: false.
	rule := self statNamed: 'Movement Speed'.
	self
		assert: (build
				calculateStat: rule
				base: 5
				context: context) value
		equals: 5.
	build activeHandheldSlots: {auxiliary}.
	self
		assert: (build
				calculateStat: rule
				base: 5
				context: context) value
		closeTo: 6.
	context otherMovementBonusActive: true.
	self
		assert: (build
				calculateStat: rule
				base: 5
				context: context) value
		equals: 5.
	context otherMovementBonusActive: nil.
	self
		assert: (build
				calculateStat: rule
				base: 5
				context: context) value
		equals: 5
]

{ #category : 'tests' }
CGTGNamedPistolsTest >> testSurvivalistD50UsesItsNamedSadistValues [
	| pistol build context rule effect |
	pistol := self generate: 'Survivalist D50'.
	build := self buildWith: pistol specialization: 'Survivalist'.
	context := CGWeaponStatContext sourceItem: pistol recipient: #wearer.
	context targetStatuses: #(#bleed).
	rule := self statNamed: 'Weapon Damage'.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context) value
		closeTo: 125.
	1
		to: 3
		do: [ :time | 
			self
				assert: (build
						receiveConfirmedEvent: (CGWeaponHitEvent
								confirmedFrom: pistol
								target: #enemy
								at: time
								facts: {#defeatedTarget -> true})) isEmpty ].
	effect := (build
			receiveConfirmedEvent: (CGWeaponHitEvent
					confirmedFrom: pistol
					target: #enemy
					at: 4
					facts: #())) first.
	self assert: effect kind equals: #applyStatus.
	self assert: effect value equals: #bleed
]

{ #category : 'tests' }
CGTGNamedPistolsTest >> testTheFiveSpecializationPistolsStayConfiguredWhenUnavailable [
	#(#('Sharpshooter''s 93R' 'Sharpshooter') #('Survivalist D50' 'Survivalist') #('Maxim 9' 'Technician') #('P320 XCompact' 'Gunner') #('Diceros Special' 'Demolitionist'))
		do: [ :profile | 
			| pistol build slot |
			pistol := self generate: profile first.
			build := self buildWith: pistol specialization: profile second.
			slot := build equipmentSlots first.
			self
				assert: pistol item requiredSpecialization
				identicalTo: (self specializationNamed: profile second).
			self assert: (build equippedItemAt: slot) identicalTo: pistol.
			build selectSpecialization: nil confirmedAt: 2.
			self assert: (build configuredItemAt: slot) identicalTo: pistol.
			self assert: (build equippedItemAt: slot) isNil.
			build
				selectSpecialization: (self specializationNamed: profile second)
				confirmedAt: 3.
			self assert: (build equippedItemAt: slot) identicalTo: pistol ]
]
