"
An authored specialization. Equipment requirements refer to this canonical object.
"
Class {
	#name : 'CGSpecialization',
	#superclass : 'CGLabelledCatalogDefinition',
	#instVars : [
		'signatureWeapon',
		'perks'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'validation' }
CGSpecialization class >> validateReference: aSpecialization [
	(aSpecialization respondsTo: #permitsDefinition:)
		ifFalse: [ self error: 'Expected a Gear specialization definition' ]
]

{ #category : 'catalog' }
CGSpecialization >> addPerk: aPerk [
	self requireCatalogDraft.
	perks ifNil: [ perks := OrderedCollection new ].
	(perks anySatisfy: [ :each | each label = aPerk label ])
		ifTrue: [ self
				error: 'Duplicate perk in ' , self label asString , ': ' , aPerk label asString ].
	perks add: aPerk
]

{ #category : 'validation' }
CGSpecialization >> catalogDependencies [
	^ super catalogDependencies , self perks
		, (signatureWeapon ifNil: [ #() ] ifNotNil: [ {signatureWeapon} ])
]

{ #category : 'catalog' }
CGSpecialization >> catalogValidationErrors [
	| available errors |
	available := self perks.
	errors := OrderedCollection new.
	available
		do: [ :perk | 
			(perk prerequisites , perk exclusiveWith
				allSatisfy: [ :each | available identityIncludes: each ])
				ifFalse: [ errors
						add: 'Perk refers outside ' , self label asString , ': ' , perk label asString ].
			(perk requiresPerk: perk visited: IdentitySet new)
				ifTrue: [ errors add: 'Cyclic prerequisites for ' , perk label asString ].
			perk reward
				ifNotNil: [ :item | 
					(item requiredSpecialization notNil and: [ item requiredSpecialization ~~ self ])
						ifTrue: [ errors
								add: 'Reward belongs to a different specialization: ' , item label asString ] ] ].
	^ super catalogValidationErrors , errors asArray
]

{ #category : 'accessing' }
CGSpecialization >> perkNamed: aLabel [
	^ self perks
		detect: [ :perk | perk label = aLabel ]
		ifNone: [ self error: 'No specialization perk named ' , aLabel ]
]

{ #category : 'accessing' }
CGSpecialization >> perks [
	^ perks ifNil: [ #() ] ifNotNil: [ :definitions | definitions asArray ]
]

{ #category : 'testing' }
CGSpecialization >> permitsDefinition: anItem [
	| required |
	required := anItem requiredSpecialization.
	^ required isNil or: [ required == self ]
]

{ #category : 'copying' }
CGSpecialization >> postCopy [
	super postCopy.
	perks := perks ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'catalog authoring' }
CGSpecialization >> registerInCatalog: aCatalog [
	^ aCatalog registerSpecialization: self
]

{ #category : 'accessing' }
CGSpecialization >> signatureWeapon [
	^ signatureWeapon
]

{ #category : 'accessing' }
CGSpecialization >> signatureWeapon: aWeapon [
	self requireCatalogDraft.
	(aWeapon notNil
		and: [ (aWeapon isWeapon and: [ aWeapon requiredSpecialization == self ]) not ])
		ifTrue: [ self error: 'Expected a signature weapon that requires this specialization' ].
	signatureWeapon := aWeapon
]
