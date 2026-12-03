Class {
	#name : 'CGTGClassifiedGear',
	#superclass : 'CGTGBrandGear',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'catalog building' }
CGTGClassifiedGear >> classifiedNamed: aLabel configureCore: aBlock [
	| set |
	set := CGItemSetSpec classified
			label: aLabel;
			comment: 'Wear pieces from this classified set to earn its set bonuses.';
			yourself.
	#(#(mask 'Mask') #(chest 'Vest') #(backpack 'Backpack') #(gloves 'Gloves') #(kneepads 'Kneepads'))
		do: [ :slot | 
			| piece |
			piece := self gearNamed: aLabel , ' ' , slot second type: slot first.
			piece withoutTalents.
			aBlock value: piece.
			self addBasicMinorTo: piece excluding: nil.
			set addPiece: piece ].
	^ set
]
