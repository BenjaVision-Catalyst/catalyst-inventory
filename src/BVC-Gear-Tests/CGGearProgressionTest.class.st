"
Exercises confirmed proficiency credit, item expertise, and carried-item grade.
"
Class {
	#name : 'CGGearProgressionTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'helpers' }
CGGearProgressionTest >> buildWith: someItems progression: aProgression [
	^ (CGGearSet equippedItems: someItems)
		playerProgression: aProgression;
		yourself
]

{ #category : 'helpers' }
CGGearProgressionTest >> confirmUseOf: anItem amount: anAmount at: aTime in: aBuild [
	^ aBuild
		receiveConfirmedEvent: (CGItemUseEvent
				confirmedFor: anItem
				amount: anAmount
				at: aTime)
]

{ #category : 'tests' }
CGGearProgressionTest >> testConfirmedUseAdvancesProficiencyByTypeAndIsCreditedOnce [
	| type otherType first second other progression original next use |
	type := CGToolType new
			proficiencyTarget: 10;
			yourself.
	otherType := CGToolType new
			proficiencyTarget: 10;
			yourself.
	first := (self toolOfType: type) newInstance.
	second := (self toolOfType: type) newInstance.
	other := (self toolOfType: otherType) newInstance.
	progression := CGPlayerGearProgression atPlayerLevel: 60.
	original := self buildWith: {first} progression: progression.
	next := self
			buildWith: {first.
					second.
					other}
			progression: progression.
	use := CGItemUseEvent
			confirmedFor: first
			amount: 4
			at: 10.
	original receiveConfirmedEvent: use.
	original receiveConfirmedEvent: use.
	next receiveConfirmedEvent: use.
	self assert: original gameplayOutcomes size equals: 1.
	self assert: original gameplayOutcomes first event identicalTo: use.
	self assert: (progression confirmedUseForType: type) equals: 4.
	self deny: (progression isProficientWithType: type).
	next
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #itemUsed
				source: second
				target: nil
				at: 11).
	self assert: (progression confirmedUseForType: type) equals: 4.
	self
		confirmUseOf: second
		amount: 9
		at: 12
		in: next.
	self assert: (progression confirmedUseForType: type) equals: 10.
	self assert: (progression isProficientWithType: type).
	self assert: (progression confirmedUseForType: otherType) equals: 0.
	self deny: (progression isProficientWithType: otherType)
]

{ #category : 'tests' }
CGGearProgressionTest >> testExpertiseNeedsLevel100ProficiencyAndAnAuthoredLimit [
	| type definition item progression build |
	type := CGToolType new
			proficiencyTarget: 5;
			yourself.
	definition := self toolOfType: type.
	item := definition newInstance.
	progression := CGPlayerGearProgression atPlayerLevel: 99.
	build := self buildWith: {item} progression: progression.
	self
		confirmUseOf: item
		amount: 5
		at: 10
		in: build.
	self assert: (progression isProficientWithType: type).
	self
		should: [ progression awardExpertiseLevel: 1 forDefinition: definition ]
		raise: Error.
	progression playerLevel: 100.
	self
		should: [ progression
				awardExpertiseLevel: 1
				forDefinition: (self
						toolOfType: (CGToolType new
								proficiencyTarget: 5;
								yourself)) ]
		raise: Error.
	self
		should: [ progression awardExpertiseLevel: 5 forDefinition: definition ]
		raise: Error.
	self assert: (build expertiseLevelFor: item) equals: 0.
	progression awardExpertiseLevel: 3 forDefinition: definition.
	progression awardExpertiseLevel: 3 forDefinition: definition.
	self
		should: [ progression awardExpertiseLevel: 2 forDefinition: definition ]
		raise: Error.
	self assert: (build expertiseLevelFor: item) equals: 3
]

{ #category : 'tests' }
CGGearProgressionTest >> testExpertiseSharesAcrossCopiesAndRevisionsAndGradeStaysLocal [
	| type canonical revision variant first second revised unrelated progression other initial replacement rule event effect |
	type := CGToolType new
			proficiencyTarget: 1;
			yourself.
	rule := CGGameplayRuleFixture
			action: [ :fact :build :item | 
				{CGGameplayEffect
						kind: #progressionProbe
						target: nil
						value: {build expertiseLevelFor: item.
								item grade}} ].
	canonical := (self toolOfType: type)
			label: 'Miner';
			gameplayRules: {rule};
			yourself.
	revision := CGTool new
			type: type;
			shareExpertiseWith: canonical;
			gameplayRules: {rule};
			yourself.
	variant := (self toolOfType: type)
			label: 'Miner';
			yourself.
	first := canonical newInstance.
	second := canonical newInstance.
	revised := revision newInstance.
	unrelated := variant newInstance.
	progression := CGPlayerGearProgression atPlayerLevel: 100.
	other := CGPlayerGearProgression atPlayerLevel: 100.
	initial := self buildWith: {first} progression: progression.
	replacement := self
			buildWith: {second.
					revised.
					unrelated}
			progression: progression.
	self
		confirmUseOf: first
		amount: 1
		at: 10
		in: initial.
	progression awardExpertiseLevel: 3 forDefinition: revision.
	self assert: (initial expertiseLevelFor: first) equals: 3.
	self assert: (replacement expertiseLevelFor: second) equals: 3.
	self assert: (replacement expertiseLevelFor: revised) equals: 3.
	self assert: (replacement expertiseLevelFor: unrelated) equals: 0.
	self assert: (other expertiseLevelFor: first) equals: 0.
	self should: [ progression upgradeGradeOf: first to: 4 ] raise: Error.
	progression upgradeGradeOf: first to: 2.
	self assert: first grade equals: 2.
	self assert: second grade equals: 0.
	self assert: revised grade equals: 0.
	event := CGGameplayEvent
			confirmed: #inspectProgression
			source: first
			target: nil
			at: 11.
	effect := (initial receiveConfirmedEvent: event) first.
	self assert: effect value equals: #(3 2)
]

{ #category : 'tests' }
CGGearProgressionTest >> testInvalidOrFailedUseLeavesCreditAndEventHistoryIntact [
	| type definition first second progression build fired |
	type := CGToolType new
			proficiencyTarget: 10;
			yourself.
	fired := false.
	definition := (self toolOfType: type)
			gameplayRules: {CGGameplayRuleFixture
						action: [ :event :gearSet :origin | 
							fired := true.
							Error signal: 'Controlled rule failure' ]};
			yourself.
	first := definition newInstance.
	second := definition newInstance.
	progression := CGPlayerGearProgression atPlayerLevel: 100.
	build := self buildWith: {first} progression: progression.
	self
		should: [ self
				confirmUseOf: second
				amount: 5
				at: 10
				in: build ]
		raise: Error.
	self deny: fired.
	self
		should: [ self
				confirmUseOf: first
				amount: 0
				at: 10
				in: build ]
		raise: Error.
	self deny: fired.
	self
		should: [ self
				confirmUseOf: first
				amount: 5
				at: 10
				in: build ]
		raise: Error.
	self assert: fired.
	self assert: (progression confirmedUseForType: type) equals: 0.
	self assert: build confirmedServerTime isNil.
	self assertEmpty: build gameplayOutcomes.
	definition gameplayRules: #().
	self
		confirmUseOf: first
		amount: 2
		at: 10
		in: build.
	self
		should: [ self
				confirmUseOf: first
				amount: 3
				at: 9
				in: build ]
		raise: Error.
	self assert: (progression confirmedUseForType: type) equals: 2.
	self assert: build confirmedServerTime equals: 10.
	self assert: build gameplayOutcomes size equals: 1
]

{ #category : 'helpers' }
CGGearProgressionTest >> toolOfType: anItemType [
	^ CGTool new
		type: anItemType;
		maximumExpertiseLevel: 4;
		yourself
]
