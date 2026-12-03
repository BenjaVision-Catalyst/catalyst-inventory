Class {
	#name : 'CGTGLibertyOrDeathRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'weaponDamageGroup'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'catalog' }
CGTGLibertyOrDeathRule >> catalogDependencies [
	^ {weaponDamage.
		weaponDamageGroup}
]

{ #category : 'private' }
CGTGLibertyOrDeathRule >> contributionFor: aCount [
	^ CGStatContribution
		groupBonus: aCount / 50
		to: weaponDamage
		group: weaponDamageGroup
		scope: CGStatScope equippedItem
]

{ #category : 'gameplay' }
CGTGLibertyOrDeathRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| count shield |
	anEvent source == aWeapon ifFalse: [ ^ #() ].
	count := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ 0 ].
	anEvent kind == #weaponShot
		ifTrue: [ ^ {CGGameplayEffect
					replaceShotStatOf: aWeapon
					with: (self contributionFor: count)} ].
	(count > 0 and: [ anEvent hitEnemy and: [ anEvent wasHeadshot ] ])
		ifFalse: [ ^ #() ].
	shield := (self shieldFor: anEvent in: aBuild) ifNil: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #repairShieldHealthFraction
			target: shield
			value: count * 3 / 100
			confirms: #shieldHealthRepaired}
]

{ #category : 'gameplay' }
CGTGLibertyOrDeathRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	(anEvent source == aWeapon and: [ anEvent hitEnemy ]) ifFalse: [ ^ previous ].
	anEvent wasHeadshot ifTrue: [ ^ nil ].
	^ (previous ifNil: [ 0 ]) + 1 min: 30
]

{ #category : 'private' }
CGTGLibertyOrDeathRule >> shieldFor: anEvent in: aBuild [
	| specified shields |
	specified := anEvent factAt: #shield.
	specified
		ifNotNil: [ (aBuild includesEquippedGadget: specified)
				ifFalse: [ self error: 'The observed Shield is no longer equipped' ].
			^ specified ].
	shields := aBuild equippedItems
			select: [ :item | item item isGadget and: [ item type isShield ] ].
	shields size > 1
		ifTrue: [ self
				error: 'A Liberty repair needs the Shield it affects when several are equipped' ].
	^ shields ifEmpty: [ nil ] ifNotEmpty: [ shields first ]
]

{ #category : 'gameplay' }
CGTGLibertyOrDeathRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| count |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	count := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	^ {self contributionFor: count}
]

{ #category : 'catalog' }
CGTGLibertyOrDeathRule >> weaponDamage: anAttribute group: aGroup [
	self requireCatalogDraft.
	weaponDamage := anAttribute.
	weaponDamageGroup := aGroup.
	^ self
]
