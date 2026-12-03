Class {
	#name : 'CGTGFeedbackLoopRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'gadgetDamage',
		'damageGroup',
		'gadgetRepair',
		'repairGroup',
		'positiveReinforcement',
		'shortCircuit'
	],
	#category : 'BVC-Gear-ThatGame-Classified-HardWired',
	#package : 'BVC-Gear-ThatGame-Classified-HardWired'
}

{ #category : 'rules' }
CGTGFeedbackLoopRule >> alternateFor: anEvent in: aBuild [
	| explicit choices |
	explicit := anEvent factAt: #alternateGadget.
	explicit
		ifNotNil: [ ^ (explicit ~~ anEvent source and: [ aBuild includesEquippedGadget: explicit ])
				ifTrue: [ explicit ] ].
	choices := aBuild equippedItems
			select: [ :item | item ~~ anEvent source and: [ item item isGadget ] ].
	^ choices size = 1 ifTrue: [ choices first ]
]

{ #category : 'rules' }
CGTGFeedbackLoopRule >> canActivateFor: anEvent previous: before in: aBuild mode: aMode [
	(#(gadgetDeployed gadgetUsed gadgetCancelled) includes: anEvent kind)
		ifFalse: [ ^ false ].
	(aBuild includesEquippedGadget: anEvent source) ifFalse: [ ^ false ].
	^ before isNil
		or: [ before fourth ~~ aMode or: [ anEvent time >= before first ] ]
]

{ #category : 'catalog support' }
CGTGFeedbackLoopRule >> catalogDependencies [
	^ {gadgetDamage.
		damageGroup.
		gadgetRepair.
		repairGroup.
		positiveReinforcement.
		shortCircuit}
]

{ #category : 'rules' }
CGTGFeedbackLoopRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| before mode profile effects other cooldown |
	before := aBuild ruleStateFor: self origin: anActivation.
	mode := aBuild combatModeForEvent: anEvent.
	(self
		canActivateFor: anEvent
		previous: before
		in: aBuild
		mode: mode) ifFalse: [ ^ #() ].
	profile := self profileInMode: mode origin: anActivation.
	effects := OrderedCollection
			with: ((CGGameplayEffect
					kind: #feedbackLoopActivated
					target: anEvent source
					value: profile third)
					initializeDurationSeconds: profile second;
					combatMode: mode;
					yourself).
	other := self alternateFor: anEvent in: aBuild.
	other ifNil: [ ^ effects ].
	cooldown := aBuild currentGadgetCooldownFor: other.
	(cooldown notNil and: [ (cooldown remainingAt: anEvent time) > 0 ])
		ifTrue: [ effects
				add: ((CGGadgetCooldownReduction
						of: other
						seconds: profile first
						token: cooldown resetToken)
						combatMode: mode;
						yourself) ].
	^ effects
]

{ #category : 'initialization' }
CGTGFeedbackLoopRule >> gadgetDamage: damage group: aDamageGroup gadgetRepair: repair group: aRepairGroup [
	self requireCatalogDraft.
	gadgetDamage := damage.
	damageGroup := aDamageGroup.
	gadgetRepair := repair.
	repairGroup := aRepairGroup
]

{ #category : 'rules' }
CGTGFeedbackLoopRule >> nextStateAfter: anEvent state: before in: aBuild origin: anActivation [
	| mode profile |
	mode := aBuild combatModeForEvent: anEvent.
	(self
		canActivateFor: anEvent
		previous: before
		in: aBuild
		mode: mode) ifFalse: [ ^ before ].
	profile := self profileInMode: mode origin: anActivation.
	^ {anEvent time + profile fourth.
		anEvent time + profile second.
		profile third.
		mode}
]

{ #category : 'initialization' }
CGTGFeedbackLoopRule >> positiveReinforcement: chest shortCircuit: backpack [
	self requireCatalogDraft.
	positiveReinforcement := chest.
	shortCircuit := backpack
]

{ #category : 'rules' }
CGTGFeedbackLoopRule >> profileInMode: aMode origin: anActivation [
	| active strong fast |
	active := anActivation activeTalents.
	strong := active identityIncludes: positiveReinforcement.
	fast := active identityIncludes: shortCircuit.
	^ aMode == #pvp
		ifTrue: [ {15.
				12.
				strong ifTrue: [ 0.16 ] ifFalse: [ 0.08 ].
				fast ifTrue: [ 8 ] ifFalse: [ 16 ]} ]
		ifFalse: [ {30.
				20.
				strong ifTrue: [ 0.25 ] ifFalse: [ 0.10 ].
				fast ifTrue: [ 5 ] ifFalse: [ 10 ]} ]
]

{ #category : 'rules' }
CGTGFeedbackLoopRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| state time scope |
	(aBuild includesEquippedGadget: aContext sourceItem) ifFalse: [ ^ #() ].
	state := aBuild ruleStateFor: self origin: anActivation.
	time := aBuild confirmedServerTime.
	(state notNil
		and: [ time notNil
				and: [ time < state second and: [ aContext effectiveCombatMode == state fourth ] ] ])
		ifFalse: [ ^ #() ].
	scope := CGStatScope unrestricted.
	^ {CGStatContribution
			groupBonus: state third
			to: gadgetDamage
			group: damageGroup
			scope: scope.
		CGStatContribution
			groupBonus: state third
			to: gadgetRepair
			group: repairGroup
			scope: scope}
]
