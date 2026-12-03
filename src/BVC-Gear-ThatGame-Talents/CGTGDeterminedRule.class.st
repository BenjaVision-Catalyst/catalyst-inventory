"
Prepares the next landed enemy shot as a headshot after a headshot defeat.
"
Class {
	#name : 'CGTGDeterminedRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'guaranteesCritical',
		'blocksRetrigger'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGDeterminedRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	(anEvent source == aWeapon and: [ anEvent shotHitEnemy ]) ifFalse: [ ^ #() ].
	(aBuild ruleStateFor: self origin: aWeapon) == true ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: self hitEffectKind
			target: aWeapon
			value: nil
			confirms: #weaponHit}
]

{ #category : 'configuring' }
CGTGDeterminedRule >> guaranteesCritical: guaranteed blocksRetrigger: blocked [
	self requireCatalogDraft.
	((#(true false) includes: guaranteed) and: [ #(true false) includes: blocked ])
		ifFalse: [ self error: 'Determined flags must be Boolean' ].
	guaranteesCritical := guaranteed.
	blocksRetrigger := blocked
]

{ #category : 'gameplay' }
CGTGDeterminedRule >> hitEffectKind [
	^ guaranteesCritical
		ifTrue: [ #forceCriticalHeadshot ]
		ifFalse: [ #forceHeadshot ]
]

{ #category : 'encounter state' }
CGTGDeterminedRule >> nextStateAfter: anEvent state: wasArmed origin: aWeapon [
	| cause |
	anEvent source == aWeapon ifFalse: [ ^ wasArmed ].
	anEvent shotHitEnemy ifTrue: [ ^ nil ].
	((anEvent isWeaponDefeatFrom: aWeapon)
		and: [ (anEvent factAt: #headshot) == true ]) ifFalse: [ ^ wasArmed ].
	cause := anEvent cause.
	(blocksRetrigger
		and: [ wasArmed == true
				or: [ cause notNil and: [ cause rule == self and: [ cause origin == aWeapon ] ] ] ])
		ifTrue: [ ^ wasArmed ].
	^ true
]
