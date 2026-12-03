"
Applies Blind to head hits and Bleed to chest hits with separate cooldowns.
"
Class {
	#name : 'CGTGTraumaRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'pveSeconds',
		'pvpSeconds'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'encounter state' }
CGTGTraumaRule >> availableStatusOn: anEvent state: previousState in: aBuild [
	| status readyAt |
	status := (self statusOn: anEvent in: aBuild) ifNil: [ ^ nil ].
	readyAt := previousState
			ifNotNil: [ :timers | timers at: status ifAbsent: [ nil ] ].
	^ (readyAt isNil or: [ anEvent time >= readyAt ]) ifTrue: [ status ]
]

{ #category : 'gameplay' }
CGTGTraumaRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| status |
	status := self
			availableStatusOn: anEvent
			state: (aBuild ruleStateFor: self origin: aVest)
			in: aBuild.
	^ status
		ifNil: [ #() ]
		ifNotNil: [ {CGGameplayEffect
					kind: #applyStatus
					target: anEvent target
					value: status
					confirms: #statusApplied} ]
]

{ #category : 'encounter state' }
CGTGTraumaRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: aVest [
	| status cooldown timers |
	status := (self
			availableStatusOn: anEvent
			state: previousState
			in: aBuild) ifNil: [ ^ previousState ].
	cooldown := anEvent combatMode == #pvp
			ifTrue: [ pvpSeconds ]
			ifFalse: [ pveSeconds ].
	timers := previousState
			ifNil: [ Dictionary new ]
			ifNotNil: [ previousState copy ].
	timers at: status put: anEvent time + cooldown.
	^ timers
]

{ #category : 'configuring' }
CGTGTraumaRule >> pve: pveCooldown pvp: pvpCooldown [
	self requireCatalogDraft.
	pveSeconds := pveCooldown.
	pvpSeconds := pvpCooldown
]

{ #category : 'gameplay' }
CGTGTraumaRule >> statusOn: anEvent in: aBuild [
	| zone |
	(anEvent hitEnemy and: [ aBuild includesEquippedWeapon: anEvent source ])
		ifFalse: [ ^ nil ].
	zone := anEvent factAt: #hitZone.
	zone == #chest ifTrue: [ ^ #bleed ].
	(zone == #head or: [ zone isNil and: [ anEvent wasHeadshot ] ])
		ifTrue: [ ^ #blind ].
	^ nil
]
