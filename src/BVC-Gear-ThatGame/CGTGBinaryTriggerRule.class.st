Class {
	#name : 'CGTGBinaryTriggerRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'catalog' }
CGTGBinaryTriggerRule >> catalogDependencies [
	^ {weaponDamage}
]

{ #category : 'private' }
CGTGBinaryTriggerRule >> confirmedEdgeFrom: anEvent origin: aWeapon [
	(anEvent kind == #weaponShot and: [ anEvent source == aWeapon ])
		ifFalse: [ ^ nil ].
	^ (anEvent factAt: #triggerEdge)
		ifNil: [ self error: 'Binary Trigger needs the confirmed trigger edge' ]
]

{ #category : 'gameplay' }
CGTGBinaryTriggerRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| edge state |
	edge := (self confirmedEdgeFrom: anEvent origin: aWeapon) ifNil: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	((state acceptsEdge: edge) and: [ state isArmed and: [ anEvent shotHitEnemy ] ])
		ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			modifyShotDamageOf: aWeapon
			with: (CGStatContribution
					amplifier: 6
					to: weaponDamage
					scope: CGStatScope equippedItem).
		CGGameplayEffect
			kind: #weaponExplosion
			target: anEvent target
			value: (CGWeaponExplosion radiusMetres: 7 weaponDamageMultiplier: 5)
			confirms: #weaponExplosionApplied}
]

{ #category : 'private' }
CGTGBinaryTriggerRule >> interruptsPairOf: aWeapon on: anEvent [
	(anEvent weaponSwap ifNotNil: [ :swap | swap source == aWeapon ]) == true
		ifTrue: [ ^ true ].
	^ anEvent source == aWeapon and: [ anEvent kind == #weaponReloaded ]
]

{ #category : 'gameplay' }
CGTGBinaryTriggerRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	| edge state |
	(self interruptsPairOf: aWeapon on: anEvent)
		ifTrue: [ ^ previous ifNotNil: [ previous interruptPair ] ].
	edge := (self confirmedEdgeFrom: anEvent origin: aWeapon) ifNil: [ ^ previous ].
	state := previous ifNil: [ CGTGBinaryTriggerState empty ].
	(state acceptsEdge: edge) ifFalse: [ ^ previous ].
	^ state
		afterEdge: edge
		enemyHit: (anEvent shotHitEnemy ifTrue: [ anEvent target ])
]

{ #category : 'weapon properties' }
CGTGBinaryTriggerRule >> permitsTriggerEdge: anEdge in: aBuild origin: aWeapon [
	^ ((aBuild ruleStateFor: self origin: aWeapon)
		ifNil: [ CGTGBinaryTriggerState empty ]) acceptsEdge: anEdge
]

{ #category : 'catalog' }
CGTGBinaryTriggerRule >> weaponDamage: anAttribute [
	self requireCatalogDraft.
	weaponDamage := anAttribute
]
