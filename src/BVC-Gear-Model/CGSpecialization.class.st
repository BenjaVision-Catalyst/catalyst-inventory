"
An authored specialization. Equipment requirements refer to this canonical object.
"
Class {
	#name : 'CGSpecialization',
	#superclass : 'CGLabelledCatalogDefinition',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'validation' }
CGSpecialization class >> validateReference: aSpecialization [
	(aSpecialization respondsTo: #permitsDefinition:)
		ifFalse: [ self error: 'Expected a Gear specialization definition' ]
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
