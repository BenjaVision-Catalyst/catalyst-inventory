Class {
	#name : 'CGTGLootSources',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Catalog',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Catalog'
}

{ #category : 'catalog building' }
CGTGLootSources >> sourceNamed: aLabel kind: aKind [
	^ CGLootPool new
		label: aLabel;
		sourceKind: aKind;
		yourself
]
