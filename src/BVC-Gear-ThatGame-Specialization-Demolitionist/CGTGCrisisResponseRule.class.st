Class {
	#name : 'CGTGCrisisResponseRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Specialization-Demolitionist',
	#package : 'BVC-Gear-ThatGame-Specialization-Demolitionist'
}

{ #category : 'gameplay' }
CGTGCrisisResponseRule >> effectsFor: anEvent in: aBuild origin: aPerk [
	anEvent kind == #armorDepleted ifFalse: [ ^ #() ].
	^ ((#(primary secondary)
		collect: [ :role | aBuild equippedHandheldInRole: role ])
		select: [ :item | item notNil and: [ item item isWeapon ] ])
		collect: [ :weapon | CGGameplayEffect refillMagazineOf: weapon ]
]
