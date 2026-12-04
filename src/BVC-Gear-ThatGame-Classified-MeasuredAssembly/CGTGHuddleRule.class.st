Class {
	#name : 'CGTGHuddleRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'gadgetTier',
		'hive',
		'smartCover',
		'hivemind',
		'smartCooperation'
	],
	#category : 'BVC-Gear-ThatGame-Classified-MeasuredAssembly',
	#package : 'BVC-Gear-ThatGame-Classified-MeasuredAssembly'
}

{ #category : 'gameplay' }
CGTGHuddleRule >> activeFieldsIn: aBuild endingOn: anEvent [
	| ended |
	ended := (anEvent notNil
			and: [ #(gadgetDeploymentEnded gadgetBroken gadgetDetonated gadgetCancelled)
					includes: anEvent kind ]) ifTrue: [ anEvent source ].
	^ aBuild equippedItems
		select: [ :item | 
			item ~~ ended
				and: [ (self protectsThrough: item) and: [ aBuild isGadgetDeployed: item ] ] ]
]

{ #category : 'catalog' }
CGTGHuddleRule >> catalogDependencies [
	^ {gadgetTier.
		hive.
		smartCover.
		hivemind.
		smartCooperation}
]

{ #category : 'gameplay' }
CGTGHuddleRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| previous updated effects oldCount newCount |
	previous := aBuild ruleStateFor: self origin: anActivation.
	updated := self
			nextStateAfter: anEvent
			state: previous
			in: aBuild
			origin: anActivation.
	updated == previous ifTrue: [ ^ #() ].
	effects := OrderedCollection new.
	oldCount := previous
			ifNil: [ 0 ]
			ifNotNil: [ :presentValue | presentValue allyCount ].
	newCount := updated
			ifNil: [ 0 ]
			ifNotNil: [ :presentValue | presentValue allyCount ].
	oldCount = newCount
		ifFalse: [ effects
				add: (CGGameplayEffect
						kind: #huddleCoverageChanged
						target: (updated
								ifNil: [ previous wearer ]
								ifNotNil: [ :presentValue | presentValue wearer ])
						value: newCount) ].
	updated ifNil: [ ^ effects ].
	updated overchargeReadyAt
		~= (previous ifNotNil: [ :presentValue | presentValue overchargeReadyAt ])
		ifTrue: [ effects
				add: ((CGGameplayEffect
						kind: #overchargeGadgets
						target: updated wearer
						value: 15) initializeDurationSeconds: 15) ].
	updated interceptionReadyAt
		~= (previous ifNotNil: [ :presentValue | presentValue interceptionReadyAt ])
		ifTrue: [ effects
				add: (CGGameplayEffect
						kind: #destroyGadgetThreat
						target: anEvent target
						value: (anEvent factAt: #threatKind)
						confirms: #gadgetThreatDestroyed) ].
	^ effects
]

{ #category : 'initialization' }
CGTGHuddleRule >> gadgetTier: anAttribute [
	self requireCatalogDraft.
	gadgetTier := anAttribute
]

{ #category : 'initialization' }
CGTGHuddleRule >> hive: aHive smartCover: aCover hivemind: aChestTalent smartCooperation: aBackpackTalent [
	self requireCatalogDraft.
	hive := aHive.
	smartCover := aCover.
	hivemind := aChestTalent.
	smartCooperation := aBackpackTalent
]

{ #category : 'balance' }
CGTGHuddleRule >> interceptionCooldownIn: aMode origin: anActivation [
	(anActivation activeTalents identityIncludes: smartCooperation)
		ifFalse: [ ^ 10 ].
	^ aMode == #pvp ifTrue: [ 5 ] ifFalse: [ 1 ]
]

{ #category : 'gameplay' }
CGTGHuddleRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| fields observes intercepts state mode |
	anActivation pieceCount < 4 ifTrue: [ ^ nil ].
	fields := self activeFieldsIn: aBuild endingOn: anEvent.
	observes := anEvent kind == #gadgetCoverageChanged
			and: [ fields identityIncludes: anEvent source ].
	intercepts := anEvent kind == #gadgetThreatEnteredArea
			and: [ (fields identityIncludes: anEvent source)
					and: [ #(mortar enemyGadget) includes: (anEvent factAt: #threatKind) ] ].
	state := previous
			ifNil: [ (observes or: [ intercepts ]) ifFalse: [ ^ nil ].
				CGTGHuddleState new ]
			ifNotNil: [ previous copy ].
	state discardCoverageOutside: fields.
	observes ifTrue: [ state observeCoverage: anEvent ].
	mode := aBuild combatModeForEvent: anEvent.
	state
		updateOverchargeAt: anEvent time
		inMode: mode
		cooldown: (self overchargeCooldownIn: anActivation).
	(intercepts and: [ state interceptionReadyAt: anEvent time ])
		ifTrue: [ state
				interceptAt: anEvent time
				baseCooldown: (self interceptionCooldownIn: mode origin: anActivation) ].
	^ state
]

{ #category : 'balance' }
CGTGHuddleRule >> overchargeCooldownIn: anActivation [
	^ (anActivation activeTalents identityIncludes: hivemind)
		ifTrue: [ 25 ]
		ifFalse: [ 40 ]
]

{ #category : 'testing' }
CGTGHuddleRule >> protectsThrough: aGadget [
	^ aGadget type == hive or: [ aGadget type == smartCover ]
]

{ #category : 'testing' }
CGTGHuddleRule >> receivesEventsWhileUnequipped [
	^ true
]

{ #category : 'calculating' }
CGTGHuddleRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| state count |
	anActivation pieceCount < 4 ifTrue: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: anActivation) ifNil: [ ^ #() ].
	count := state allyCountAmong: (self activeFieldsIn: aBuild endingOn: nil).
	count = 0 ifTrue: [ ^ #() ].
	^ {CGStatContribution
			flat: count
			to: gadgetTier
			scope: (CGStatScope recipient: state wearer)}
]
