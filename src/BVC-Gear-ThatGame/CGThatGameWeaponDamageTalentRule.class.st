"
Contributes weapon damage from confirmed or supplied facts about the weapon being evaluated.
"
Class {
	#name : 'CGThatGameWeaponDamageTalentRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'attribute',
		'magnitude'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'configuring' }
CGThatGameWeaponDamageTalentRule >> attribute: anAttribute [
	self requireCatalogDraft.
	attribute := anAttribute
]

{ #category : 'catalog' }
CGThatGameWeaponDamageTalentRule >> catalogDependencies [
	^ {attribute}
]

{ #category : 'stats' }
CGThatGameWeaponDamageTalentRule >> damageBonusFor: facts [
	^ self subclassResponsibility
]

{ #category : 'stats' }
CGThatGameWeaponDamageTalentRule >> damageContributionFor: aBonus [
	^ CGStatContribution
		amplifier: 1 + aBonus
		to: attribute
		scope: CGStatScope equippedItem
]

{ #category : 'gameplay' }
CGThatGameWeaponDamageTalentRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'configuring' }
CGThatGameWeaponDamageTalentRule >> magnitude: aMagnitude [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aMagnitude.
	magnitude := aMagnitude
]

{ #category : 'stats' }
CGThatGameWeaponDamageTalentRule >> statContributionsFor: aContext in: aBuild origin: anOrigin [
	| facts bonus |
	aContext sourceItem == anOrigin ifFalse: [ ^ #() ].
	facts := aContext weaponContext ifNil: [ ^ #() ].
	bonus := self damageBonusFor: facts.
	bonus isZero ifTrue: [ ^ #() ].
	^ {self damageContributionFor: bonus}
]
