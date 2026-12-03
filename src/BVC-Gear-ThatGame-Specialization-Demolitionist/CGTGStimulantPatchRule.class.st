Class {
	#name : 'CGTGStimulantPatchRule',
	#superclass : 'CGTGArmorKitRule',
	#instVars : [
		'weaponHandling'
	],
	#category : 'BVC-Gear-ThatGame-Specialization-Demolitionist',
	#package : 'BVC-Gear-ThatGame-Specialization-Demolitionist'
}

{ #category : 'catalog' }
CGTGStimulantPatchRule >> catalogDependencies [
	^ super catalogDependencies , {weaponHandling}
]

{ #category : 'gameplay' }
CGTGStimulantPatchRule >> kitEffectsFor: anEvent [
	^ {self instantArmorRepairFor: anEvent source.
		CGTimedStatEffect
			grant: {CGStatContribution
						flat: 0.30
						to: weaponHandling
						scope: CGStatScope unrestricted}
			to: anEvent source
			expiresAt: anEvent time + 15}
]

{ #category : 'initialization' }
CGTGStimulantPatchRule >> weaponHandling: anAttribute [
	weaponHandling := anAttribute
]
