"
Provides the shared Total Weapon Damage contribution for equipped Gear rules.
"
Class {
	#name : 'CGTGWeaponDamageGearRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'group'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGWeaponDamageGearRule >> catalogDependencies [
	^ {weaponDamage.
		group}
]

{ #category : 'stat calculation' }
CGTGWeaponDamageGearRule >> damageBonus: aFraction [
	aFraction = 0 ifTrue: [ ^ #() ].
	^ {CGStatContribution
			groupBonus: aFraction
			to: weaponDamage
			group: group
			scope: CGStatScope unrestricted}
]

{ #category : 'configuring' }
CGTGWeaponDamageGearRule >> weaponDamage: anAttribute group: aGroup [
	self requireCatalogDraft.
	weaponDamage := anAttribute.
	group := aGroup
]
