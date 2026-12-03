Class {
	#name : 'CGSpecializationSelection',
	#superclass : 'CFObject',
	#instVars : [
		'specialization',
		'perks',
		'confirmedAt'
	],
	#category : 'BVC-Gear-Model-Progression',
	#package : 'BVC-Gear-Model',
	#tag : 'Progression'
}

{ #category : 'instance creation' }
CGSpecializationSelection class >> specialization: aSpecialization perks: chosenPerks [
	^ self new initializeSpecialization: aSpecialization perks: chosenPerks
]

{ #category : 'instance creation' }
CGSpecializationSelection class >> specialization: aSpecialization perks: chosenPerks confirmedAt: aTime [
	^ (self specialization: aSpecialization perks: chosenPerks)
		initializeConfirmedAt: aTime
]

{ #category : 'accessing' }
CGSpecializationSelection >> confirmedAt [
	^ confirmedAt
]

{ #category : 'initialization' }
CGSpecializationSelection >> initializeConfirmedAt: aTime [
	aTime ifNotNil: [ CGGameplayEvent validateTime: aTime ].
	confirmedAt := aTime.
	^ self
]

{ #category : 'initialization' }
CGSpecializationSelection >> initializeSpecialization: aSpecialization perks: chosenPerks [
	| available requested |
	CGSpecialization validateReference: aSpecialization.
	available := aSpecialization perks.
	requested := IdentitySet withAll: chosenPerks.
	(requested allSatisfy: [ :perk | available identityIncludes: perk ])
		ifFalse: [ self error: 'A selected perk belongs to a different specialization or catalog' ].
	requested
		do: [ :perk | 
			(perk prerequisites allSatisfy: [ :required | requested includes: required ])
				ifFalse: [ self error: 'Missing prerequisite for ' , perk label asString ].
			(perk exclusiveWith
				anySatisfy: [ :exclusive | requested includes: exclusive ])
				ifTrue: [ self error: 'Conflicting specialization perks for ' , perk label asString ] ].
	specialization := aSpecialization.
	perks := available select: [ :perk | requested includes: perk ].
	^ self
]

{ #category : 'accessing' }
CGSpecializationSelection >> perks [
	^ perks copy
]

{ #category : 'accessing' }
CGSpecializationSelection >> specialization [
	^ specialization
]
