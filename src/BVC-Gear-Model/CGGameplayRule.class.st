"
An authored gameplay rule evaluated in the context of one equipped source.
"
Class {
	#name : 'CGGameplayRule',
	#superclass : 'CGCatalogDefinition',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'validation' }
CGGameplayRule class >> validatedCopyOf: someRules [
	(someRules allSatisfy: [ :rule | rule isKindOf: self ])
		ifFalse: [ self error: 'Expected Gear gameplay rules' ].
	(IdentitySet withAll: someRules) size = someRules size
		ifFalse: [ self error: 'A definition cannot list the same rule twice' ].
	^ someRules asArray copy
]

{ #category : 'gameplay' }
CGGameplayRule >> armorKitReplacementIn: aBuild origin: anOrigin [
	^ nil
]

{ #category : 'evaluation' }
CGGameplayRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ self subclassResponsibility
]

{ #category : 'encounter state' }
CGGameplayRule >> encounterStateKey [
	^ self
]

{ #category : 'encounter state' }
CGGameplayRule >> encounterStateOwnerIn: aBuild origin: anOrigin [
	^ anOrigin
]

{ #category : 'calculating' }
CGGameplayRule >> gadgetHasteIn: aBuild [
	^ 0
]

{ #category : 'gadget stats' }
CGGameplayRule >> gadgetStatBonusFor: aTrack base: aMagnitude fitting: aFitting [
	^ 0
]

{ #category : 'gameplay' }
CGGameplayRule >> grantIn: aBuild origin: anOrigin [
	^ nil
]

{ #category : 'gameplay' }
CGGameplayRule >> headhunterDamageFor: anEvent in: aBuild origin: anOrigin [
	^ nil
]

{ #category : 'evaluation' }
CGGameplayRule >> issuedEffectsFor: anEvent in: aBuild origin: anOrigin [
	^ (self
		effectsFor: anEvent
		in: aBuild
		origin: anOrigin)
		collect: [ :effect | 
			effect
				issuedFrom: anEvent
				origin: anOrigin
				rule: self ]
]

{ #category : 'encounter state' }
CGGameplayRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: anOrigin [
	^ self
		nextStateAfter: anEvent
		state: previousState
		origin: anOrigin
]

{ #category : 'encounter state' }
CGGameplayRule >> nextStateAfter: anEvent state: previousState origin: anOrigin [
	"Answer a replacement state without changing the previous state."

	^ previousState
]

{ #category : 'gameplay' }
CGGameplayRule >> permitsTriggerEdge: anEdge in: aBuild origin: aWeapon [
	^ nil
]

{ #category : 'encounter state' }
CGGameplayRule >> receivesEventsWhileUnequipped [
	^ false
]

{ #category : 'evaluation' }
CGGameplayRule >> statContributionsFor: aContext in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'calculating' }
CGGameplayRule >> statusImmunitiesFor: anActor in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'testing' }
CGGameplayRule >> substitutesForEveryClassifiedSet [
	^ false
]

{ #category : 'gameplay' }
CGGameplayRule >> substitutesPieceFor: aSet in: aBuild origin: anOrigin [
	^ false
]

{ #category : 'testing' }
CGGameplayRule >> triggersOnWeaponSwap [
	^ false
]

{ #category : 'weapon properties' }
CGGameplayRule >> usesMagazine [
	^ true
]
