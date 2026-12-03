"
Tracks separate gadget stacks for each uninterrupted equipped period.
"
Class {
	#name : 'CGTGKineticMomentumRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'gadgetDamage',
		'damageGroup',
		'gadgetRepair',
		'repairGroup',
		'cap'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'equipment' }
CGTGKineticMomentumRule >> activeGadgetPeriodsIn: aBuild [
	^ (aBuild equippedItems select: [ :item | item item isGadget ])
		collect: [ :item | aBuild equipmentPeriodFor: item ]
]

{ #category : 'testing' }
CGTGKineticMomentumRule >> canStackOn: anEvent in: aBuild [
	^ anEvent kind == #gadgetStackOpportunity
		and: [ (anEvent factAt: #inCombat) == true
				and: [ (aBuild isGadgetDeployed: anEvent source)
						or: [ (aBuild gadgetCooldownRemainingFor: anEvent source at: anEvent time) = 0 ] ] ]
]

{ #category : 'publishing' }
CGTGKineticMomentumRule >> catalogDependencies [
	^ {gadgetDamage.
		damageGroup.
		gadgetRepair.
		repairGroup}
]

{ #category : 'gameplay' }
CGTGKineticMomentumRule >> effectsFor: anEvent in: aBuild origin: aVest [
	^ #()
]

{ #category : 'configuring' }
CGTGKineticMomentumRule >> gadgetDamage: damage group: aDamageGroup repair: repair group: aRepairGroup cap: aCap [
	self requireCatalogDraft.
	gadgetDamage := damage.
	damageGroup := aDamageGroup.
	gadgetRepair := repair.
	repairGroup := aRepairGroup.
	cap := aCap
]

{ #category : 'encounter state' }
CGTGKineticMomentumRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aVest [
	| vestPeriod periods counts current next gadgetPeriod canStack |
	(#(gadgetStackOpportunity gadgetCooldownStarted) includes: anEvent kind)
		ifFalse: [ ^ previous ].
	vestPeriod := (aBuild equipmentPeriodFor: aVest) ifNil: [ ^ nil ].
	periods := self activeGadgetPeriodsIn: aBuild.
	counts := self stateFor: vestPeriod from: previous.
	gadgetPeriod := aBuild equipmentPeriodFor: anEvent source.
	canStack := (periods identityIncludes: gadgetPeriod)
			and: [ self canStackOn: anEvent in: aBuild ].
	current := counts at: gadgetPeriod ifAbsent: [ 0 ].
	next := IdentityDictionary new.
	counts
		keysAndValuesDo: [ :period :count | 
			((periods identityIncludes: period)
				and: [ anEvent kind ~~ #gadgetCooldownStarted or: [ period ~~ gadgetPeriod ] ])
				ifTrue: [ next at: period put: count ] ].
	(canStack and: [ current < cap ])
		ifTrue: [ next at: gadgetPeriod put: current + 1 ].
	next ifEmpty: [ ^ nil ].
	^ (previous notNil and: [ previous key == vestPeriod and: [ next = counts ] ])
		ifTrue: [ previous ]
		ifFalse: [ vestPeriod -> next ]
]

{ #category : 'stat calculation' }
CGTGKineticMomentumRule >> statContributionsFor: aContext in: aBuild origin: aVest [
	| vestPeriod state periods contributions count damage repair |
	vestPeriod := (aBuild equipmentPeriodFor: aVest) ifNil: [ ^ #() ].
	state := self
			stateFor: vestPeriod
			from: (aBuild ruleStateFor: self origin: aVest).
	state ifEmpty: [ ^ #() ].
	periods := self activeGadgetPeriodsIn: aBuild.
	count := periods sum: [ :period | state at: period ifAbsent: [ 0 ] ].
	count isZero ifTrue: [ ^ #() ].
	aContext effectiveCombatMode == #pvp
		ifTrue: [ damage := 0.008.
			repair := 0.025 ]
		ifFalse: [ damage := 0.015.
			repair := 0.02 ].
	contributions := {CGStatContribution
				groupBonus: count * damage
				to: gadgetDamage
				group: damageGroup
				scope: CGStatScope unrestricted.
			CGStatContribution
				groupBonus: count * repair
				to: gadgetRepair
				group: repairGroup
				scope: CGStatScope unrestricted}.
	^ contributions
]

{ #category : 'encounter state' }
CGTGKineticMomentumRule >> stateFor: aVestPeriod from: state [
	^ (state notNil and: [ state key == aVestPeriod ])
		ifTrue: [ state value ]
		ifFalse: [ IdentityDictionary new ]
]
