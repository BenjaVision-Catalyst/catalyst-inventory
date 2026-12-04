"
Arms a status damage and duration bonus after a confirmed headshot.
"
Class {
	#name : 'CGTGPerpetuationRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'bonus',
		'cooldown'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'configuration' }
CGTGPerpetuationRule >> bonus: aBonus cooldown: aDuration [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aBonus.
	CGAttributeValue validateMagnitude: aDuration.
	(aBonus >= 0 and: [ aDuration > 0 ])
		ifFalse: [ self error: 'Expected a nonnegative bonus and a positive cooldown' ].
	bonus := aBonus.
	cooldown := aDuration
]

{ #category : 'evaluation' }
CGTGPerpetuationRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| state |
	(self isStatusApplication: anEvent) ifFalse: [ ^ #() ].
	state := aBuild ruleStateFor: self origin: aWeapon.
	(state notNil and: [ state value ]) ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #modifyStatusApplication
			target: anEvent confirmationTarget
			value: 1 + bonus}
]

{ #category : 'testing' }
CGTGPerpetuationRule >> isStatusApplication: anEvent [
	^ anEvent kind == #statusApplied
		and: [ (anEvent factAt: #status) notNil or: [ anEvent cause notNil ] ]
]

{ #category : 'encounter state' }
CGTGPerpetuationRule >> nextStateAfter: anEvent state: previousState origin: aWeapon [
	| readyAt |
	readyAt := previousState ifNotNil: [ :presentValue | presentValue key ].
	(self isStatusApplication: anEvent)
		ifTrue: [ ^ readyAt ifNotNil: [ readyAt -> false ] ].
	(anEvent kind == #weaponHit
		and: [ anEvent source == aWeapon
				and: [ anEvent target notNil and: [ (anEvent factAt: #headshot) == true ] ] ])
		ifFalse: [ ^ previousState ].
	(previousState notNil
		and: [ previousState value or: [ anEvent time < readyAt ] ])
		ifTrue: [ ^ previousState ].
	^ anEvent time + cooldown -> true
]
