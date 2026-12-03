"
Provides the shared stat contributions for team damage bonuses.
"
Class {
	#name : 'CGTGTeamDamageRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'weaponGroup',
		'gadgetDamage',
		'gadgetGroup'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGTeamDamageRule >> catalogDependencies [
	^ {weaponDamage.
		weaponGroup.
		gadgetDamage.
		gadgetGroup}
]

{ #category : 'stat contributions' }
CGTGTeamDamageRule >> damageContributions: aFraction combatMode: aMode [
	| scope |
	scope := CGStatScope sourceType: nil combatMode: aMode.
	^ {CGStatContribution
			groupBonus: aFraction
			to: weaponDamage
			group: weaponGroup
			scope: scope.
		CGStatContribution
			groupBonus: aFraction
			to: gadgetDamage
			group: gadgetGroup
			scope: scope}
]

{ #category : 'configuring' }
CGTGTeamDamageRule >> weaponDamage: aWeaponAttribute group: aWeaponGroup gadgetDamage: aGadgetAttribute group: aGadgetGroup [
	self requireCatalogDraft.
	weaponDamage := aWeaponAttribute.
	weaponGroup := aWeaponGroup.
	gadgetDamage := aGadgetAttribute.
	gadgetGroup := aGadgetGroup
]
