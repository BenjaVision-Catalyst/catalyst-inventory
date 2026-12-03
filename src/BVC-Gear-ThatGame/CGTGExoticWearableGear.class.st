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
	^ (self gearNamed: aLabel type: aTypeName)
		comment: 'An Exotic piece of wearable equipment.';
		allowedTiers: {CGItemTier exotic};
		yourself
]
