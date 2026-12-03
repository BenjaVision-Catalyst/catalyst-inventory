Class {
	#name : 'CGTGDoctorHomeRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'gameplay' }
CGTGDoctorHomeRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| defeated state expiry |
	defeated := anEvent defeatedEnemy.
	defeated
		ifNotNil: [ state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
			expiry := state at: defeated ifAbsent: [ ^ #() ].
			^ anEvent time < expiry
				ifTrue: [ {CGPartyArmorRepairPickup at: defeated fraction: 1 / 10} ]
				ifFalse: [ #() ] ].
	(self
		marksWith: anEvent
		in: aBuild
		origin: aWeapon) ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #markDoctorHomeTarget
			target: anEvent target
			value: anEvent time + 5}
]

{ #category : 'testing' }
CGTGDoctorHomeRule >> marksWith: anEvent in: aBuild origin: aWeapon [
	^ anEvent source == aWeapon
		and: [ anEvent shotHitEnemy and: [ aBuild includesEquippedWeapon: aWeapon ] ]
]

{ #category : 'gameplay' }
CGTGDoctorHomeRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aWeapon [
	| marks defeated updated |
	marks := self
			marksWith: anEvent
			in: aBuild
			origin: aWeapon.
	defeated := anEvent defeatedEnemy.
	(marks not
		and: [ previous isNil or: [ defeated isNil and: [ anEvent kind ~~ #encounterTick ] ] ])
		ifTrue: [ ^ previous ].
	updated := IdentityDictionary new.
	previous
		ifNotNil: [ previous
				keysAndValuesDo: [ :enemy :expiry | 
					(enemy ~~ defeated and: [ expiry > anEvent time ])
						ifTrue: [ updated at: enemy put: expiry ] ] ].
	marks ifTrue: [ updated at: anEvent target put: anEvent time + 5 ].
	^ updated ifEmpty: [ nil ] ifNotEmpty: [ updated ]
]

{ #category : 'testing' }
CGTGDoctorHomeRule >> receivesEventsWhileUnequipped [
	^ true
]
