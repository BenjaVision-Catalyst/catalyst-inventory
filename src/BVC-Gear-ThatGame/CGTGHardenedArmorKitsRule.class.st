Class {
	#name : 'CGTGHardenedArmorKitsRule',
	#superclass : 'CGTGArmorKitRule',
	#category : 'BVC-Gear-ThatGame-Gameplay',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay'
}

{ #category : 'gameplay' }
CGTGHardenedArmorKitsRule >> kitEffectsFor: anEvent [
	^ {self instantArmorRepairFor: anEvent source.
		CGBonusArmorEffect
			on: anEvent source
			armorFraction: 0.30
			forSeconds: 10}
]
