"
Applies and evaluates Strega’s enemy marks.
"
Class {
	#name : 'CGTGUnnerveRule',
	#superclass : 'CGTGWeaponDamageTalentRule',
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'evaluation' }
CGTGUnnerveRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| changes |
	changes := self
			newMarksFor: anEvent
			previous: (aBuild ruleStateFor: self origin: aWeapon)
			origin: aWeapon.
	^ changes
		select: [ :mark | mark value notNil ]
		thenCollect: [ :mark | 
			CGGameplayEffect
				kind: #applyUnnerveMark
				target: mark key
				value: mark value ]
]

{ #category : 'evaluation' }
CGTGUnnerveRule >> newMarksFor: anEvent previous: previous origin: aWeapon [
	| neighbours |
	(anEvent isWeaponDefeatFrom: aWeapon) ifFalse: [ ^ #() ].
	neighbours := (anEvent factAt: #nearbyEnemies) ifNil: [ ^ #() ].
	^ neighbours
		select: [ :entry | entry key ~~ anEvent target and: [ entry value <= 20 ] ]
		thenCollect: [ :entry | 
			| mark count |
			mark := previous ifNotNil: [ previous at: entry key ifAbsent: [ nil ] ].
			count := mark ifNil: [ 0 ] ifNotNil: [ mark countAt: anEvent time ].
			entry key
				-> (count = 5
						ifTrue: [ nil ]
						ifFalse: [ CGTGUnnerveMark count: count + 1 expiresAt: anEvent time + 10 ]) ]
]

{ #category : 'encounter state' }
CGTGUnnerveRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	| changes updated |
	changes := (self
			newMarksFor: anEvent
			previous: previous
			origin: aWeapon) select: [ :mark | mark value notNil ].
	changes ifEmpty: [ ^ previous ].
	updated := IdentityDictionary new.
	previous
		ifNotNil: [ previous
				keysAndValuesDo: [ :enemy :mark | (mark countAt: anEvent time) > 0 ifTrue: [ updated at: enemy put: mark ] ] ].
	changes do: [ :mark | updated at: mark key put: mark value ].
	^ updated
]

{ #category : 'stats' }
CGTGUnnerveRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| target marks mark count |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	target := (aContext weaponContext
			ifNotNil: [ :presentValue | presentValue target ]) ifNil: [ ^ #() ].
	marks := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	mark := marks at: target ifAbsent: [ ^ #() ].
	count := mark countAt: aBuild confirmedServerTime.
	count = 0 ifTrue: [ ^ #() ].
	^ {self damageContributionFor: count * magnitude}
]
