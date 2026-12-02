"
Checks scoped stat calculation, group composition, amplifiers and rule-specific caps.
"
Class {
	#name : 'CGStatCalculationTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'helpers' }
CGStatCalculationTest >> buildWith: someContributions [
	| item |
	item := CGGear new
			type: CGGearType new;
			gameplayRules: {CGStatModifierRule contributions: someContributions};
			newInstance.
	^ CGGearSet equippedItems: {item}
]

{ #category : 'tests' }
CGStatCalculationTest >> testAddsWithinGroupsAndMultipliesGroupsAndAmplifiers [
	| attribute sameName firstGroup secondGroup scope contributions build result |
	attribute := CGAttribute new
			label: 'Power';
			yourself.
	sameName := CGAttribute new
			label: 'Power';
			yourself.
	firstGroup := CGCalculationGroup new
			label: 'Attack';
			yourself.
	secondGroup := CGCalculationGroup new
			label: 'Attack';
			yourself.
	scope := CGStatScope unrestricted.
	contributions := {CGStatContribution
				flat: 10
				to: attribute
				scope: scope.
			CGStatContribution
				groupBonus: 0.15
				to: attribute
				group: firstGroup
				scope: scope.
			CGStatContribution
				groupBonus: 0.05
				to: attribute
				group: firstGroup
				scope: scope.
			CGStatContribution
				groupBonus: 0.25
				to: attribute
				group: secondGroup
				scope: scope.
			CGStatContribution
				groupBonus: 0.15
				to: attribute
				group: secondGroup
				scope: scope.
			CGStatContribution
				amplifier: 1.15
				to: attribute
				scope: scope.
			CGStatContribution
				amplifier: 1.10
				to: attribute
				scope: scope.
			CGStatContribution
				flat: 1000
				to: sameName
				scope: scope}.
	build := self buildWith: contributions.
	result := build
			calculateStat: (CGStatRule
					attribute: attribute
					groups: {firstGroup.
							secondGroup})
			base: 100
			context: (CGStatContext sourceItem: nil recipient: nil).
	self assert: (result value closeTo: 233.772).
	self assert: result baseValue equals: 100.
	self assert: result contributions size equals: 7.
	self
		assert: result contributions first origin
		identicalTo: build equippedItems first.
	self
		assert: result contributions first source
		identicalTo: build equippedItems first item gameplayRules first.
	self assert: contributions first origin isNil
]

{ #category : 'tests' }
CGStatCalculationTest >> testAppliesCapsAtDeclaredStages [
	| attribute group scope build caps calculate |
	attribute := CGAttribute new.
	group := CGCalculationGroup new.
	scope := CGStatScope unrestricted.
	build := self
			buildWith: {CGStatContribution
						flat: 20
						to: attribute
						scope: scope.
					CGStatContribution
						groupBonus: 0.5
						to: attribute
						group: group
						scope: scope.
					CGStatContribution
						amplifier: 2
						to: attribute
						scope: scope}.
	caps := {CGStatCap
				at: #afterFlat
				minimum: nil
				maximum: 100.
			CGStatCap
				at: group
				minimum: nil
				maximum: 130.
			CGStatCap
				at: #final
				minimum: nil
				maximum: 200}.
	calculate := [ :someCaps | 
		(build
			calculateStat: (CGStatRule
					attribute: attribute
					groups: {group}
					caps: someCaps)
			base: 90
			context: (CGStatContext sourceItem: nil recipient: nil)) value ].
	self assert: (calculate value: #()) equals: 330.
	self assert: (calculate value: {caps first}) equals: 300.
	self
		assert: (calculate
				value: {caps first.
						caps second})
		equals: 260.
	self assert: (calculate value: caps) equals: 200.
	self
		assert: (calculate
				value: {CGStatCap
							at: #final
							minimum: 350
							maximum: nil})
		equals: 350
]

{ #category : 'tests' }
CGStatCalculationTest >> testFixedAndRolledValuesUseTheAuthoredOperation [
	| power affix group slot layout mapping item generate rule read |
	power := CGAttribute new.
	affix := CGAttribute new.
	group := CGCalculationGroup new.
	slot := CGAttributeSlot
			rules: {CGAttributeRollRule attribute: affix maximum: 0.20}.
	layout := CGAttributeLayout
			fixed: {CGAttributeValue attribute: power magnitude: 10}
			major: #()
			minor: {slot}.
	mapping := CGAttributeStatModifierRule
			from: affix
			to: power
			operation: #groupBonus
			group: group
			scope: CGStatScope unrestricted.
	item := CGGear new
			type: CGGearType new;
			attributeLayout: layout;
			gameplayRules: {mapping.
					CGAttributeStatModifierRule
						from: power
						to: power
						operation: #flat
						group: nil
						scope: CGStatScope unrestricted};
			yourself.
	generate := [ :roll | 
		item
			newInstanceUsing: (Random seed: 42)
			requests: {CGAttributeRollRequest
						slot: slot
						minimum: roll
						maximum: roll} ].
	rule := CGStatRule attribute: power groups: {group}.
	read := [ :roll | 
		((CGGearSet equippedItems: {generate value: roll})
			calculateStat: rule
			base: 90
			context: (CGStatContext sourceItem: nil recipient: nil)) value ].
	self assert: ((read value: 0.05) closeTo: 105).
	self assert: ((read value: 0.15) closeTo: 115)
]

{ #category : 'tests' }
CGStatCalculationTest >> testMixedSetThresholdsAndActiveSetTalentsContribute [
	| attribute group scope brandBonus classifiedBonus talentRule brand classified brandGear classifiedGear items build context rule result |
	attribute := CGAttribute new.
	group := CGCalculationGroup new.
	scope := CGStatScope unrestricted.
	talentRule := CGStatModifierRule
			contributions: {CGStatContribution
						groupBonus: 0.25
						to: attribute
						group: group
						scope: scope}.
	brandBonus := CGSetBonus
			pieces: 2
			attributes: #()
			talents: #().
	brandBonus
		statContributions: {CGStatContribution
					flat: 4
					to: attribute
					scope: scope}.
	classifiedBonus := CGSetBonus
			pieces: 3
			attributes: #()
			talents: {CGTalent new
						gameplayRules: {talentRule};
						yourself}.
	brand := CGBrandSet new
			pieceBonuses: {brandBonus};
			yourself.
	classified := CGClassifiedSet new
			pieceBonuses: {classifiedBonus};
			yourself.
	brandGear := CGGear new
			type: CGGearType new;
			setMembership: brand;
			yourself.
	classifiedGear := CGGear new
			type: CGGearType new;
			setMembership: classified;
			yourself.
	items := {brandGear newInstance.
			brandGear newInstance.
			classifiedGear newInstance.
			classifiedGear newInstance.
			classifiedGear newInstance}.
	build := CGGearSet equippedItems: items allButLast.
	context := CGStatContext sourceItem: nil recipient: nil.
	rule := CGStatRule attribute: attribute groups: {group}.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: context) value
		equals: 104.
	build equippedItems: items.
	result := build
			calculateStat: rule
			base: 100
			context: context.
	self assert: result value equals: 130.
	self assert: result contributions first origin itemSet identicalTo: classified.
	self assert: result contributions first source identicalTo: talentRule.
	self assert: result contributions second origin itemSet identicalTo: brand.
	self assert: result contributions second source identicalTo: brandBonus
]

{ #category : 'tests' }
CGStatCalculationTest >> testRejectsAnApplicableUnregisteredCalculationGroup [
	| attribute declared other contribution build rule |
	attribute := CGAttribute new.
	declared := CGCalculationGroup new
			label: 'Damage';
			yourself.
	other := CGCalculationGroup new
			label: 'Damage';
			yourself.
	contribution := CGStatContribution
			groupBonus: 0.20
			to: attribute
			group: other
			scope: CGStatScope equippedItem.
	build := self buildWith: {contribution}.
	rule := CGStatRule attribute: attribute groups: {declared}.
	self
		assert: (build
				calculateStat: rule
				base: 100
				context: (CGStatContext sourceItem: nil recipient: nil)) value
		equals: 100.
	self
		should: [ build
				calculateStat: rule
				base: 100
				context: (CGStatContext sourceItem: build equippedItems first recipient: nil) ]
		raise: Error
]

{ #category : 'tests' }
CGStatCalculationTest >> testScopesMatchExactFittingHostTypeAndRecipient [
	| attribute type interface socket mod definition host sibling other recipient rule build read hostResult |
	attribute := CGAttribute new.
	type := CGWeaponType new.
	interface := CGSocketInterface new.
	socket := CGItemSocket interface: interface.
	recipient := Object new.
	mod := CGMod new
			type: (CGModificationType new
					socketInterfaces: {interface};
					yourself);
			reusable: true;
			attributeLayout: (CGAttributeLayout
					fixed: {CGAttributeValue attribute: attribute magnitude: 2}
					major: #()
					minor: #());
			gameplayRules: {CGAttributeStatModifierRule
						from: attribute
						to: attribute
						operation: #flat
						group: nil
						scope: CGStatScope equippedItem};
			yourself.
	definition := CGWeapon new
			type: type;
			sockets: {socket};
			yourself.
	host := definition newInstance.
	sibling := definition newInstance.
	other := CGWeapon new
			type: CGWeaponType new;
			newInstance.
	host fit: mod in: socket.
	build := self
			buildWith: {CGStatContribution
						flat: 3
						to: attribute
						scope: (CGStatScope sourceType: type).
					CGStatContribution
						flat: 5
						to: attribute
						scope: (CGStatScope recipient: recipient)}.
	build
		equippedItems: build equippedItems
				, {host.
						sibling.
						other}.
	rule := CGStatRule attribute: attribute groups: #().
	read := [ :item :target | 
		build
			calculateStat: rule
			base: 10
			context: (CGStatContext sourceItem: item recipient: target) ].
	hostResult := read value: host value: recipient.
	self assert: hostResult value equals: 20.
	self
		assert: hostResult contributions last origin
		identicalTo: host fittings first.
	self assert: (read value: sibling value: recipient) value equals: 18.
	self assert: (read value: other value: recipient) value equals: 15.
	self assert: (read value: host value: Object new) value equals: 15.
	self assert: (read value: nil value: nil) value equals: 10
]
