Class {
	#name : 'CGTGExtracellularMatrixMeshRule',
	#superclass : 'CGTGArmorKitRule',
	#category : 'BVC-Gear-ThatGame-Specialization-Firewall',
	#package : 'BVC-Gear-ThatGame-Specialization-Firewall'
}

{ #category : 'gameplay' }
CGTGExtracellularMatrixMeshRule >> kitEffectsFor: anEvent [
	| wearer |
	wearer := anEvent source.
	^ {self repair: (CGArmorRepair fraction: 2 durationSeconds: 10) for: wearer.
		(CGGameplayEffect
			kind: #restoreHealthFraction
			target: wearer
			value: 2
			confirms: #healthRecoveryStarted) initializeDurationSeconds: 10}
]
