"
Uses a headshot window from a weapon to modify stats for equipped gadgets.
"
Class {
	#name : 'CGTGTimedGadgetBonusRule',
	#superclass : 'CGTGTimedWeaponTalentRule',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'testing' }
CGTGTimedGadgetBonusRule >> acceptsStatContext: aContext in: aBuild origin: aWeapon [
	^ aBuild includesEquippedGadget: aContext sourceItem
]
