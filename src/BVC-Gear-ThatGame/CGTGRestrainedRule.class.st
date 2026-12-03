Class {
	#name : 'CGTGRestrainedRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'catalog' }
CGTGRestrainedRule >> catalogDependencies [
	^ {weaponDamage}
]

{ #category : 'gameplay' }
CGTGRestrainedRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| expiry |
	(self isShieldBreak: anEvent in: aBuild)
		ifTrue: [ ^ {CGGameplayEffect
					kind: #restrainedReadyUntil
					target: aWeapon
					value: anEvent time + 20} ].
	(anEvent kind == #weaponShot and: [ anEvent source == aWeapon ])
		ifFalse: [ ^ #() ].
	expiry := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	anEvent time >= expiry ifTrue: [ ^ #() ].
	^ {CGGameplayEffect
			modifyShotDamageOf: aWeapon
			with: (CGStatContribution
					amplifier: 5 / 4
					to: weaponDamage
					scope: CGStatScope equippedItem)}
]

{ #category : 'private' }
CGTGRestrainedRule >> isShieldBreak: anEvent in: aBuild [
	| gadget |
	anEvent kind == #gadgetBroken ifFalse: [ ^ false ].
	gadget := anEvent source.
	^ (aBuild includesEquippedGadget: gadget) and: [ gadget type isShield ]
]

{ #category : 'gameplay' }
CGTGRestrainedRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aWeapon [
	(self isShieldBreak: anEvent in: aBuild) ifTrue: [ ^ anEvent time + 20 ].
	(anEvent kind == #encounterTick
		and: [ previous notNil and: [ anEvent time >= previous ] ]) ifTrue: [ ^ nil ].
	^ previous
]

{ #category : 'catalog' }
CGTGRestrainedRule >> weaponDamage: anAttribute [
	self requireCatalogDraft.
	weaponDamage := anAttribute
]
