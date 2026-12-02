"
A shared calculation group whose percentage bonuses are added before applying its factor.
"
Class {
	#name : 'CGCalculationGroup',
	#superclass : 'CGLabelledCatalogDefinition',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'catalog authoring' }
CGCalculationGroup >> registerInCatalog: aCatalog [
	^ aCatalog registerCalculationGroup: self
]
