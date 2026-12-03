"
An authored specialization. Equipment requirements refer to this canonical object.
"
Class {
	#name : 'CGSpecialization',
	#superclass : 'CGLabelledCatalogDefinition',
	#instVars : [
		'signatureWeapon'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'validation' }
CGSpecialization class >> validateReference: aSpecialization [
	(aSpecialization respondsTo: #permitsDefinition:)
		ifFalse: [ self error: 'Expected a Gear specialization definition' ]
]

{ #category : 'validation' }
CGSpecialization >> catalogDependencies [
	^ super catalogDependencies
		, (signatureWeapon ifNil: [ #() ] ifNotNil: [ {signatureWeapon} ])
]

{ #category : 'testing' }
CGSpecialization >> permitsDefinition: anItem [
	| required |
	required := anItem requiredSpecialization.
	^ required isNil or: [ required == self ]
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
