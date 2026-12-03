"
Resolves the capped bonus from a confirmed headshot defeat on the next enemy shot.
"
Class {
	#name : 'CGTGHeadhunterRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'pveFraction',
		'pvpFraction'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGHeadhunterRule >> catalogDependencies [
	^ {weaponDamage}
]

{ #category : 'gameplay' }
CGTGHeadhunterRule >> damageFor: anEvent pending: pending in: aBuild [
	| base headshotDamage fraction cap |
	(pending isNil or: [ anEvent shotHitEnemy not ]) ifTrue: [ ^ 0 ].
	(aBuild includesEquippedWeapon: anEvent source) ifFalse: [ ^ 0 ].
	(anEvent time >= pending second or: [ anEvent combatMode ~~ pending third ])
		ifTrue: [ ^ 0 ].
	base := (anEvent factAt: #weaponDamage) ifNil: [ ^ 0 ].
	headshotDamage := (anEvent factAt: #headshotDamage) ifNil: [ ^ 0 ].
	anEvent combatMode == #pvp
		ifTrue: [ fraction := pvpFraction.
			cap := headshotDamage > 1.50 ifTrue: [ 4.5 ] ifFalse: [ 3 ] ]
		ifFalse: [ fraction := pveFraction.
			cap := headshotDamage > 1.50 ifTrue: [ 12.5 ] ifFalse: [ 8 ] ].
	^ pending first * fraction min: base * cap
]

{ #category : 'gameplay' }
CGTGHeadhunterRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| damage |
	damage := self
			headhunterDamageFor: anEvent
			in: aBuild
			origin: aVest.
	damage <= 0 ifTrue: [ ^ #() ].
	^ {CGHeadhunterDamageEffect
			addResolvedShotDamage: damage
			to: anEvent source
			attribute: weaponDamage}
]

{ #category : 'gameplay' }
CGTGHeadhunterRule >> headhunterDamageFor: anEvent in: aBuild origin: aVest [
	^ self
		damageFor: anEvent
		pending: (aBuild ruleStateFor: self origin: aVest)
		in: aBuild
]

{ #category : 'encounter state' }
CGTGHeadhunterRule >> nextStateAfter: anEvent state: pending in: aBuild origin: aVest [
	| damage mode duration |
	(anEvent isWearerHeadshotDefeatIn: aBuild)
		ifTrue: [ damage := anEvent factAt: #damage.
			(damage notNil and: [ damage > 0 ])
				ifTrue: [ mode := anEvent combatMode.
					duration := mode == #pvp ifTrue: [ 8 ] ifFalse: [ 30 ].
					^ {damage.
						anEvent time + duration.
						mode} ] ].
	pending ifNil: [ ^ nil ].
	anEvent time >= pending second ifTrue: [ ^ nil ].
	(self
		damageFor: anEvent
		pending: pending
		in: aBuild) > 0 ifTrue: [ ^ nil ].
	^ pending
]

{ #category : 'configuring' }
CGTGHeadhunterRule >> weaponDamage: anAttribute pveFraction: aPvEFraction pvpFraction: aPvPFraction [
	self requireCatalogDraft.
	weaponDamage := anAttribute.
	pveFraction := aPvEFraction.
	pvpFraction := aPvPFraction
]
