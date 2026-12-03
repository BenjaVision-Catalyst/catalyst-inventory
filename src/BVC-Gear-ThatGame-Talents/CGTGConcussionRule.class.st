"
Tracks independent headshot and headshot-defeat bonus windows.
"
Class {
	#name : 'CGTGConcussionRule',
	#superclass : 'CGTGWeaponDamageGearRule',
	#instVars : [
		'marksmanRifle',
		'hitBonus'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGConcussionRule >> catalogDependencies [
	^ super catalogDependencies , {marksmanRifle}
]

{ #category : 'gameplay' }
CGTGConcussionRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| hit |
	(self isEquippedHeadshot: anEvent in: aBuild) ifFalse: [ ^ #() ].
	hit := (CGGameplayEffect
			kind: #concussionHitBonusActivated
			target: anItem
			value: hitBonus) initializeDurationSeconds: (self hitDurationFor: anEvent).
	anEvent defeatedEnemy ifNil: [ ^ {hit} ].
	^ {hit.
		(CGGameplayEffect
			kind: #concussionDefeatBonusActivated
			target: anItem
			value: 0.15) initializeDurationSeconds: 10}
]

{ #category : 'encounter state' }
CGTGConcussionRule >> hitDurationFor: anEvent [
	^ anEvent source type == marksmanRifle ifTrue: [ 5 ] ifFalse: [ 1.5 ]
]

{ #category : 'testing' }
CGTGConcussionRule >> isEquippedHeadshot: anEvent in: aBuild [
	^ anEvent hitEnemy
		and: [ anEvent wasHeadshot and: [ aBuild includesEquippedWeapon: anEvent source ] ]
]

{ #category : 'configuring' }
CGTGConcussionRule >> marksmanRifle: aType hitBonus: aFraction [
	self requireCatalogDraft.
	marksmanRifle := aType.
	hitBonus := aFraction
]

{ #category : 'encounter state' }
CGTGConcussionRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anItem [
	| period defeatedUntil |
	(self isEquippedHeadshot: anEvent in: aBuild) ifFalse: [ ^ previous ].
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ nil ].
	defeatedUntil := anEvent defeatedEnemy
			ifNil: [ (self windowFrom: previous during: period) value ]
			ifNotNil: [ anEvent time + 10 ].
	^ period -> (anEvent time + (self hitDurationFor: anEvent) -> defeatedUntil)
]

{ #category : 'stat calculation' }
CGTGConcussionRule >> statContributionsFor: aContext in: aBuild origin: anItem [
	| period window time bonus |
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ #() ].
	window := self
			windowFrom: (aBuild ruleStateFor: self origin: anItem)
			during: period.
	time := aBuild confirmedServerTime.
	bonus := (window key notNil and: [ time < window key ])
			ifTrue: [ hitBonus ]
			ifFalse: [ 0 ].
	(window value notNil and: [ time < window value ])
		ifTrue: [ bonus := bonus + 0.15 ].
	^ self damageBonus: bonus
]

{ #category : 'encounter state' }
CGTGConcussionRule >> windowFrom: previous during: aPeriod [
	^ (previous notNil and: [ previous key == aPeriod ])
		ifTrue: [ previous value ]
		ifFalse: [ nil -> nil ]
]
