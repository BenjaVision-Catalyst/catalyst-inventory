Class {
	#name : 'CGTGTechnomancyRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'bonusArmor'
	],
	#category : 'BVC-Gear-ThatGame-Specialization-Technician',
	#package : 'BVC-Gear-ThatGame-Specialization-Technician'
}

{ #category : 'initialization' }
CGTGTechnomancyRule >> bonusArmor: anAttribute [
	bonusArmor := anAttribute
]

{ #category : 'catalog' }
CGTGTechnomancyRule >> catalogDependencies [
	^ super catalogDependencies , {bonusArmor}
]

{ #category : 'gameplay' }
CGTGTechnomancyRule >> effectsFor: anEvent in: aBuild origin: aPerk [
	^ #()
]

{ #category : 'gameplay' }
CGTGTechnomancyRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aPerk [
	(anEvent kind == #gadgetAimChanged
		and: [ aBuild includesEquippedGadget: anEvent source ])
		ifTrue: [ ^ (anEvent factAt: #aiming)
				ifTrue: [ {aBuild activeSpecializationSelection.
						anEvent source.
						aBuild equipmentPeriodFor: anEvent source} ] ].
	^ previous
]

{ #category : 'calculating' }
CGTGTechnomancyRule >> statContributionsFor: aContext in: aBuild origin: aPerk [
	| aim |
	aim := aBuild ruleStateFor: self origin: aPerk.
	(aim notNil
		and: [ aim first == aBuild activeSpecializationSelection
				and: [ (aBuild includesEquippedGadget: aim second)
						and: [ (aBuild equipmentPeriodFor: aim second) == aim third ] ] ])
		ifFalse: [ ^ #() ].
	^ {CGStatContribution
			flat: 0.15
			to: bonusArmor
			scope: CGStatScope unrestricted}
]
