Class {
	#name : 'CGGadgetDetonatedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'effectiveTier',
		'allies',
		'premadeParty'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGadgetDetonatedEvent class >> confirmedFrom: aGadget wearer: aWearer effectiveTier: aTier allies: someAllies premadeParty: isPremade at: aTime [
	| recipients |
	self validateGadgetTier: aTier.
	recipients := someAllies asArray copy.
	(aGadget notNil and: [ aGadget item isGadget and: [ aWearer notNil ] ])
		ifFalse: [ self error: 'Expected the carried gadget that detonated and its wearer' ].
	((isPremade == true or: [ isPremade == false ])
		and: [ (recipients noneSatisfy: [ :actor | actor isNil or: [ actor == aWearer ] ])
				and: [ recipients asIdentitySet size = recipients size ] ])
		ifFalse: [ self error: 'Expected distinct allies and a premade party flag' ].
	^ (self
		confirmed: #gadgetDetonated
		source: aGadget
		target: aWearer
		at: aTime)
		initializeEffectiveTier: aTier
		allies: recipients
		premadeParty: isPremade
]

{ #category : 'accessing' }
CGGadgetDetonatedEvent >> factAt: aName [
	aName == #gadgetTier ifTrue: [ ^ effectiveTier ].
	aName == #allies ifTrue: [ ^ allies copy ].
	aName == #premadeParty ifTrue: [ ^ premadeParty ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGadgetDetonatedEvent >> initializeEffectiveTier: aTier allies: someAllies premadeParty: isPremade [
	effectiveTier := aTier.
	allies := someAllies.
	premadeParty := isPremade
]
