Class {
	#name : 'CGGadgetDamageDealtEvent',
	#superclass : 'CGDamageAppliedEvent',
	#instVars : [
		'armor',
		'bonusArmor',
		'allyDistances'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGGadgetDamageDealtEvent class >> confirmedDamage: aMagnitude to: anEnemy from: aGadget defeated: isDefeated wearerArmor: snapshot bonusArmor: bonus allies: distances at: aTime cause: aCause [
	(aGadget notNil and: [ aGadget item isGadget ])
		ifFalse: [ self error: 'Expected the gadget that dealt the damage' ].
	^ (self
		confirmedDamage: aMagnitude
		to: anEnemy
		from: aGadget
		defeated: isDefeated
		at: aTime
		cause: aCause)
		initializeArmor: snapshot
		bonus: bonus
		allies: distances
]

{ #category : 'accessing' }
CGGadgetDamageDealtEvent >> factAt: aName [
	aName == #wearerArmor ifTrue: [ ^ armor ].
	aName == #wearerBonusArmor ifTrue: [ ^ bonusArmor ].
	aName == #alliedDistances
		ifTrue: [ ^ allyDistances
				ifNotNil: [ allyDistances collect: [ :entry | entry key -> entry value ] ] ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGadgetDamageDealtEvent >> initializeArmor: aSnapshot bonus: bonus allies: distances [
	| actors |
	(aSnapshot class == CGArmorSnapshot and: [ distances isSequenceable ])
		ifFalse: [ self error: 'Expected a wearer armor snapshot and ordered allied distances' ].
	CGAttributeValue validateMagnitude: bonus.
	bonus < 0 ifTrue: [ self error: 'Expected nonnegative confirmed bonus armor' ].
	actors := IdentitySet new.
	allyDistances := distances
			collect: [ :entry | 
				| actor distance |
				actor := entry key.
				distance := entry value.
				CGAttributeValue validateMagnitude: distance.
				(actor notNil
					and: [ actor ~~ aSnapshot wearer
							and: [ (actors includes: actor) not and: [ distance >= 0 ] ] ])
					ifFalse: [ self error: 'Expected distinct allied actors and nonnegative distances' ].
				actors add: actor.
				actor -> distance ].
	armor := aSnapshot.
	bonusArmor := bonus.
	^ self
]
