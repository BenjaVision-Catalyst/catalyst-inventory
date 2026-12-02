"
An authored brand set and its piece-count bonuses.
"
Class {
	#name : 'CGBrandSet',
	#superclass : 'CGItemSet',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'tiers' }
CGBrandSet >> itemTiers [
	^ CGItemTier progressionTiers
]
