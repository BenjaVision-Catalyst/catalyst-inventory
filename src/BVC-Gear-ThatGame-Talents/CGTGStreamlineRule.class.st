"
Grants a weapon-local damage bonus when no equipped gadget is deployed or cooling down.
"
Class {
	#name : 'CGTGStreamlineRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'damageGroup',
		'pveBonus',
		'pvpBonus'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'catalog' }
CGTGStreamlineRule >> catalogDependencies [
	^ {weaponDamage.
		damageGroup}
]

{ #category : 'gameplay' }
CGTGStreamlineRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	^ #()
]

{ #category : 'configuring' }
CGTGStreamlineRule >> pveBonus: aPvEBonus pvpBonus: aPvPBonus [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aPvEBonus.
	CGAttributeValue validateMagnitude: aPvPBonus.
	pveBonus := aPvEBonus.
	pvpBonus := aPvPBonus
]

{ #category : 'stats' }
CGTGStreamlineRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| mode bonus |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	mode := aContext combatMode.
	mode ifNil: [ ^ #() ].
	aBuild hasDeployedOrCoolingGadget ifTrue: [ ^ #() ].
	bonus := mode == #pve ifTrue: [ pveBonus ] ifFalse: [ pvpBonus ].
	^ {CGStatContribution
			groupBonus: bonus
			to: weaponDamage
			group: damageGroup
			scope: CGStatScope equippedItem}
]

{ #category : 'configuring' }
CGTGStreamlineRule >> weaponDamage: anAttribute group: aGroup [
	self requireCatalogDraft.
	weaponDamage := anAttribute.
	damageGroup := aGroup
]
