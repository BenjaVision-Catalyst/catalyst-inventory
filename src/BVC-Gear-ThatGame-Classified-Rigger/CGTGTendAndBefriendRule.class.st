Class {
	#name : 'CGTGTendAndBefriendRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'gadgetDamage',
		'damageGroup',
		'bestBuds',
		'completeUptime'
	],
	#category : 'BVC-Gear-ThatGame-Classified-Rigger',
	#package : 'BVC-Gear-ThatGame-Classified-Rigger'
}

{ #category : 'gameplay' }
CGTGTendAndBefriendRule >> activeBuffFor: aGadget from: aState at: aTime mode: aMode [
	| buff |
	buff := aState ifNotNil: [ aState buffFor: aGadget ].
	^ (buff notNil and: [ buff isActiveAt: aTime inMode: aMode ]) ifTrue: [ buff ]
]

{ #category : 'initialization' }
CGTGTendAndBefriendRule >> bestBuds: chestTalent completeUptime: backpackTalent [
	self requireCatalogDraft.
	bestBuds := chestTalent.
	completeUptime := backpackTalent
]

{ #category : 'catalog' }
CGTGTendAndBefriendRule >> catalogDependencies [
	^ {gadgetDamage.
		damageGroup.
		bestBuds.
		completeUptime}
]

{ #category : 'gameplay' }
CGTGTendAndBefriendRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| previous mode effects reset |
	previous := aBuild ruleStateFor: self origin: anActivation.
	mode := aBuild combatModeForEvent: anEvent.
	effects := OrderedCollection new.
	reset := self
			resetEffectFor: anEvent
			in: aBuild
			from: previous
			origin: anActivation.
	reset ifNotNil: [ effects add: reset ].
	((self isBuffInteraction: anEvent in: aBuild)
		and: [ (self
				activeBuffFor: anEvent source
				from: previous
				at: anEvent time
				mode: mode) isNil ])
		ifTrue: [ effects
				add: ((CGGameplayEffect
						kind: #riggerDamageBuffActivated
						target: anEvent source
						value: (self fractionIn: mode origin: anActivation))
						initializeDurationSeconds: (self secondsIn: mode)) ].
	^ effects
]

{ #category : 'balance' }
CGTGTendAndBefriendRule >> fractionIn: aMode origin: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: bestBuds.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 0.18 ] ifFalse: [ 0.14 ] ]
		ifFalse: [ upgraded ifTrue: [ 0.50 ] ifFalse: [ 0.25 ] ]
]

{ #category : 'initialization' }
CGTGTendAndBefriendRule >> gadgetDamage: anAttribute group: aGroup [
	self requireCatalogDraft.
	gadgetDamage := anAttribute.
	damageGroup := aGroup
]

{ #category : 'testing' }
CGTGTendAndBefriendRule >> isBuffInteraction: anEvent in: aBuild [
	| gadget |
	gadget := anEvent source.
	^ (aBuild includesEquippedGadget: gadget)
		and: [ anEvent kind == #gadgetDeployed
				or: [ (#(gadgetUsed gadgetTargetChanged gadgetRepaired) includes: anEvent kind)
						and: [ aBuild isGadgetDeployed: gadget ] ] ]
]

{ #category : 'testing' }
CGTGTendAndBefriendRule >> isCancellation: anEvent in: aBuild origin: anActivation [
	^ anEvent kind == #gadgetCancelled
		and: [ (anActivation activeTalents identityIncludes: completeUptime)
				and: [ (aBuild includesEquippedGadget: anEvent source)
						and: [ aBuild isGadgetDeployed: anEvent source ] ] ]
]

{ #category : 'gameplay' }
CGTGTendAndBefriendRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| mode state gadget seconds fraction |
	mode := aBuild combatModeForEvent: anEvent.
	gadget := anEvent source.
	state := previous ifNil: [ CGTGRiggerState new ] ifNotNil: [ previous copy ].
	state
		pruneAt: anEvent time
		mode: mode
		in: aBuild.
	(#(gadgetDeploymentEnded gadgetBroken gadgetDetonated gadgetCancelled)
		includes: anEvent kind) ifTrue: [ state discardBuffFor: gadget ].
	(#(gadgetCooldownStarted gadgetDeployed) includes: anEvent kind)
		ifTrue: [ state discardResetFor: gadget ].
	((self
		isCancellation: anEvent
		in: aBuild
		origin: anActivation)
		and: [ (aBuild gadgetCooldownRemainingFor: gadget at: anEvent time) = 0 ])
		ifTrue: [ state queueResetFor: gadget ].
	((self isBuffInteraction: anEvent in: aBuild)
		and: [ (state buffFor: gadget) isNil ])
		ifTrue: [ seconds := self secondsIn: mode.
			fraction := self fractionIn: mode origin: anActivation.
			state
				record: (CGTGRiggerDamageBuff
						fraction: fraction
						expiresAt: anEvent time + seconds
						combatMode: mode)
				for: gadget ].
	^ state isEmpty ifFalse: [ state ]
]

{ #category : 'gameplay' }
CGTGTendAndBefriendRule >> resetEffectFor: anEvent in: aBuild from: previous origin: anActivation [
	| gadget timer |
	gadget := anEvent source.
	(self
		isCancellation: anEvent
		in: aBuild
		origin: anActivation)
		ifTrue: [ timer := aBuild currentGadgetCooldownFor: gadget.
			(timer notNil and: [ (timer remainingAt: anEvent time) > 0 ])
				ifTrue: [ ^ CGGameplayEffect resetGadgetCooldownOf: gadget token: timer resetToken ].
			^ nil ].
	(anEvent kind == #gadgetCooldownStarted
		and: [ (anActivation activeTalents identityIncludes: completeUptime)
				and: [ previous notNil and: [ previous hasQueuedResetFor: gadget ] ] ])
		ifFalse: [ ^ nil ].
	^ CGGameplayEffect resetGadgetCooldownOf: gadget token: anEvent
]

{ #category : 'balance' }
CGTGTendAndBefriendRule >> secondsIn: aMode [
	^ aMode == #pvp ifTrue: [ 5 ] ifFalse: [ 10 ]
]

{ #category : 'calculating' }
CGTGTendAndBefriendRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| gadget buff |
	gadget := aContext sourceItem.
	((aBuild includesEquippedGadget: gadget)
		and: [ aBuild isGadgetDeployed: gadget ]) ifFalse: [ ^ #() ].
	buff := self
			activeBuffFor: gadget
			from: (aBuild ruleStateFor: self origin: anActivation)
			at: aBuild confirmedServerTime
			mode: aContext effectiveCombatMode.
	buff ifNil: [ ^ #() ].
	^ {CGStatContribution
			groupBonus: buff fraction
			to: gadgetDamage
			group: damageGroup
			scope: CGStatScope unrestricted}
]
