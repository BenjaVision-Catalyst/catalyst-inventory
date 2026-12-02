"
An authored classified set and its piece-count bonuses.
"
Class {
	#name : 'CGClassifiedSet',
	#superclass : 'CGItemSet',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'tiers' }
CGClassifiedSet >> itemTiers [
	^ {CGItemTier gearSet}
]
