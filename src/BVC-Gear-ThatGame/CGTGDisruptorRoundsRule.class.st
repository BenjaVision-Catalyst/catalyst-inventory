Class {
	#name : 'CGTGDisruptorRoundsRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'testing' }
CGTGDisruptorRoundsRule >> acceptsHit: anEvent in: aBuild origin: aWeapon [
	^ anEvent source == aWeapon
		and: [ anEvent hitEnemy and: [ aBuild includesEquippedWeapon: aWeapon ] ]
]

{ #category : 'gameplay' }
CGTGDisruptorRoundsRule >> dischargeFrom: aState on: anEvent [
	| statuses marked affected excluded |
	statuses := aState charge <= 10
			ifTrue: [ #(pulse) ]
			ifFalse: [ aState charge <= 25
					ifTrue: [ #(pulse disrupt) ]
					ifFalse: [ #(pulse disrupt disorient) ] ].
	marked := aState markedEnemies.
	affected := OrderedCollection newFrom: marked.
	aState charge = 50
		ifTrue: [ marked
				do: [ :enemy | 
					| neighbours |
					neighbours := (anEvent nearbyEnemiesOf: enemy)
							ifNil: [ self error: 'A full Disruptor charge needs distances for every marked enemy' ].
					neighbours
						do: [ :entry | 
							(entry value <= 10 and: [ (affected identityIncludes: entry key) not ])
								ifTrue: [ affected add: entry key ] ] ] ].
	excluded := anEvent defeatedEnemy.
	^ affected
		flatCollect: [ :enemy | 
			enemy == excluded
				ifTrue: [ #() ]
				ifFalse: [ statuses
						collect: [ :status | 
							CGGameplayEffect
								applyStatus: status
								to: enemy
								forSeconds: 5 ] ] ]
]

{ #category : 'testing' }
CGTGDisruptorRoundsRule >> dischargesOn: anEvent after: aState [
	aState charge = 0 ifTrue: [ ^ false ].
	anEvent kind == #gadgetDeployed ifTrue: [ ^ anEvent source type isShield not ].
	^ (aState markOn: anEvent defeatedEnemy) notNil
]

{ #category : 'gameplay' }
CGTGDisruptorRoundsRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| previous isHit |
	previous := aBuild ruleStateFor: self origin: aWeapon.
	isHit := self
			acceptsHit: anEvent
			in: aBuild
			origin: aWeapon.
	(previous notNil and: [ self dischargesOn: anEvent after: previous ])
		ifTrue: [ ^ self
				dischargeFrom: (isHit ifTrue: [ previous marking: anEvent ] ifFalse: [ previous ])
				on: anEvent ].
	(isHit and: [ anEvent defeatedEnemy isNil ]) ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #markDisruptedEnemy
			target: anEvent target
			value: anEvent
			confirms: #disruptorMarkExpired}
]

{ #category : 'testing' }
CGTGDisruptorRoundsRule >> expiringMarkFrom: anEvent state: aState origin: aWeapon [
	| enemy mark cause |
	anEvent kind == #disruptorMarkExpired ifFalse: [ ^ nil ].
	enemy := anEvent confirmationTarget.
	mark := aState markOn: enemy.
	mark ifNil: [ ^ nil ].
	cause := anEvent cause.
	cause ifNil: [ ^ anEvent target == aWeapon ifTrue: [ enemy ] ifFalse: [ nil ] ].
	^ (cause origin == aWeapon and: [ cause value == mark ])
		ifTrue: [ enemy ]
		ifFalse: [ nil ]
]

{ #category : 'gameplay' }
CGTGDisruptorRoundsRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aWeapon [
	| defeated expiring discharges marked updated |
	defeated := anEvent defeatedEnemy.
	marked := previous.
	(self
		acceptsHit: anEvent
		in: aBuild
		origin: aWeapon)
		ifTrue: [ marked := (previous ifNil: [ CGTGDisruptorRoundsState empty ])
					marking: anEvent.
			defeated ifNil: [ ^ marked ] ].
	marked ifNil: [ ^ nil ].
	expiring := self
			expiringMarkFrom: anEvent
			state: marked
			origin: aWeapon.
	discharges := previous notNil
			and: [ self dischargesOn: anEvent after: previous ].
	(expiring isNil
		and: [ discharges not and: [ (marked markOn: defeated) isNil ] ])
		ifTrue: [ ^ marked ].
	updated := marked
			afterRemoving: (defeated ifNil: [ expiring ])
			discharging: discharges.
	^ updated isEmpty ifFalse: [ updated ]
]

{ #category : 'testing' }
CGTGDisruptorRoundsRule >> receivesEventsWhileUnequipped [
	^ true
]
