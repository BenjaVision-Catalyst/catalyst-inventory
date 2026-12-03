Class {
	#name : 'CGTGWeaponExpertiseRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'damageGroup'
	],
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'catalog' }
CGTGWeaponExpertiseRule >> catalogDependencies [
	^ super catalogDependencies
		, {weaponDamage.
				damageGroup}
]

{ #category : 'gameplay' }
CGTGWeaponExpertiseRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	^ #()
]

{ #category : 'calculating' }
CGTGWeaponExpertiseRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| fraction |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	fraction := aWeapon item
			expertiseFractionAtLevel: (aBuild expertiseLevelFor: aWeapon).
	fraction = 0 ifTrue: [ ^ #() ].
	^ {CGStatContribution
			groupBonus: fraction
			to: weaponDamage
			group: damageGroup
			scope: CGStatScope equippedItem}
]

{ #category : 'initialization' }
CGTGWeaponExpertiseRule >> weaponDamage: anAttribute group: aGroup [
	weaponDamage := anAttribute.
	damageGroup := aGroup
]
