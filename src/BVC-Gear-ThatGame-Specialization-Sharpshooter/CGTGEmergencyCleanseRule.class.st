Class {
	#name : 'CGTGEmergencyCleanseRule',
	#superclass : 'CGTGArmorKitRule',
	#category : 'BVC-Gear-ThatGame-Specialization-Sharpshooter',
	#package : 'BVC-Gear-ThatGame-Specialization-Sharpshooter'
}

{ #category : 'gameplay' }
CGTGEmergencyCleanseRule >> kitEffectsFor: anEvent [
	| wearer |
	wearer := anEvent source.
	^ {self instantArmorRepairFor: wearer.
		CGGameplayEffect
			kind: #removeStatusEffects
			target: wearer
			value: #all
			confirms: #statusesRemoved.
		(CGGameplayEffect
			kind: #grantStatusResistance
			target: wearer
			value: #(bleed poison burn)
			confirms: #statusResistanceGranted) initializeDurationSeconds: 20}
]
