"
Marks enemies hit with an eligible weapon for increased damage from any source.
"
Class {
	#name : 'CGTGOpportunisticRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'damageTaken',
		'weaponTypes',
		'factor'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGOpportunisticRule >> catalogDependencies [
	^ {damageTaken} , weaponTypes
]

{ #category : 'configuring' }
CGTGOpportunisticRule >> damageTaken: anAttribute weapons: someTypes factor: aFactor [
	self requireCatalogDraft.
	damageTaken := anAttribute.
	weaponTypes := someTypes asArray copy.
	factor := aFactor
]

{ #category : 'gameplay' }
CGTGOpportunisticRule >> effectsFor: anEvent in: aBuild origin: anItem [
	(anEvent hitEnemy
		and: [ (aBuild includesEquippedWeapon: anEvent source)
				and: [ weaponTypes identityIncludes: anEvent source type ] ])
		ifFalse: [ ^ #() ].
	^ {CGReplacingTimedStatEffect
			grant: {CGStatContribution
						amplifier: factor
						to: damageTaken
						scope: CGStatScope unrestricted}
			to: anEvent target
			expiresAt: anEvent time + 5
			replacing: anItem}
]
