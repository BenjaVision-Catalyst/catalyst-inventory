Class {
	#name : 'CGTGAblativeNanoPlatingRule',
	#superclass : 'CGTGArmorGrantRule',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'private' }
CGTGAblativeNanoPlatingRule >> canGrantOn: anEvent cooldowns: cooldowns [
	| nextAllowed |
	anEvent kind == #armorBroken ifFalse: [ ^ false ].
	nextAllowed := cooldowns at: anEvent target ifAbsent: [ ^ true ].
	^ anEvent time >= nextAllowed
]

{ #category : 'private' }
CGTGAblativeNanoPlatingRule >> cooldownsIn: aBuild for: aVest [
	| state |
	state := aBuild ruleStateFor: self origin: aVest.
	^ (state notNil and: [ state key == (aBuild equipmentPeriodFor: aVest) ])
		ifTrue: [ state value ]
		ifFalse: [ IdentityDictionary new ]
]

{ #category : 'gameplay' }
CGTGAblativeNanoPlatingRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| armor isPvP |
	(self canGrantOn: anEvent cooldowns: (self cooldownsIn: aBuild for: aVest))
		ifFalse: [ ^ #() ].
	armor := (anEvent factAt: #wearerArmor) ifNil: [ ^ #() ].
	isPvP := (aBuild combatModeForEvent: anEvent) == #pvp.
	^ {self
			grantTo: anEvent target
			points: armor maximum * (isPvP ifTrue: [ 0.30 ] ifFalse: [ 0.80 ])
			forSeconds: (isPvP ifTrue: [ 5 ] ifFalse: [ 10 ])}
]

{ #category : 'private' }
CGTGAblativeNanoPlatingRule >> isActiveSignatureDefeat: anEvent in: aBuild [
	| specialization signature source |
	specialization := aBuild activeSpecialization ifNil: [ ^ false ].
	signature := specialization signatureWeapon ifNil: [ ^ false ].
	source := anEvent source.
	^ (anEvent isWeaponDefeatFrom: source)
		and: [ (aBuild includesEquippedWeapon: source) and: [ source item == signature ] ]
]

{ #category : 'gameplay' }
CGTGAblativeNanoPlatingRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aVest [
	| period cooldowns seconds |
	period := (aBuild equipmentPeriodFor: aVest) ifNil: [ ^ nil ].
	(self isActiveSignatureDefeat: anEvent in: aBuild) ifTrue: [ ^ nil ].
	cooldowns := self cooldownsIn: aBuild for: aVest.
	((self canGrantOn: anEvent cooldowns: cooldowns)
		and: [ (anEvent factAt: #wearerArmor) notNil ]) ifFalse: [ ^ previous ].
	seconds := (aBuild combatModeForEvent: anEvent) == #pvp
			ifTrue: [ 30 ]
			ifFalse: [ 45 ].
	^ period
		-> (cooldowns copy
				at: anEvent target put: anEvent time + seconds;
				yourself)
]
