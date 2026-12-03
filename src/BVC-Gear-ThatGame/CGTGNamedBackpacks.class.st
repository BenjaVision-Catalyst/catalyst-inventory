"
Declares named backpacks and their fixed talents.
"
Class {
	#name : 'CGTGNamedBackpacks',
	#superclass : 'CGTGBrandGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> backpackNamed: aLabel brand: aBrand talent: aTalent [
	^ (self pieceNamed: aLabel type: #backpack)
		comment: 'A named brand backpack that always comes with its listed talent.';
		setMembership: aBrand;
		allowedTiers: {CGItemTier highEnd};
		addTalent: aTalent;
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> proxy [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Proxy'
			brand: #palisadeSteelworks
			talent: #perfectlyTamperProof.
	self addArmourCoreTo: piece.
	^ piece
]
