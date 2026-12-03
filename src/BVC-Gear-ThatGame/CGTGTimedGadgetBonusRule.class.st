"
Uses a headshot window from a weapon to modify stats for equipped gadgets.
"
Class {
	#name : 'CGTGTimedGadgetBonusRule',
	#superclass : 'CGTGTimedWeaponTalentRule',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'testing' }
CGTGTimedGadgetBonusRule >> acceptsStatContext: aContext in: aBuild origin: aWeapon [
	| gadget |
	gadget := aContext sourceItem ifNil: [ ^ false ].
	^ gadget item isGadget and: [ aBuild equippedItems identityIncludes: gadget ]
]
