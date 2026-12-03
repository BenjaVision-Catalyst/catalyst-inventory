"
Provides shared authoring for Exotic wearable equipment.
"
Class {
	#name : 'CGTGExoticWearableGear',
	#superclass : 'CGTGBrandGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'exotic gear' }
CGTGExoticWearableGear >> exoticNamed: aLabel type: aTypeName [
	^ self markExotic: (self gearNamed: aLabel type: aTypeName)
]

{ #category : 'catalog building' }
CGTGExoticWearableGear >> exoticNamed: aLabel type: aTypeName withModSocket: hasModSocket [
	^ self
		markExotic: (self
				gearNamed: aLabel
				type: aTypeName
				withModSocket: hasModSocket)
]

{ #category : 'catalog building' }
CGTGExoticWearableGear >> markExotic: aPiece [
	^ aPiece
		comment: 'An Exotic piece of wearable equipment.';
		allowedTiers: {CGItemTier exotic};
		yourself
]
