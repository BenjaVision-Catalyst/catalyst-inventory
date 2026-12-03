Class {
	#name : 'CGTGReturnToSenderRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'increasedInterest',
		'overEngineered'
	],
	#category : 'BVC-Gear-ThatGame-Classified-Refactor',
	#package : 'BVC-Gear-ThatGame-Classified-Refactor'
}

{ #category : 'balance' }
CGTGReturnToSenderRule >> allyRadiusIn: aMode [
	^ aMode == #pvp ifTrue: [ 30 ] ifFalse: [ 45 ]
]

{ #category : 'catalog' }
CGTGReturnToSenderRule >> catalogDependencies [
	^ {increasedInterest.
		overEngineered}
]

{ #category : 'gameplay' }
CGTGReturnToSenderRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| source damage mode fractions radius effects wearer |
	anEvent kind == #damageApplied ifFalse: [ ^ #() ].
	source := anEvent source.
	((aBuild equippedItems identityIncludes: source) and: [ source item isGadget ])
		ifFalse: [ ^ #() ].
	damage := (anEvent factAt: #damage) ifNil: [ ^ #() ].
	damage <= 0 ifTrue: [ ^ #() ].
	mode := aBuild combatModeForEvent: anEvent.
	fractions := self repairFractionsIn: mode origin: anActivation.
	radius := self allyRadiusIn: mode.
	effects := OrderedCollection new.
	wearer := self
			wearerEffectAfter: anEvent
			repairing: damage * fractions first
			in: anActivation.
	wearer ifNotNil: [ effects add: wearer ].
	((anEvent factAt: #alliedDistances) ifNil: [ #() ])
		do: [ :entry | 
			entry value <= radius
				ifTrue: [ effects add: (self repair: entry key by: damage * fractions second) ] ].
	^ effects
]

{ #category : 'initialization' }
CGTGReturnToSenderRule >> increasedInterest: chestTalent overEngineered: backpackTalent [
	self requireCatalogDraft.
	increasedInterest := chestTalent.
	overEngineered := backpackTalent
]

{ #category : 'gameplay' }
CGTGReturnToSenderRule >> repair: anActor by: amount [
	^ CGGameplayEffect
		kind: #repairArmor
		target: anActor
		value: amount
		confirms: #armorRepaired
]

{ #category : 'balance' }
CGTGReturnToSenderRule >> repairFractionsIn: aMode origin: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: increasedInterest.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ #(0.15 0.20) ] ifFalse: [ #(0.05 0.10) ] ]
		ifFalse: [ upgraded ifTrue: [ #(0.25 0.35) ] ifFalse: [ #(0.10 0.20) ] ]
]

{ #category : 'gameplay' }
CGTGReturnToSenderRule >> wearerEffectAfter: anEvent repairing: points in: anActivation [
	| armor missing available amount |
	armor := (anEvent factAt: #wearerArmor) ifNil: [ ^ nil ].
	missing := armor maximum - armor current.
	missing > 0 ifTrue: [ ^ self repair: armor wearer by: (points min: missing) ].
	(anActivation activeTalents identityIncludes: overEngineered)
		ifFalse: [ ^ nil ].
	available := armor maximum * 0.8 - (anEvent factAt: #wearerBonusArmor).
	amount := points min: available.
	amount <= 0 ifTrue: [ ^ nil ].
	^ CGBonusArmorEffect
		on: armor wearer
		armorFraction: amount / armor maximum
		cappedAt: 0.8
]
