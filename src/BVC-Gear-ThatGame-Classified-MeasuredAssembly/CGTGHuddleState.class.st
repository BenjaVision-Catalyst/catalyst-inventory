Class {
	#name : 'CGTGHuddleState',
	#superclass : 'CFObject',
	#instVars : [
		'coverage',
		'wearer',
		'baseTier',
		'qualifyingSince',
		'overchargeReadyAt',
		'interceptionReadyAt'
	],
	#category : 'BVC-Gear-ThatGame-Classified-MeasuredAssembly',
	#package : 'BVC-Gear-ThatGame-Classified-MeasuredAssembly'
}

{ #category : 'accessing' }
CGTGHuddleState >> allyCount [
	^ self allyCountAmong: coverage keys
]

{ #category : 'accessing' }
CGTGHuddleState >> allyCountAmong: activeGadgets [
	| allies |
	allies := IdentitySet new.
	activeGadgets
		do: [ :gadget | (coverage at: gadget ifAbsent: [ #() ]) do: [ :actor | allies add: actor ] ].
	^ allies size
]

{ #category : 'observing' }
CGTGHuddleState >> discardCoverageOutside: activeGadgets [
	(coverage keys reject: [ :gadget | activeGadgets identityIncludes: gadget ])
		do: [ :gadget | coverage removeKey: gadget ]
]

{ #category : 'initialization' }
CGTGHuddleState >> initialize [
	super initialize.
	coverage := IdentityDictionary new
]

{ #category : 'timing' }
CGTGHuddleState >> interceptAt: aTime baseCooldown: cooldown [
	interceptionReadyAt := aTime + (cooldown / (1 + (0.20 * self allyCount)))
]

{ #category : 'accessing' }
CGTGHuddleState >> interceptionReadyAt [
	^ interceptionReadyAt
]

{ #category : 'timing' }
CGTGHuddleState >> interceptionReadyAt: aTime [
	^ interceptionReadyAt isNil or: [ aTime >= interceptionReadyAt ]
]

{ #category : 'observing' }
CGTGHuddleState >> observeCoverage: anEvent [
	| observedWearer |
	observedWearer := anEvent factAt: #wearer.
	(wearer notNil and: [ wearer ~~ observedWearer ])
		ifTrue: [ self error: 'Huddle coverage must describe the same wearer' ].
	wearer := observedWearer.
	baseTier := anEvent factAt: #baseGadgetTier.
	coverage at: anEvent source put: (anEvent factAt: #alliedActors)
]

{ #category : 'accessing' }
CGTGHuddleState >> overchargeReadyAt [
	^ overchargeReadyAt
]

{ #category : 'copying' }
CGTGHuddleState >> postCopy [
	super postCopy.
	coverage := coverage copy
]

{ #category : 'timing' }
CGTGHuddleState >> updateOverchargeAt: aTime inMode: aMode cooldown: cooldown [
	| allies |
	allies := self allyCount.
	(aMode == #pve and: [ allies > 0 and: [ baseTier + allies >= 6 ] ])
		ifFalse: [ qualifyingSince := nil.
			^ self ].
	qualifyingSince ifNil: [ qualifyingSince := aTime ].
	(aTime - qualifyingSince >= 4
		and: [ overchargeReadyAt isNil or: [ aTime >= overchargeReadyAt ] ])
		ifTrue: [ overchargeReadyAt := aTime + cooldown ]
]

{ #category : 'accessing' }
CGTGHuddleState >> wearer [
	^ wearer
]
