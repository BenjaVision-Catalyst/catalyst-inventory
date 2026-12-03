"
Restores the authored fraction of armour after a defeat with the originating weapon.
"
Class {
	#name : 'CGTGArmourOnKillRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'armourOnKill'
	],
	#category : 'BVC-Gear-ThatGame-Shotguns',
	#package : 'BVC-Gear-ThatGame-Shotguns'
}

{ #category : 'configuring' }
CGTGArmourOnKillRule >> armourOnKill: anAttribute [
	self requireCatalogDraft.
	armourOnKill := anAttribute
]

{ #category : 'catalog' }
CGTGArmourOnKillRule >> catalogDependencies [
	^ {armourOnKill}
]

{ #category : 'evaluation' }
CGTGArmourOnKillRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| value |
	(anEvent isWeaponDefeatFrom: aWeapon) ifFalse: [ ^ #() ].
	value := aWeapon attributeValues
			detect: [ :each | each attribute == armourOnKill ]
			ifNone: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #restoreArmor
			target: aBuild
			value: value magnitude
			confirms: #armorRestored}
]
