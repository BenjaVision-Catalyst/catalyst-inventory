Class {
	#name : 'CGTGGadgetOverchargeTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'fixtures' }
CGTGGadgetOverchargeTest >> buildWith: aGadget [
	| build |
	build := CGGearSet equippedItems: #().
	build selectSpecialization: aGadget item requiredSpecialization confirmedAt: 0.
	build equippedItems: {aGadget} confirmedAt: 0.
	^ build
]

{ #category : 'fixtures' }
CGTGGadgetOverchargeTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 163)
		requests: #()
]

{ #category : 'tests' }
CGTGGadgetOverchargeTest >> testImmunizingSerumIssuesAndRecordsTheCausalStatusOnlyOnOverchargedAllyContact [
	| catalog gadget build at contact status confirmation |
	catalog := ThatGameCatalog buildCatalog.
	gadget := self instanceNamed: 'Healing Trap' in: catalog.
	build := self buildWith: gadget.
	at := gadget item cooldownDuration.
	self
		assertEmpty: (build
				receiveConfirmedEvent: (CGGadgetAllyContactEvent
						confirmedFrom: gadget
						to: #ally
						tier: #overcharge
						at: 1)).
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: gadget
				at: at
				nearby: nil).
	self
		assertEmpty: (build
				receiveConfirmedEvent: (CGGadgetAllyContactEvent
						confirmedFrom: gadget
						to: #ally
						tier: 6
						at: at + 1)).
	contact := CGGadgetAllyContactEvent
			confirmedFrom: gadget
			to: #ally
			tier: #overcharge
			at: at + 2.
	status := (build receiveConfirmedEvent: contact) first.
	self assert: status event identicalTo: contact.
	self assert: status kind equals: #applyStatus.
	self assert: status value equals: #statusEffectImmunity.
	self assert: status durationSeconds equals: 10.
	confirmation := CGStatusAppliedEvent
			confirmed: #statusEffectImmunity
			from: gadget
			target: #ally
			at: at + 2
			cause: status.
	self assertEmpty: (build receiveConfirmedEvent: confirmation).
	self assert: confirmation cause identicalTo: status.
	self assert: build gameplayOutcomes last event identicalTo: confirmation
]

{ #category : 'tests' }
CGTGGadgetOverchargeTest >> testOnlyTheNineDocumentedVariantsHaveOverchargeRules [
	| catalog gadgets |
	catalog := ThatGameCatalog buildCatalog.
	gadgets := (catalog items select: #isGadget)
			select: [ :gadget | (gadget overchargeRuleAtTier: #overcharge) notNil ].
	self
		assert: (gadgets collect: [ :gadget | gadget label asString ]) asSet
		equals: #('Healing Trap' 'Scanner Pulse' 'Remote Pulse' 'Banshee Pulse' 'Tactician Drone' 'Bulwark Shield' 'Crusader Shield' 'Deflector Shield' 'Striker Shield')
				asSet.
	self
		assert: (gadgets allSatisfy: [ :gadget | (gadget overchargeRuleAtTier: 6) isNil ])
]

{ #category : 'tests' }
CGTGGadgetOverchargeTest >> testShieldWallRequiresAConfirmedDeployedOverchargedShield [
	| catalog |
	catalog := ThatGameCatalog buildCatalog.
	#('Bulwark Shield' 'Crusader Shield' 'Deflector Shield' 'Striker Shield')
		do: [ :label | 
			| gadget build at |
			gadget := self instanceNamed: label in: catalog.
			build := self buildWith: gadget.
			at := gadget item cooldownDuration.
			self
				assert: (build gadgetDamageTakenMultiplierFor: gadget atTier: #overcharge)
				equals: 1.
			build
				receiveConfirmedEvent: (CGGadgetDeployedEvent
						confirmedFor: gadget
						at: at
						nearby: nil).
			self
				assert: (build gadgetDamageTakenMultiplierFor: gadget atTier: 6)
				equals: 1.
			self
				assert: (build gadgetDamageTakenMultiplierFor: gadget atTier: #overcharge)
				equals: 0.
			build
				receiveConfirmedEvent: (CGGadgetBrokenEvent confirmedFor: gadget at: at + 1).
			self
				assert: (build gadgetDamageTakenMultiplierFor: gadget atTier: #overcharge)
				equals: 1 ]
]

{ #category : 'tests' }
CGTGGadgetOverchargeTest >> testWeaknessExploitAmplifiesEligibleHitsOnlyAgainstPulsedTargets [
	| catalog |
	catalog := ThatGameCatalog buildCatalog.
	#('Scanner Pulse' 'Remote Pulse' 'Banshee Pulse' 'Tactician Drone')
		do: [ :label | 
			| gadget build |
			gadget := self instanceNamed: label in: catalog.
			build := self buildWith: gadget.
			self
				assert: (build
						pulseDamageMultiplierFor: gadget
						atTier: #overcharge
						targetPulsed: true
						ownerOrAlly: true)
				closeTo: 1.15.
			self
				assert: (build
						pulseDamageMultiplierFor: gadget
						atTier: 6
						targetPulsed: true
						ownerOrAlly: true)
				equals: 1.
			self
				assert: (build
						pulseDamageMultiplierFor: gadget
						atTier: #overcharge
						targetPulsed: false
						ownerOrAlly: true)
				equals: 1.
			self
				assert: (build
						pulseDamageMultiplierFor: gadget
						atTier: #overcharge
						targetPulsed: true
						ownerOrAlly: false)
				equals: 1 ]
]
