"
Confirms a wearer's selected game grenade kind.
"
Class {
	#name : 'CGGrenadeSelectedEvent',
	#superclass : 'CGGameplayEvent',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGrenadeSelectedEvent class >> confirmedFor: aWearer kind: aGrenadeKind at: aTime [
	(aWearer notNil and: [ aGrenadeKind isSymbol ])
		ifFalse: [ self error: 'Expected a wearer and grenade kind' ].
	^ self
		confirmed: #grenadeSelected
		source: aWearer
		target: aGrenadeKind
		at: aTime
]
