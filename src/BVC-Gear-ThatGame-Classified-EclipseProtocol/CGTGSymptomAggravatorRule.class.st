Class {
	#name : 'CGTGSymptomAggravatorRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'damageDealt'
	],
	#category : 'BVC-Gear-ThatGame-Classified-EclipseProtocol',
	#package : 'BVC-Gear-ThatGame-Classified-EclipseProtocol'
}

{ #category : 'catalog support' }
CGTGSymptomAggravatorRule >> catalogDependencies [
	^ {damageDealt}
]

{ #category : 'initialization' }
CGTGSymptomAggravatorRule >> damageDealt: anAttribute [
	damageDealt := anAttribute
]

{ #category : 'gameplay' }
CGTGSymptomAggravatorRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	^ #()
]

{ #category : 'gameplay' }
CGTGSymptomAggravatorRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| affected |
	affected := (aContext targetStatusSet ifNil: [ #() ]) isNotEmpty
			or: [ (aContext weaponContext
					ifNotNil: [ :presentValue | presentValue statusAffected ]) == true ].
	affected ifFalse: [ ^ #() ].
	^ {CGStatContribution
			amplifier: (aContext effectiveCombatMode == #pvp
					ifTrue: [ 1.20 ]
					ifFalse: [ 1.30 ])
			to: damageDealt
			scope: CGStatScope unrestricted}
]
