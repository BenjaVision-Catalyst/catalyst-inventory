"
Spreads an applied status to eligible nearby enemies within a per-wearer cooldown.
"
Class {
	#name : 'CGTGCreepingDeathRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'radius',
		'cooldown'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGCreepingDeathRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| status duration |
	status := (anEvent factAt: #status) ifNil: [ ^ #() ].
	duration := (anEvent factAt: #statusDuration)
			ifNil: [ anEvent cause ifNotNil: [ :presentValue | presentValue durationSeconds ] ].
	^ (self
		eligibleEnemiesOn: anEvent
		readyAt: (aBuild ruleStateFor: self origin: anItem))
		collect: [ :entry | 
			CGStatusSpreadEffect
				status: status
				to: entry key
				duration: duration ]
]

{ #category : 'testing' }
CGTGCreepingDeathRule >> eligibleEnemiesOn: anEvent readyAt: readyAt [
	| candidates |
	anEvent kind == #statusApplied ifFalse: [ ^ #() ].
	(anEvent target isNil or: [ (anEvent factAt: #targetIsEnemy) == false ])
		ifTrue: [ ^ #() ].
	(anEvent cause notNil and: [ anEvent cause isStatusSpread ]) ifTrue: [ ^ #() ].
	(readyAt notNil and: [ anEvent time < readyAt ]) ifTrue: [ ^ #() ].
	candidates := (anEvent factAt: #nearbyEnemies) ifNil: [ ^ #() ].
	^ candidates
		select: [ :entry | entry key ~~ anEvent target and: [ entry value <= radius ] ]
]

{ #category : 'encounter state' }
CGTGCreepingDeathRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anItem [
	(anEvent factAt: #status) ifNil: [ ^ previous ].
	^ (self eligibleEnemiesOn: anEvent readyAt: previous)
		ifEmpty: [ previous ]
		ifNotEmpty: [ anEvent time + cooldown ]
]

{ #category : 'configuring' }
CGTGCreepingDeathRule >> radius: metres cooldown: seconds [
	self requireCatalogDraft.
	radius := metres.
	cooldown := seconds
]
