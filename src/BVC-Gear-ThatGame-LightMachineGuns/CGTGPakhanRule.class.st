"
Increases the size of Pakhan’s next magazine on a confirmed load.
"
Class {
	#name : 'CGTGPakhanRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'magazineCapacityStat'
	],
	#category : 'BVC-Gear-ThatGame-LightMachineGuns',
	#package : 'BVC-Gear-ThatGame-LightMachineGuns'
}

{ #category : 'catalog' }
CGTGPakhanRule >> catalogDependencies [
	^ {magazineCapacityStat}
]

{ #category : 'evaluation' }
CGTGPakhanRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| count attribute base fitted |
	(anEvent source == aWeapon and: [ anEvent isMagazineLoad ]) ifFalse: [ ^ #() ].
	count := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	attribute := magazineCapacityStat attribute.
	base := (aWeapon fixedAttributes
			detect: [ :value | value attribute == attribute ]) magnitude.
	fitted := (aBuild
			calculateStat: magazineCapacityStat
			base: base
			context: (CGStatContext sourceItem: aWeapon recipient: nil)) value.
	^ {CGGameplayEffect
			kind: #setLoadedMagazineCapacity
			target: aWeapon
			value: fitted + (base * 0.75 * count)
			confirms: #loadedMagazineCapacitySet}
]

{ #category : 'configuring' }
CGTGPakhanRule >> magazineCapacityStat: aRule [
	self requireCatalogDraft.
	magazineCapacityStat := aRule
]

{ #category : 'encounter state' }
CGTGPakhanRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	anEvent source == aWeapon ifFalse: [ ^ previous ].
	anEvent isMagazineLoad ifTrue: [ ^ nil ].
	(anEvent isWeaponDefeatFrom: aWeapon)
		ifTrue: [ ^ (previous ifNil: [ 0 ]) + 1 min: 4 ].
	^ previous
]
