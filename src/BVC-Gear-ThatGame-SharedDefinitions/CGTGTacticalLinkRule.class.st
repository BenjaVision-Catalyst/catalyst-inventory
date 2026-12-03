Class {
	#name : 'CGTGTacticalLinkRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'condition',
		'contributions'
	],
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'catalog' }
CGTGTacticalLinkRule >> catalogDependencies [
	^ super catalogDependencies , contributions
]

{ #category : 'initialization' }
CGTGTacticalLinkRule >> condition: aCondition contributions: someContributions [
	condition := aCondition.
	contributions := someContributions asArray copy
]

{ #category : 'gameplay' }
CGTGTacticalLinkRule >> effectsFor: anEvent in: aBuild origin: aPerk [
	(anEvent kind == #tacticalLinkObserved and: [ self qualifiesOn: anEvent ])
		ifFalse: [ ^ #() ].
	^ {(CGTacticalLinkEffect grant: contributions to: anEvent source)
			combatMode: (aBuild combatModeForEvent: anEvent);
			yourself}
]

{ #category : 'gameplay' }
CGTGTacticalLinkRule >> qualifiesOn: anEvent [
	^ condition
		caseOf: {[ #attackerCloser ]
					-> [ | attackerDistance wearerDistance |
						attackerDistance := anEvent factAt: #attackerDistance.
						wearerDistance := anEvent factAt: #wearerDistance.
						(attackerDistance notNil and: [ wearerDistance notNil ])
							and: [ attackerDistance < wearerDistance ] ].
				[ #statusAffected ] -> [ (anEvent factAt: #targetStatusAffected) == true ].
				[ #outOfCover ] -> [ (anEvent factAt: #targetOutOfCover) == true ].
				[ #nearWearer ]
					-> [ (anEvent factAt: #wearerDistance)
							ifNil: [ false ]
							ifNotNil: [ :distance | distance <= 10 ] ]}
]
