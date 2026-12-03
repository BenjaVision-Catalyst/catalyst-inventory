"
Marks a target after it takes confirmed grenade damage.
"
Class {
	#name : 'CGTGSledgehammerRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'damageBonus',
		'speedReduction'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'configuration' }
CGTGSledgehammerRule >> damageBonus: aBonus speedReduction: aReduction [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aBonus.
	CGAttributeValue validateMagnitude: aReduction.
	(aBonus >= 0 and: [ aReduction between: 0 and: 1 ])
		ifFalse: [ self
				error: 'Expected a nonnegative damage bonus and a speed reduction between zero and one' ].
	damageBonus := aBonus.
	speedReduction := aReduction
]

{ #category : 'evaluation' }
CGTGSledgehammerRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	(anEvent kind == #grenadeDamage
		and: [ anEvent source == aWeapon
				and: [ (anEvent factAt: #damage) ifNil: [ false ] ifNotNil: [ :damage | damage > 0 ] ] ])
		ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #markWithSledgehammer
			target: anEvent target
			value: (CGTGSledgehammerMark
					on: anEvent target
					startingAt: anEvent time
					for: 10
					damageMultiplier: 1 + damageBonus
					speedMultiplier: 1 - speedReduction)}
]
