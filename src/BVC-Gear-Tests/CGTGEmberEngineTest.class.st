Class {
	#name : 'CGTGEmberEngineTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGEmberEngineTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'Ember Engine ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 23)
				requests: #() ]
]

{ #category : 'fixtures' }
CGTGEmberEngineTest >> status: aStatus mode: aMode sample: sample at: aTime [
	^ (CGStatusAppliedEvent
		confirmed: aStatus
		from: #wearer
		target: #enemy
		enemy: true
		combatMode: aMode
		at: aTime
		cause: nil)
		withProcObservation: (CGStatusProcObservation
				creditedTo: #wearer
				sample: sample
				secondaryStatusDuration: 4)
]

{ #category : 'tests' }
CGTGEmberEngineTest >> testBurnFromAnotherActorRequiresTheWearerCredit [
	| catalog pieces build burn |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest') in: catalog.
	build := CGGearSet equippedItems: pieces.
	burn := (CGStatusAppliedEvent
			confirmed: #burn
			from: #ally
			target: #enemy
			enemy: true
			combatMode: #pve
			at: 1
			cause: nil) withConfirmedDuration: 8.
	self assert: (build receiveConfirmedEvent: burn) isEmpty.
	self
		should: [ CGStatusProcObservation
				creditedTo: #wearer
				sample: 1
				secondaryStatusDuration: 4 ]
		raise: Error
]

{ #category : 'tests' }
CGTGEmberEngineTest >> testEmberUsesFixedUtilityAndClassifiedThresholds [
	| catalog set pieces build active |
	catalog := ThatGameCatalog buildCatalog.
	set := catalog named: 'Ember Engine' among: catalog classifiedSets.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	pieces
		do: [ :piece | 
			self assert: piece setMembership identicalTo: set.
			self assert: piece tier identicalTo: CGItemTier gearSet.
			self assert: piece item attributeLayout majorSlots isEmpty.
			self assert: piece item attributeLayout minorSlots size equals: 1.
			self assert: piece fixedAttributes first attribute label equals: 'Utility'.
			self assert: piece fixedAttributes first magnitude equals: 1 ].
	build := CGGearSet equippedItems: (pieces first: 3).
	active := (build activationFor: set) activeBonuses.
	self assert: (active collect: #requiredPieces) asArray equals: #(2 3).
	self
		assert: ((active flatCollect: #statContributions)
				collect: [ :stat | 
					{stat attribute label.
						stat magnitude} ]) asArray
		equals: #(#('Gadget Efficiency' 0.08) #('Gadget Damage' 0.08) #('Gadget Repair' 0.08) #('Gadget Duration' 0.08) #('Gadget Health' 0.08) #('Gadget Haste' 0.08) #('Status Effects' 0.08) #('Status Effects' 0.30))
]

{ #category : 'tests' }
CGTGEmberEngineTest >> testPvpPulseDoesNotProcAndSecondaryStatusUsesThePvpChance [
	| catalog pieces build effects |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	build := CGGearSet equippedItems: (pieces first: 4) confirmedAt: 0.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 0).
	self
		assert: (build
				receiveConfirmedEvent: (self
						status: #pulse
						mode: #pvp
						sample: 0
						at: 1)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						status: #confuse
						mode: #pvp
						sample: 0.10
						at: 2)) isEmpty.
	effects := build
			receiveConfirmedEvent: (self
					status: #confuse
					mode: #pvp
					sample: 0.099
					at: 3).
	self assert: effects first value equals: #burn.
	build equippedItems: (pieces first: 3) , {pieces last} confirmedAt: 4.
	self
		assert: (build
				receiveConfirmedEvent: (self
						status: #emp
						mode: #pvp
						sample: 0.06
						at: 5)) isEmpty.
	effects := build
			receiveConfirmedEvent: (self
					status: #emp
					mode: #pvp
					sample: 0.059
					at: 6).
	self assert: effects first value equals: #burn
]

{ #category : 'tests' }
CGTGEmberEngineTest >> testSpontaneousCombustionUsesTheConfirmedSampleAndDoesNotReprocItsOwnBurn [
	| catalog pieces build original effects applied secondary |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self
			pieces: #('Mask' 'Gloves' 'Kneepads' 'Vest' 'Backpack')
			in: catalog.
	build := CGGearSet
			equippedItems: (pieces first: 3) , {pieces last}
			confirmedAt: 0.
	self
		assert: (build
				receiveConfirmedEvent: (self
						status: #bleed
						mode: #pve
						sample: 0.40
						at: 1)) isEmpty.
	original := self
			status: #bleed
			mode: #pve
			sample: 0.399
			at: 2.
	effects := build receiveConfirmedEvent: original.
	self assert: effects size equals: 1.
	secondary := effects first.
	self assert: secondary kind equals: #applyStatus.
	self assert: secondary value equals: #burn.
	self assert: secondary durationSeconds equals: 4.
	self assert: secondary event identicalTo: original.
	applied := ((CGStatusAppliedEvent
			confirmed: #burn
			from: #wearer
			target: #enemy
			enemy: true
			combatMode: #pve
			at: 2
			cause: secondary) withConfirmedDuration: 4)
			withProcObservation: (CGStatusProcObservation
					creditedTo: #wearer
					sample: 0
					secondaryStatusDuration: 4).
	self assert: (build receiveConfirmedEvent: applied) isEmpty.
	build equippedItems: (pieces first: 4) confirmedAt: 3.
	self
		assert: (build
				receiveConfirmedEvent: (self
						status: #bleed
						mode: #pve
						sample: 0.60
						at: 4)) isEmpty.
	effects := build
			receiveConfirmedEvent: (self
					status: #bleed
					mode: #pve
					sample: 0.599
					at: 5).
	self assert: effects first value equals: #burn
]

{ #category : 'tests' }
CGTGEmberEngineTest >> testWhiteHotExtendsTheTimedDebuffForTheTargetAndMode [
	| catalog pieces build burn effects debuff rule context |
	catalog := ThatGameCatalog buildCatalog.
	pieces := self pieces: #('Mask' 'Gloves' 'Kneepads' 'Backpack') in: catalog.
	build := CGGearSet equippedItems: pieces confirmedAt: 0.
	context := CGStatContext sourceItem: nil recipient: #enemy.
	rule := catalog
			statRuleFor: (catalog named: 'Burn Damage' among: catalog attributes).
	burn := (self
			status: #burn
			mode: #pve
			sample: nil
			at: 1) withConfirmedDuration: 4.
	effects := build receiveConfirmedEvent: burn.
	self assert: effects size equals: 1.
	debuff := effects first.
	self assert: debuff kind equals: #grantTimedStatBonus.
	self assert: debuff expiresAt equals: 7.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context
				applyingTimedEffects: {debuff}) value
		equals: 125.
	build receiveConfirmedTimeTickAt: 7.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context
				applyingTimedEffects: {debuff}) value
		equals: 100.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 8).
	burn := (self
			status: #burn
			mode: #pvp
			sample: nil
			at: 9) withConfirmedDuration: 10.
	debuff := (build receiveConfirmedEvent: burn) first.
	self assert: (debuff expiresAt closeTo: 20).
	self
		assert: ((build
				calculateStat: rule
				base: 100
				context: context
				applyingTimedEffects: {debuff}) value closeTo: 110)
]
