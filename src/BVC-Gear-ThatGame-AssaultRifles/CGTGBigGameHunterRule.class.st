"
Resolves The Bighorn’s scoped fire and headshot stacks.
"
Class {
	#name : 'CGTGBigGameHunterRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'headshotDamage'
	],
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'catalog' }
CGTGBigGameHunterRule >> catalogDependencies [
	^ {weaponDamage.
		headshotDamage}
]

{ #category : 'configuration' }
CGTGBigGameHunterRule >> damage: aDamageAttribute headshotDamage: aHeadshotAttribute [
	self requireCatalogDraft.
	weaponDamage := aDamageAttribute.
	headshotDamage := aHeadshotAttribute
]

{ #category : 'evaluation' }
CGTGBigGameHunterRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	anEvent source == aWeapon ifFalse: [ ^ #() ].
	anEvent kind == #weaponScoped
		ifTrue: [ ^ {CGGameplayEffect
					kind: #useFireMode
					target: aWeapon
					value: #semiAutomatic} ].
	anEvent kind == #weaponUnscoped
		ifTrue: [ ^ {CGGameplayEffect
					kind: #clearFireModeOverride
					target: aWeapon
					value: nil} ].
	(anEvent kind == #weaponShot
		and: [ (anEvent factAt: #scopeMagnification) notNil ]) ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			modifyShotDamageOf: aWeapon
			with: (CGStatContribution
					amplifier: 4.5
					to: weaponDamage
					scope: CGStatScope equippedItem)}
]

{ #category : 'encounter state' }
CGTGBigGameHunterRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	(anEvent kind == #weaponHit
		and: [ anEvent source == aWeapon
				and: [ anEvent target notNil and: [ (anEvent factAt: #headshot) == true ] ] ])
		ifFalse: [ ^ previous ].
	^ previous
		ifNil: [ CGTGBighornStacks count: 1 nextDecayAt: nil ]
		ifNotNil: [ previous afterHeadshotAt: anEvent time ]
]

{ #category : 'stats' }
CGTGBigGameHunterRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| stacks count |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	stacks := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	count := stacks countAt: aBuild confirmedServerTime.
	count = 0 ifTrue: [ ^ #() ].
	^ {CGStatContribution
			flat: count * 0.06
			to: headshotDamage
			scope: CGStatScope equippedItem}
]
