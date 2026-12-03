Class {
	#name : 'CGTGPaymentInKindRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'criticalHitDamage'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'private' }
CGTGPaymentInKindRule >> activeStackExpiries: previous at: aTime [
	previous ifNil: [ ^ #() ].
	^ previous select: [ :expiry | expiry > aTime ]
]

{ #category : 'catalog' }
CGTGPaymentInKindRule >> catalogDependencies [
	^ {criticalHitDamage}
]

{ #category : 'private' }
CGTGPaymentInKindRule >> contributionFor: aCount [
	^ CGStatContribution
		flat: aCount / 50
		to: criticalHitDamage
		scope: CGStatScope equippedItem
]

{ #category : 'catalog' }
CGTGPaymentInKindRule >> criticalHitDamage: anAttribute [
	self requireCatalogDraft.
	criticalHitDamage := anAttribute
]

{ #category : 'gameplay' }
CGTGPaymentInKindRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| count wearer |
	anEvent source == aWeapon ifFalse: [ ^ #() ].
	count := (self
			activeStackExpiries: (aBuild ruleStateFor: self origin: aWeapon)
			at: anEvent time) size.
	anEvent kind == #weaponShot
		ifTrue: [ ^ {CGGameplayEffect
					replaceShotStatOf: aWeapon
					with: (self contributionFor: count)} ].
	(anEvent kind == #weaponReloaded
		and: [ count > 0 and: [ (anEvent factAt: #viaParkour) ~~ true ] ])
		ifFalse: [ ^ #() ].
	wearer := (anEvent factAt: #wearer) ifNil: [ aBuild ].
	^ {CGBleedEffect
			on: wearer
			armorDamageFraction: count / 200
			overSeconds: 10}
]

{ #category : 'gameplay' }
CGTGPaymentInKindRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	| active damage |
	anEvent kind == #encounterTick
		ifTrue: [ active := self activeStackExpiries: previous at: anEvent time.
			^ active ifEmpty: [ nil ] ifNotEmpty: [ active ] ].
	(anEvent source == aWeapon and: [ anEvent hitEnemy ]) ifFalse: [ ^ previous ].
	damage := anEvent factAt: #damage.
	(damage isNil or: [ damage = 0 ]) ifTrue: [ ^ previous ].
	active := self activeStackExpiries: previous at: anEvent time.
	active size = 100 ifTrue: [ ^ previous ].
	^ active copyWith: anEvent time + 10
]

{ #category : 'gameplay' }
CGTGPaymentInKindRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| count |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	count := (self
			activeStackExpiries: (aBuild ruleStateFor: self origin: aWeapon)
			at: aBuild confirmedServerTime) size.
	^ count > 0 ifTrue: [ {self contributionFor: count} ] ifFalse: [ #() ]
]
