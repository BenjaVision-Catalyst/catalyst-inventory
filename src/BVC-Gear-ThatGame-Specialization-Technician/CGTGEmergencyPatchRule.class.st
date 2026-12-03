Class {
	#name : 'CGTGEmergencyPatchRule',
	#superclass : 'CGTGArmorKitRule',
	#category : 'BVC-Gear-ThatGame-Specialization-Technician',
	#package : 'BVC-Gear-ThatGame-Specialization-Technician'
}

{ #category : 'gameplay' }
CGTGEmergencyPatchRule >> kitEffectsFor: anEvent [
	| recipients |
	recipients := {anEvent source}
			, (((anEvent factAt: #friendlyProxyDistances)
					select: [ :entry | entry value <= 10 and: [ entry key ~~ anEvent source ] ])
					collect: #key).
	^ recipients
		collect: [ :actor | 
			CGGameplayEffect
				kind: #applyBaseArmorKit
				target: actor
				value: anEvent target
				confirms: #baseArmorKitApplied ]
]
