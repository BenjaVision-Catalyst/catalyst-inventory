Class {
	#name : 'CGTGFieryResponseRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Specialization-Firewall',
	#package : 'BVC-Gear-ThatGame-Specialization-Firewall'
}

{ #category : 'gameplay' }
CGTGFieryResponseRule >> effectsFor: anEvent in: aBuild origin: aPerk [
	(anEvent kind == #armorDepleted
		and: [ (aBuild combatModeForEvent: anEvent) == #pve ]) ifFalse: [ ^ #() ].
	^ ((anEvent factAt: #nearbyEnemyDistances)
		select: [ :entry | entry value <= 5 ])
		collect: [ :entry | 
			CGGameplayEffect
				kind: #applyStatus
				target: entry key
				value: #burn
				confirms: #statusApplied ]
]
