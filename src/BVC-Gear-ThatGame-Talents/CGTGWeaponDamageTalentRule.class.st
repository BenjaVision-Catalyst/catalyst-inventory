"
Contributes weapon damage from confirmed or supplied facts about the weapon being evaluated.
"
Class {
	#name : 'CGTGWeaponDamageTalentRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'attribute',
		'magnitude'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'configuring' }
CGTGWeaponDamageTalentRule >> attribute: anAttribute [
	self requireCatalogDraft.
	attribute := anAttribute
]

{ #category : 'catalog' }
CGTGWeaponDamageTalentRule >> catalogDependencies [
	^ {attribute}
]

{ #category : 'stats' }
CGTGWeaponDamageTalentRule >> damageBonusFor: facts [
	^ self subclassResponsibility
]

{ #category : 'stats' }
CGTGWeaponDamageTalentRule >> damageContributionFor: aBonus [
	^ CGStatContribution
		amplifier: 1 + aBonus
		to: attribute
		scope: CGStatScope equippedItem
]

{ #category : 'gameplay' }
CGTGWeaponDamageTalentRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'configuring' }
CGTGWeaponDamageTalentRule >> magnitude: aMagnitude [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aMagnitude.
	magnitude := aMagnitude
]

{ #category : 'stats' }
CGTGWeaponDamageTalentRule >> statContributionsFor: aContext in: aBuild origin: anOrigin [
	| facts bonus |
	aContext sourceItem == anOrigin ifFalse: [ ^ #() ].
	facts := aContext weaponContext ifNil: [ ^ #() ].
	bonus := self damageBonusFor: facts.
	bonus isZero ifTrue: [ ^ #() ].
	^ {self damageContributionFor: bonus}
]
