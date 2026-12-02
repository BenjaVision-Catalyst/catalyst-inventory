"
An authoritative compatibility interface shared by sockets and modification types.
"
Class {
	#name : 'CGSocketInterface',
	#superclass : 'CGLabelledCatalogDefinition',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'catalog authoring' }
CGSocketInterface >> registerInCatalog: aCatalog [
	^ aCatalog registerSocketInterface: self
]
