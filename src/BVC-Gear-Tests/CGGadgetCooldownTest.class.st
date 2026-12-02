"
Exercises cooldowns through equipment changes and confirmed server time.
"
Class {
	#name : 'CGGadgetCooldownTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'helpers' }
CGGadgetCooldownTest >> confirm: aKind from: anItem at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: aKind
				source: anItem
				target: nil
				at: aTime)
]

{ #category : 'helpers' }
CGGadgetCooldownTest >> gadgetWithCooldown: aDuration [
	^ CGGadget new
		type: CGGadgetType new;
		cooldownDuration: aDuration;
		newInstance
]

{ #category : 'tests' }
CGGadgetCooldownTest >> testConfirmedLifecycleStartsTheNextCooldownAndReplayDoesNotRestartIt [
	| gadget other build restart |
	gadget := self gadgetWithCooldown: 5.
	other := gadget item newInstance.
	build := CGGearSet
			equippedItems: {gadget.
					other}
			confirmedAt: 20.
	self
		confirm: #gadgetDeployed
		from: gadget
		at: 25
		in: build.
	self assert: (build isGadgetReady: gadget).
	restart := CGGameplayEvent
			confirmed: #gadgetCooldownStarted
			source: gadget
			target: nil
			at: 31.
	build receiveConfirmedEvent: restart.
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 5.
	self assert: (build isGadgetReady: other).
	build advanceConfirmedTimeTo: 33.
	self assertEmpty: (build receiveConfirmedEvent: restart).
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 3.
	self
		should: [ self
				confirm: #gadgetCooldownStarted
				from: gadget
				at: 34
				in: build ]
		raise: Error.
	self assert: build confirmedServerTime equals: 33.
	self assert: build gameplayOutcomes size equals: 2.
	self assert: build gameplayOutcomes last event identicalTo: restart.
	build advanceConfirmedTimeTo: 40.
	self assert: (build isGadgetReady: gadget)
]

{ #category : 'tests' }
CGGadgetCooldownTest >> testFailureWhileEvaluatingAnEventDoesNotAdvanceCooldowns [
	| gadget item gear build failingRule |
	gadget := self gadgetWithCooldown: 5.
	failingRule := CGGameplayRuleFixture new
			action: [ :event :gearSet :origin | Error signal: 'Controlled rule failure' ];
			yourself.
	item := CGGear new
			type: CGGearType new;
			gameplayRules: {failingRule};
			yourself.
	gear := item newInstance.
	build := CGGearSet
			equippedItems: {gadget.
					gear}
			confirmedAt: 20.
	self
		should: [ self
				confirm: #gadgetCooldownStarted
				from: gadget
				at: 25
				in: build ]
		raise: Error.
	self assert: build confirmedServerTime equals: 20.
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 5.
	self assertEmpty: build gameplayOutcomes.
	build equippedItems: {gadget}.
	build advanceConfirmedTimeTo: 25.
	self assert: (build isGadgetReady: gadget)
]

{ #category : 'tests' }
CGGadgetCooldownTest >> testInvalidConfirmationsAndEquipmentLeaveTimeAndTimersIntact [
	| slot gadget other unconfigured build |
	slot := CGEquipmentSlot accepting: CGGadgetType.
	gadget := self gadgetWithCooldown: 8.
	other := gadget item newInstance.
	unconfigured := CGGadget new
			type: CGGadgetType new;
			newInstance.
	build := CGGearSet equipmentSlots: {slot}.
	build
		equip: gadget
		in: slot
		confirmedAt: 20.
	self should: [ build advanceConfirmedTimeTo: 19 ] raise: Error.
	self
		should: [ self
				confirm: #takeCover
				from: nil
				at: 19
				in: build ]
		raise: Error.
	self
		should: [ self
				confirm: #gadgetCooldownStarted
				from: other
				at: 29
				in: build ]
		raise: Error.
	self
		should: [ build
				equip: other
				in: slot
				confirmedAt: 19 ]
		raise: Error.
	self should: [ build unequipAt: slot confirmedAt: 19 ] raise: Error.
	self
		should: [ build
				equip: unconfigured
				in: slot
				confirmedAt: 29 ]
		raise: Error.
	self should: [ CGGadget new cooldownDuration: 0 ] raise: Error.
	self assert: build confirmedServerTime equals: 20.
	self assert: (build equippedItemAt: slot) identicalTo: gadget.
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 8.
	self assertEmpty: build gameplayOutcomes
]

{ #category : 'tests' }
CGGadgetCooldownTest >> testReplacingAListPreservesGadgetsThatStayEquipped [
	| first second other build |
	first := self gadgetWithCooldown: 6.
	second := first item newInstance.
	other := first item newInstance.
	build := CGGearSet
			equippedItems: {first.
					second}
			confirmedAt: 10.
	build
		equippedItems: {other.
				second}
		confirmedAt: 13.
	self assert: (build gadgetCooldownRemainingFor: first) isNil.
	self assert: (build gadgetCooldownRemainingFor: second) equals: 3.
	self assert: (build gadgetCooldownRemainingFor: other) equals: 6.
	build
		equippedItems: {second.
				other}
		confirmedAt: 16.
	self assert: (build isGadgetReady: second).
	self assert: (build gadgetCooldownRemainingFor: other) equals: 3
]

{ #category : 'tests' }
CGGadgetCooldownTest >> testSlottedEquipStartsCooldownAtConfirmedServerTime [
	| slot gadget build |
	slot := CGEquipmentSlot accepting: CGGadgetType.
	gadget := self gadgetWithCooldown: 10.
	build := CGGearSet equipmentSlots: {slot}.
	build
		equip: gadget
		in: slot
		confirmedAt: 100.
	self assert: build confirmedServerTime equals: 100.
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 10.
	self deny: (build isGadgetReady: gadget).
	self
		should: [ self
				confirm: #gadgetDeployed
				from: gadget
				at: 109.5
				in: build ]
		raise: Error.
	self assert: build confirmedServerTime equals: 100.
	self assertEmpty: build gameplayOutcomes.
	build advanceConfirmedTimeTo: 109.5.
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 0.5.
	self
		confirm: #gadgetDeployed
		from: gadget
		at: 110
		in: build.
	self assert: (build isGadgetReady: gadget).
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 0
]

{ #category : 'tests' }
CGGadgetCooldownTest >> testTimersFollowEquippedInstancesThroughReplacement [
	| left right first second replacement build |
	left := CGEquipmentSlot accepting: CGGadgetType.
	right := CGEquipmentSlot accepting: CGGadgetType.
	first := self gadgetWithCooldown: 10.
	second := first item newInstance.
	replacement := first item newInstance.
	build := CGGearSet
			equipmentSlots: {left.
					right}.
	build
		equip: first
		in: left
		confirmedAt: 100.
	build
		equip: second
		in: right
		confirmedAt: 104.
	build
		equip: first
		in: left
		confirmedAt: 106.
	self assert: (build gadgetCooldownRemainingFor: first) equals: 4.
	self assert: (build gadgetCooldownRemainingFor: second) equals: 8.
	build
		equip: replacement
		in: left
		confirmedAt: 109.
	self assert: (build gadgetCooldownRemainingFor: first) isNil.
	self deny: (build isGadgetReady: first).
	self assert: (build gadgetCooldownRemainingFor: replacement) equals: 10.
	self assert: (build gadgetCooldownRemainingFor: second) equals: 5.
	self assert: (build unequipAt: right confirmedAt: 113) identicalTo: second.
	self assert: (build gadgetCooldownRemainingFor: second) isNil.
	self assert: (build gadgetCooldownRemainingFor: replacement) equals: 6.
	build
		equip: second
		in: right
		confirmedAt: 114.
	self assert: (build gadgetCooldownRemainingFor: second) equals: 10.
	self assert: (build gadgetCooldownRemainingFor: replacement) equals: 5
]

{ #category : 'tests' }
CGGadgetCooldownTest >> testUntimedEquipWaitsForTheFirstConfirmedTime [
	| gadget build later |
	gadget := self gadgetWithCooldown: 9.
	later := gadget item newInstance.
	build := CGGearSet equippedItems: {gadget}.
	self assert: build confirmedServerTime isNil.
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 9.
	self deny: (build isGadgetReady: gadget).
	self
		confirm: #takeCover
		from: nil
		at: 50
		in: build.
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 9.
	build advanceConfirmedTimeTo: 53.
	build
		equippedItems: {gadget.
				later}.
	self assert: (build gadgetCooldownRemainingFor: gadget) equals: 6.
	self assert: (build gadgetCooldownRemainingFor: later) equals: 9.
	self
		confirm: #leaveCover
		from: nil
		at: 60
		in: build.
	self assert: (build isGadgetReady: gadget).
	self assert: (build gadgetCooldownRemainingFor: later) equals: 9.
	build advanceConfirmedTimeTo: 69.
	self assert: (build isGadgetReady: later)
]
