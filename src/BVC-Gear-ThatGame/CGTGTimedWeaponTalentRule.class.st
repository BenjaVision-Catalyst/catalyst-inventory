"
Applies weapon-local contributions during a confirmed activation window.
"
Class {
	#name : 'CGTGTimedWeaponTalentRule',
	#superclass : 'CGStatModifierRule',
	#instVars : [
		'triggerKind',
		'conditions',
		'durationSeconds'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'configuring' }
CGTGTimedWeaponTalentRule >> conditions: someConditions [
	self requireCatalogDraft.
	conditions := someConditions asArray copy
]

{ #category : 'configuring' }
CGTGTimedWeaponTalentRule >> durationSeconds: seconds [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: seconds.
	seconds <= 0 ifTrue: [ self error: 'A talent duration must be positive' ].
	durationSeconds := seconds
]

{ #category : 'gameplay' }
CGTGTimedWeaponTalentRule >> matchesTrigger: anEvent origin: anOrigin [
	^ anEvent kind == triggerKind
		and: [ anEvent source == anOrigin
				and: [ conditions allSatisfy: [ :condition | condition matches: anEvent ] ] ]
]

{ #category : 'encounter state' }
CGTGTimedWeaponTalentRule >> nextStateAfter: anEvent state: previousState origin: anOrigin [
	(self matchesTrigger: anEvent origin: anOrigin) ifFalse: [ ^ previousState ].
	(previousState notNil and: [ anEvent time < previousState ])
		ifTrue: [ ^ previousState ].
	^ anEvent time + durationSeconds
]

{ #category : 'stats' }
CGTGTimedWeaponTalentRule >> statContributionsFor: aContext in: aBuild origin: anOrigin [
	| expiry |
	aContext sourceItem == anOrigin ifFalse: [ ^ #() ].
	expiry := aBuild ruleStateFor: self origin: anOrigin.
	(expiry notNil and: [ aBuild confirmedServerTime < expiry ]) ifFalse: [ ^ #() ].
	^ self contributions
]

{ #category : 'configuring' }
CGTGTimedWeaponTalentRule >> triggerEvent: aKind [
	self requireCatalogDraft.
	aKind isSymbol
		ifFalse: [ self error: 'A talent trigger needs a symbolic event kind' ].
	triggerKind := aKind
]
