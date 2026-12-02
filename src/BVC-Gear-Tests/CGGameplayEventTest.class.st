"
Exercises event routing, issued effects and confirmation of follow-on actions.
"
Class {
	#name : 'CGGameplayEventTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGGameplayEventTest >> backfireEffectsFor: anEvent from: aWeapon [
	(anEvent kind == #reloadCompleted and: [ anEvent source == aWeapon ])
		ifFalse: [ ^ #() ].
	(anEvent cause notNil and: [ anEvent cause value == #parkour ])
		ifTrue: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #applyStatus
			target: aWeapon
			value: #bleed}
]

{ #category : 'fixtures' }
CGGameplayEventTest >> markerRule [
	| effect |
	effect := CGGameplayEffect
			kind: #marker
			target: nil
			value: nil.
	^ CGGameplayRuleFixture action: [ :event :build :origin | {effect} ]
]

{ #category : 'fixtures' }
CGGameplayEventTest >> parkourEffectsFor: anEvent in: aBuild [
	| weapon |
	anEvent kind == #vaultCompleted ifFalse: [ ^ #() ].
	weapon := aBuild activeHandheldItems ifEmpty: [ ^ #() ] ifNotEmpty: #first.
	^ {CGGameplayEffect
			kind: #reload
			target: weapon
			value: #parkour
			confirms: #reloadCompleted}
]

{ #category : 'fixtures' }
CGGameplayEventTest >> reloadBuild [
	| primary kneesSlot weapon knees parkour backfire |
	primary := CGEquipmentSlot primary.
	kneesSlot := CGEquipmentSlot accepting: CGGearType.
	parkour := CGGameplayRuleFixture
			action: [ :event :build :origin | self parkourEffectsFor: event in: build ].
	backfire := CGGameplayRuleFixture
			action: [ :event :build :origin | self backfireEffectsFor: event from: origin ].
	weapon := CGWeapon new
			type: CGWeaponType new;
			talentSlots: {CGTalentSlot
						fixed: (CGTalent new
								gameplayRules: {backfire};
								yourself)};
			newInstance.
	knees := CGGear new
			type: CGGearType new;
			talentSlots: {CGTalentSlot
						fixed: (CGTalent new
								gameplayRules: {parkour};
								yourself)};
			newInstance.
	^ (CGGearSet
		equipmentSlots: {primary.
				kneesSlot})
		equip: weapon in: primary;
		equip: knees in: kneesSlot;
		activeHandheldSlots: {primary};
		yourself
]

{ #category : 'tests' }
CGGameplayEventTest >> testConfirmedEventsAreRecordedOnceAndInServerTimeOrder [
	| build vault outcome |
	build := self reloadBuild.
	vault := self vaultAt: 2.
	self assert: (build receiveConfirmedEvent: vault) size equals: 1.
	outcome := build gameplayOutcomes first.
	self assert: (build receiveConfirmedEvent: vault) isEmpty.
	self should: [ build receiveConfirmedEvent: (self vaultAt: 1) ] raise: Error.
	self assert: build gameplayOutcomes size equals: 1.
	self assert: build gameplayOutcomes first identicalTo: outcome.
	self assert: outcome effects size equals: 1
]

{ #category : 'tests' }
CGGameplayEventTest >> testEquippedItemsFittedModsAndActiveSetTalentsCanIssueEffects [
	| rule interface socket mod host fitting threshold brand vest first second build event effects |
	rule := self markerRule.
	interface := CGSocketInterface new.
	socket := CGItemSocket interface: interface.
	mod := CGMod new
			type: (CGModificationType new
					socketInterfaces: {interface};
					yourself);
			reusable: true;
			gameplayRules: {rule};
			yourself.
	host := CGWeapon new
			type: CGWeaponType new;
			sockets: {socket};
			gameplayRules: {rule};
			newInstance.
	fitting := host fit: mod in: socket.
	threshold := CGSetBonus
			pieces: 2
			attributes: #()
			talents: {CGTalent new
						gameplayRules: {rule};
						yourself}.
	brand := CGBrandSet new
			pieceBonuses: {threshold};
			yourself.
	vest := CGGear new
			type: CGGearType new;
			setMembership: brand;
			yourself.
	first := vest newInstance.
	second := vest newInstance.
	build := CGGearSet
			equippedItems: {host.
					first}.
	event := CGGameplayEvent
			confirmed: #probe
			source: host
			target: nil
			at: 1.
	effects := build receiveConfirmedEvent: event.
	self assert: effects size equals: 2.
	self assert: effects first origin identicalTo: host.
	self assert: effects second origin identicalTo: fitting.
	self deny: effects first == effects second.
	self assert: effects first rule identicalTo: rule.
	build
		equippedItems: {host.
				first.
				second}.
	event := CGGameplayEvent
			confirmed: #probe
			source: host
			target: nil
			at: 2.
	effects := build receiveConfirmedEvent: event.
	self assert: effects size equals: 3.
	self assert: effects third origin itemSet identicalTo: brand.
	self assert: effects third event identicalTo: event.
	host removeFittingAt: socket.
	build
		equippedItems: {host.
				second}.
	event := CGGameplayEvent
			confirmed: #probe
			source: host
			target: nil
			at: 3.
	effects := build receiveConfirmedEvent: event.
	self assert: effects size equals: 1.
	self assert: effects first origin identicalTo: host
]

{ #category : 'tests' }
CGGameplayEventTest >> testFollowOnConfirmationMustMatchTheIssuedActionAndTarget [
	| build foreignBuild reload incorrectKind incorrectTarget completion |
	build := self reloadBuild.
	foreignBuild := self reloadBuild.
	reload := (build receiveConfirmedEvent: (self vaultAt: 1)) first.
	incorrectKind := CGGameplayEvent
			confirmed: #hit
			source: reload target
			target: nil
			at: 2
			cause: reload.
	incorrectTarget := CGGameplayEvent
			confirmed: #reloadCompleted
			source: foreignBuild activeHandheldItems first
			target: nil
			at: 2
			cause: reload.
	self should: [ build receiveConfirmedEvent: incorrectKind ] raise: Error.
	self should: [ build receiveConfirmedEvent: incorrectTarget ] raise: Error.
	completion := reload confirmedAt: 2.
	self should: [ foreignBuild receiveConfirmedEvent: completion ] raise: Error.
	self assert: foreignBuild gameplayOutcomes isEmpty.
	self assert: build gameplayOutcomes size equals: 1.
	build receiveConfirmedEvent: completion.
	self
		should: [ build receiveConfirmedEvent: (reload confirmedAt: 3) ]
		raise: Error.
	self assert: build gameplayOutcomes size equals: 2
]

{ #category : 'tests' }
CGGameplayEventTest >> testFollowOnReloadNeedsConfirmationAndPreservesItsCause [
	| build weapon vault reload completion ordinary effects |
	build := self reloadBuild.
	weapon := build activeHandheldItems first.
	vault := self vaultAt: 1.
	effects := build receiveConfirmedEvent: vault.
	self assert: effects size equals: 1.
	reload := effects first.
	self assert: reload kind equals: #reload.
	self assert: reload target identicalTo: weapon.
	self assert: reload origin identicalTo: build equippedItems second.
	self assert: reload event identicalTo: vault.
	self assert: build gameplayOutcomes size equals: 1.
	completion := reload confirmedAt: 2.
	self assert: completion cause identicalTo: reload.
	self assert: completion cause event identicalTo: vault.
	self assert: (build receiveConfirmedEvent: completion) isEmpty.
	self assert: build gameplayOutcomes second event identicalTo: completion.
	ordinary := CGGameplayEvent
			confirmed: #reloadCompleted
			source: weapon
			target: nil
			at: 3.
	effects := build receiveConfirmedEvent: ordinary.
	self assert: effects first kind equals: #applyStatus.
	self assert: effects first value equals: #bleed.
	self assert: effects first event identicalTo: ordinary
]

{ #category : 'fixtures' }
CGGameplayEventTest >> vaultAt: aTime [
	^ CGGameplayEvent
		confirmed: #vaultCompleted
		source: nil
		target: nil
		at: aTime
]
