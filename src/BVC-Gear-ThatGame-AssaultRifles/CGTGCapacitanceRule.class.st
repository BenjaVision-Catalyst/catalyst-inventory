"
Contributes Capacitor weapon damage from gadget tier and gadget damage from its hit stacks.
"
Class {
	#name : 'CGTGCapacitanceRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'weaponDamageGroup',
		'gadgetDamage',
		'gadgetBonusGroup'
	],
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'catalog' }
CGTGCapacitanceRule >> catalogDependencies [
	^ {weaponDamage.
		weaponDamageGroup.
		gadgetDamage.
		gadgetBonusGroup}
]

{ #category : 'evaluation' }
CGTGCapacitanceRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	^ #()
]

{ #category : 'configuration' }
CGTGCapacitanceRule >> gadgetDamage: attribute group: aGroup [
	self requireCatalogDraft.
	gadgetDamage := attribute.
	gadgetBonusGroup := aGroup
]

{ #category : 'encounter state' }
CGTGCapacitanceRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	| count |
	(anEvent kind == #weaponHit
		and: [ anEvent source == aWeapon and: [ anEvent target notNil ] ])
		ifFalse: [ ^ previous ].
	count := previous ifNil: [ 0 ] ifNotNil: [ previous countAt: anEvent time ].
	^ CGTGCapacitanceStacks count: (count + 1 min: 40) lastHitAt: anEvent time
]

{ #category : 'stats' }
CGTGCapacitanceRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| state count |
	aContext sourceItem == aWeapon
		ifTrue: [ ^ self weaponContributionsFor: aContext ].
	(aBuild includesEquippedGadget: aContext sourceItem) ifFalse: [ ^ #() ].
	(aBuild equipmentSlots notEmpty
		and: [ (aBuild activeHandheldItems identityIncludes: aWeapon) not ])
		ifTrue: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	count := state countAt: aBuild confirmedServerTime.
	count = 0 ifTrue: [ ^ #() ].
	^ {CGStatContribution
			groupBonus: count * 0.015
			to: gadgetDamage
			group: gadgetBonusGroup
			scope: CGStatScope unrestricted}
]

{ #category : 'stats' }
CGTGCapacitanceRule >> weaponContributionsFor: aContext [
	| tier |
	tier := (aContext weaponContext
			ifNotNil: [ :presentValue | presentValue gadgetTier ]) ifNil: [ ^ #() ].
	tier = 0 ifTrue: [ ^ #() ].
	^ {CGStatContribution
			groupBonus: tier * 0.075
			to: weaponDamage
			group: weaponDamageGroup
			scope: CGStatScope equippedItem}
]

{ #category : 'configuration' }
CGTGCapacitanceRule >> weaponDamage: attribute group: aGroup [
	self requireCatalogDraft.
	weaponDamage := attribute.
	weaponDamageGroup := aGroup
]
