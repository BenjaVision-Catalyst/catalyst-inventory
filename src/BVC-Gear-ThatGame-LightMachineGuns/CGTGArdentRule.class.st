"
Tracks Iron Lung heat and emits Burn on later full-heat hits.
"
Class {
	#name : 'CGTGArdentRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'magazineCapacity'
	],
	#category : 'BVC-Gear-ThatGame-LightMachineGuns',
	#package : 'BVC-Gear-ThatGame-LightMachineGuns'
}

{ #category : 'catalog' }
CGTGArdentRule >> catalogDependencies [
	^ {magazineCapacity}
]

{ #category : 'evaluation' }
CGTGArdentRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| heat |
	(anEvent kind == #weaponShot
		and: [ anEvent source == aWeapon and: [ anEvent shotHitEnemy ] ])
		ifFalse: [ ^ #() ].
	heat := aBuild ruleStateFor: self origin: aWeapon.
	heat = (self heatCapacityOf: aWeapon) ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #applyStatus
			target: anEvent target
			value: #burn
			confirms: #statusApplied}
]

{ #category : 'evaluation' }
CGTGArdentRule >> heatCapacityOf: aWeapon [
	^ (aWeapon fixedAttributes
		detect: [ :value | value attribute == magazineCapacity ]) magnitude / 2
]

{ #category : 'configuring' }
CGTGArdentRule >> magazineCapacity: anAttribute [
	self requireCatalogDraft.
	magazineCapacity := anAttribute
]

{ #category : 'encounter state' }
CGTGArdentRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	| heat |
	(anEvent weaponSwap ifNotNil: [ :swap | swap source == aWeapon ]) == true
		ifTrue: [ ^ nil ].
	anEvent source == aWeapon ifFalse: [ ^ previous ].
	anEvent kind == #weaponReloaded ifTrue: [ ^ nil ].
	heat := previous ifNil: [ 0 ].
	anEvent kind == #weaponShot
		ifTrue: [ ^ heat + 1 min: (self heatCapacityOf: aWeapon) ].
	anEvent kind == #weaponCooled
		ifTrue: [ ^ heat - (anEvent factAt: #heatLost) max: 0 ].
	^ previous
]
