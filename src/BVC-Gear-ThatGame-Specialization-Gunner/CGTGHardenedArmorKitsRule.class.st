Class {
	#name : 'CGTGHardenedArmorKitsRule',
	#superclass : 'CGTGArmorKitRule',
	#category : 'BVC-Gear-ThatGame-Specialization-Gunner',
	#package : 'BVC-Gear-ThatGame-Specialization-Gunner'
}

{ #category : 'gameplay' }
CGTGHardenedArmorKitsRule >> kitEffectsFor: anEvent [
	^ {self instantArmorRepairFor: anEvent source.
		CGBonusArmorEffect
			on: anEvent source
			armorFraction: 0.30
			forSeconds: 10}
]
