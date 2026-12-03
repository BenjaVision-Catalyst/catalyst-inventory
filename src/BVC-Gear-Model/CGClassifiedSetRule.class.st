Class {
	#name : 'CGClassifiedSetRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'encounter state' }
CGClassifiedSetRule >> encounterStateOwnerIn: aBuild origin: anActivation [
	^ anActivation itemSet
]
