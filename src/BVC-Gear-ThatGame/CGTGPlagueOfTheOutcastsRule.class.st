Class {
	#name : 'CGTGPlagueOfTheOutcastsRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'testing' }
CGTGPlagueOfTheOutcastsRule >> acceptsHit: anEvent in: aBuild origin: aWeapon [
	^ anEvent source == aWeapon
		and: [ anEvent hitEnemy and: [ aBuild includesEquippedWeapon: aWeapon ] ]
]

{ #category : 'private' }
CGTGPlagueOfTheOutcastsRule >> activeHitsOn: anEnemy in: previous at: aTime [
	previous ifNil: [ ^ #() ].
	^ (previous at: anEnemy ifAbsent: [ #() ])
		select: [ :hit | hit time + 10 > aTime ]
]

{ #category : 'gameplay' }
CGTGPlagueOfTheOutcastsRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| updates |
	updates := self
			updatesFor: anEvent
			current: (aBuild ruleStateFor: self origin: aWeapon)
			in: aBuild
			origin: aWeapon.
	^ updates
		collect: [ :entry | 
			CGGameplayEffect
				kind: #setPlagueDamage
				target: entry key
				value: (CGTGPlagueDamage hits: entry value startingAt: anEvent time)
				confirms: #plagueDamageSet ]
]

{ #category : 'gameplay' }
CGTGPlagueOfTheOutcastsRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aWeapon [
	| updates next time |
	updates := self
			updatesFor: anEvent
			current: previous
			in: aBuild
			origin: aWeapon.
	(updates isEmpty and: [ previous isNil or: [ anEvent kind ~~ #encounterTick ] ])
		ifTrue: [ ^ previous ].
	time := anEvent time.
	next := IdentityDictionary new.
	previous
		ifNotNil: [ previous
				keysAndValuesDo: [ :enemy :hits | 
					| active |
					active := hits select: [ :hit | hit time + 10 > time ].
					active ifNotEmpty: [ next at: enemy put: active ] ] ].
	updates
		do: [ :entry | 
			entry value
				ifEmpty: [ next removeKey: entry key ifAbsent: [  ] ]
				ifNotEmpty: [ next at: entry key put: entry value ] ].
	^ next ifEmpty: [ nil ] ifNotEmpty: [ next ]
]

{ #category : 'testing' }
CGTGPlagueOfTheOutcastsRule >> receivesEventsWhileUnequipped [
	^ true
]

{ #category : 'private' }
CGTGPlagueOfTheOutcastsRule >> transfer: activeHits previously: before from: defeated on: anEvent current: previous [
	| updates neighbours recipientHits transferCount recipient |
	activeHits ifEmpty: [ ^ #() ].
	updates := OrderedCollection new.
	before ifNotEmpty: [ updates add: defeated -> #() ].
	neighbours := (anEvent nearbyEnemiesOf: defeated) ifNil: [ ^ updates ].
	neighbours
		detect: [ :entry | entry key ~~ defeated and: [ entry value <= 25 ] ]
		ifFound: [ :entry | 
			recipient := entry key.
			recipientHits := self
					activeHitsOn: recipient
					in: previous
					at: anEvent time.
			transferCount := activeHits size min: 50 - recipientHits size.
			transferCount > 0
				ifTrue: [ updates add: recipient -> (recipientHits , (activeHits first: transferCount)) ] ].
	^ updates
]

{ #category : 'private' }
CGTGPlagueOfTheOutcastsRule >> updatesFor: anEvent current: previous in: aBuild origin: aWeapon [
	| time target before after isHit |
	target := anEvent defeatedEnemy.
	isHit := self
			acceptsHit: anEvent
			in: aBuild
			origin: aWeapon.
	(target isNil and: [ isHit not ]) ifTrue: [ ^ #() ].
	time := anEvent time.
	target := target ifNil: [ anEvent target ].
	before := self
			activeHitsOn: target
			in: previous
			at: time.
	after := before.
	(isHit and: [ before size < 50 ])
		ifTrue: [ (anEvent factAt: #weaponDamage)
				ifNil: [ self error: 'Pestilence requires confirmed Weapon Damage' ].
			after := before copyWith: anEvent ].
	anEvent defeatedEnemy
		ifNotNil: [ ^ self
				transfer: after
				previously: before
				from: target
				on: anEvent
				current: previous ].
	after == before ifTrue: [ ^ #() ].
	^ {target -> after}
]
