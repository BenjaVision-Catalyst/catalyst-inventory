Class {
	#name : 'CGTGIncineratorPrototypeRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'incinerator',
		'weaponDamage',
		'gadgetRange',
		'chainCombustion',
		'heatstroke'
	],
	#category : 'BVC-Gear-ThatGame-Classified-OrtizExuro',
	#package : 'BVC-Gear-ThatGame-Classified-OrtizExuro'
}

{ #category : 'gameplay' }
CGTGIncineratorPrototypeRule >> burnSecondsFor: anEvent [
	^ (anEvent factAt: #statusDuration)
		ifNil: [ (anEvent cause ifNotNil: [ :presentValue | presentValue durationSeconds ])
				ifNil: [ (incinerator statTrackNamed: 'Burn Duration') baseMagnitude ] ]
]

{ #category : 'catalog' }
CGTGIncineratorPrototypeRule >> catalogDependencies [
	^ {incinerator.
		weaponDamage.
		gadgetRange.
		chainCombustion.
		heatstroke}
]

{ #category : 'testing' }
CGTGIncineratorPrototypeRule >> disablesTurret: anEvent [
	^ #(gadgetDeploymentEnded gadgetBroken gadgetCancelled) includes: anEvent kind
]

{ #category : 'gameplay' }
CGTGIncineratorPrototypeRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| previous active effects |
	previous := (aBuild ruleStateFor: self origin: anActivation)
			ifNil: [ #() ]
			ifNotNil: [ :presentValue | presentValue turrets ].
	active := anActivation pieceCount < 4
			ifTrue: [ #() ]
			ifFalse: [ self turretsIn: aBuild after: anEvent ].
	effects := self
			turretEffectsFrom: previous
			to: active
			event: anEvent.
	effects
		addAll: (self
				spreadFrom: anEvent
				among: active
				mode: (aBuild combatModeForEvent: anEvent)
				origin: anActivation).
	^ effects
]

{ #category : 'initialization' }
CGTGIncineratorPrototypeRule >> incinerator: aTurret chainCombustion: aChestTalent heatstroke: aBackpackTalent [
	self requireCatalogDraft.
	incinerator := aTurret.
	chainCombustion := aChestTalent.
	heatstroke := aBackpackTalent
]

{ #category : 'testing' }
CGTGIncineratorPrototypeRule >> isIncinerator: anItem [
	^ anItem notNil and: [ anItem item == incinerator ]
]

{ #category : 'testing' }
CGTGIncineratorPrototypeRule >> isPrototypeBurn: anEvent among: activeTurrets [
	| cause |
	(anEvent kind == #statusApplied
		and: [ (anEvent factAt: #status) == #burn
				and: [ (anEvent factAt: #targetIsEnemy) ~~ false ] ]) ifFalse: [ ^ false ].
	cause := anEvent cause.
	^ (activeTurrets identityIncludes: anEvent source)
		or: [ cause notNil and: [ cause rule == self and: [ cause isStatusSpread ] ] ]
]

{ #category : 'gameplay' }
CGTGIncineratorPrototypeRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| active state defeat |
	anActivation pieceCount < 4 ifTrue: [ ^ nil ].
	active := self turretsIn: aBuild after: anEvent.
	state := previous
			ifNil: [ CGTGIncineratorPrototypeState new ]
			ifNotNil: [ previous copy ].
	state turrets: active.
	state expireAt: anEvent time mode: (aBuild combatModeForEvent: anEvent).
	defeat := anEvent defeatedEnemy.
	defeat ifNotNil: [ state removeBurnOn: defeat ].
	(anEvent kind == #statusRemoved and: [ (anEvent factAt: #status) == #burn ])
		ifTrue: [ state removeBurnOn: anEvent target ].
	(self isPrototypeBurn: anEvent among: active)
		ifTrue: [ state
				burn: anEvent target
				until: anEvent time + (self burnSecondsFor: anEvent) ].
	^ state isEmpty ifFalse: [ state ]
]

{ #category : 'testing' }
CGTGIncineratorPrototypeRule >> receivesEventsWhileUnequipped [
	^ true
]

{ #category : 'gameplay' }
CGTGIncineratorPrototypeRule >> spreadFrom: anEvent among: active mode: aMode origin: anActivation [
	| cause radius nearby |
	(anActivation activeTalents identityIncludes: chainCombustion)
		ifFalse: [ ^ #() ].
	(self isPrototypeBurn: anEvent among: active) ifFalse: [ ^ #() ].
	cause := anEvent cause.
	(cause notNil and: [ cause isStatusSpread ]) ifTrue: [ ^ #() ].
	radius := aMode == #pvp ifTrue: [ 2 ] ifFalse: [ 10 ].
	nearby := (anEvent factAt: #nearbyEnemies) ifNil: [ #() ].
	^ (nearby
		select: [ :entry | entry key ~~ anEvent target and: [ entry value <= radius ] ])
		collect: [ :entry | 
			(CGStatusSpreadEffect
				status: #burn
				to: entry key
				duration: (self burnSecondsFor: anEvent))
				combatMode: aMode;
				yourself ]
]

{ #category : 'calculating' }
CGTGIncineratorPrototypeRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| facts state mode |
	(anActivation activeTalents identityIncludes: heatstroke) ifFalse: [ ^ #() ].
	(self isIncinerator: aContext sourceItem)
		ifTrue: [ ^ {CGStatContribution
					amplifier: 1.25
					to: gadgetRange
					scope: CGStatScope unrestricted} ].
	facts := aContext weaponContext ifNil: [ ^ #() ].
	(aContext targetHasStatus: #burn) ifFalse: [ ^ #() ].
	mode := aContext effectiveCombatMode.
	state := (aBuild ruleStateFor: self origin: anActivation) ifNil: [ ^ #() ].
	(state
		isBurning: facts target
		at: aBuild confirmedServerTime
		mode: mode) ifFalse: [ ^ #() ].
	^ {CGStatContribution
			amplifier: (mode == #pvp ifTrue: [ 1.25 ] ifFalse: [ 1.40 ])
			to: weaponDamage
			scope: CGStatScope unrestricted}
]

{ #category : 'gameplay' }
CGTGIncineratorPrototypeRule >> turretEffectsFrom: previous to: active event: anEvent [
	| effects |
	effects := OrderedCollection new.
	active
		do: [ :turret | 
			(previous identityIncludes: turret)
				ifFalse: [ effects add: (CGTGIncineratorPrototypeEffect configure: turret) ] ].
	previous
		do: [ :turret | 
			(active identityIncludes: turret)
				ifFalse: [ ((self disablesTurret: anEvent) and: [ turret == anEvent source ])
						ifTrue: [ effects
								add: (CGGameplayEffect
										kind: #explodeDisabledGadget
										target: turret
										value: nil
										confirms: #gadgetExplosionApplied) ]
						ifFalse: [ effects
								add: (CGGameplayEffect
										kind: #restoreIncineratorConfiguration
										target: turret
										value: nil) ] ] ].
	^ effects
]

{ #category : 'gameplay' }
CGTGIncineratorPrototypeRule >> turretsIn: aBuild after: anEvent [
	| ended |
	ended := ((self disablesTurret: anEvent)
			or: [ anEvent kind == #gadgetDetonated ]) ifTrue: [ anEvent source ].
	^ aBuild equippedItems
		select: [ :candidate | 
			candidate ~~ ended
				and: [ (self isIncinerator: candidate)
						and: [ (aBuild isGadgetDeployed: candidate)
								or: [ anEvent kind == #gadgetDeployed and: [ anEvent source == candidate ] ] ] ] ]
]

{ #category : 'initialization' }
CGTGIncineratorPrototypeRule >> weaponDamage: anAttribute gadgetRange: range [
	self requireCatalogDraft.
	weaponDamage := anAttribute.
	gadgetRange := range
]
