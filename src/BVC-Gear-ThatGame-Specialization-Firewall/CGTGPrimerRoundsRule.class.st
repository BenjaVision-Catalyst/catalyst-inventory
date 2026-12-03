"
Applies a temporary Burn Resistance reduction when Firestarter damages a target.
"
Class {
	#name : 'CGTGPrimerRoundsRule',
	#superclass : 'CGStatModifierRule',
	#category : 'BVC-Gear-ThatGame-Specialization-Firewall',
	#package : 'BVC-Gear-ThatGame-Specialization-Firewall'
}

{ #category : 'evaluation' }
CGTGPrimerRoundsRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	(anEvent kind == #weaponHit
		and: [ anEvent source == aWeapon
				and: [ anEvent target notNil
						and: [ (anEvent factAt: #damage) ifNil: [ false ] ifNotNil: [ :damage | damage > 0 ] ] ] ])
		ifFalse: [ ^ #() ].
	^ {CGTGPrimerRoundsEffect
			grant: self contributions
			to: anEvent target
			expiresAt: anEvent time + 5}
]

{ #category : 'stats' }
CGTGPrimerRoundsRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	^ #()
]
