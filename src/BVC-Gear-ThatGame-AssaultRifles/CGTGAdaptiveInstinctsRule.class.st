"
Tracks Chameleon’s progress and timed bonuses for one target zone.
"
Class {
	#name : 'CGTGAdaptiveInstinctsRule',
	#superclass : 'CGStatModifierRule',
	#instVars : [
		'zone',
		'threshold'
	],
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'encounter state' }
CGTGAdaptiveInstinctsRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	| active count |
	anEvent source == aWeapon ifFalse: [ ^ previous ].
	active := previous notNil and: [ previous isActiveAt: anEvent time ].
	anEvent kind == #weaponLeftCombat
		ifTrue: [ ^ active
				ifTrue: [ CGTGAdaptiveInstinctsState activeUntil: anEvent time + 45 ]
				ifFalse: [ previous ] ].
	(anEvent kind == #weaponHit
		and: [ anEvent target notNil and: [ (anEvent factAt: #hitZone) == zone ] ])
		ifFalse: [ ^ previous ].
	active ifTrue: [ ^ previous ].
	count := 1
			+ (previous ifNil: [ 0 ] ifNotNil: [ :presentValue | presentValue hitCount ]).
	count >= threshold
		ifTrue: [ ^ CGTGAdaptiveInstinctsState activeUntil: anEvent time + 45 ].
	^ CGTGAdaptiveInstinctsState hits: count
]

{ #category : 'stats' }
CGTGAdaptiveInstinctsRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| state |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	^ (state isActiveAt: aBuild confirmedServerTime)
		ifTrue: [ self contributions ]
		ifFalse: [ #() ]
]

{ #category : 'configuration' }
CGTGAdaptiveInstinctsRule >> zone: aZone threshold: aCount [
	self requireCatalogDraft.
	zone := aZone.
	threshold := aCount
]
