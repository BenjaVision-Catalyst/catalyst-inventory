Class {
	#name : 'CGTGLootSources',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-LootPools',
	#package : 'BVC-Gear-ThatGame-LootPools'
}

{ #category : 'catalog building' }
CGTGLootSources >> sourceNamed: aLabel kind: aKind [
	^ CGLootPool new
		label: aLabel;
		sourceKind: aKind;
		yourself
]
