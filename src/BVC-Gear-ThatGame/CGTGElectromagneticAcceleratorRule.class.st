Class {
	#name : 'CGTGElectromagneticAcceleratorRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'catalog' }
CGTGElectromagneticAcceleratorRule >> catalogDependencies [
	^ {weaponDamage}
]

{ #category : 'gameplay' }
CGTGElectromagneticAcceleratorRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| fraction |
	(anEvent kind == #weaponShot and: [ anEvent source == aWeapon ])
		ifFalse: [ ^ #() ].
	(self
		permitsTriggerEdge: (anEvent factAt: #triggerEdge)
		in: aBuild
		origin: aWeapon)
		ifFalse: [ self error: 'Nemesis needs a confirmed charge before a trigger-release shot' ].
	fraction := (anEvent factAt: #chargedDamageFraction)
			ifNil: [ self error: 'Nemesis needs the confirmed charged damage fraction' ].
	^ {CGGameplayEffect
			modifyShotDamageOf: aWeapon
			with: (CGStatContribution
					amplifier: fraction
					to: weaponDamage
					scope: CGStatScope equippedItem)}
]

{ #category : 'gameplay' }
CGTGElectromagneticAcceleratorRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	(anEvent weaponSwap ifNotNil: [ :swap | swap source == aWeapon ]) == true
		ifTrue: [ ^ nil ].
	anEvent source == aWeapon ifFalse: [ ^ previous ].
	anEvent kind == #weaponChargeStarted
		ifTrue: [ ^ previous ifNil: [ anEvent time ] ].
	(#(weaponChargeCancelled weaponReloaded weaponShot) includes: anEvent kind)
		ifTrue: [ ^ nil ].
	^ previous
]

{ #category : 'weapon properties' }
CGTGElectromagneticAcceleratorRule >> permitsTriggerEdge: anEdge in: aBuild origin: aWeapon [
	^ anEdge == #release
		and: [ (aBuild ruleStateFor: self origin: aWeapon) notNil ]
]

{ #category : 'catalog' }
CGTGElectromagneticAcceleratorRule >> weaponDamage: anAttribute [
	self requireCatalogDraft.
	weaponDamage := anAttribute
]
