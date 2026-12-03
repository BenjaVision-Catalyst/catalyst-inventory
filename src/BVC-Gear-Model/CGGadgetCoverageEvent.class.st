Class {
	#name : 'CGGadgetCoverageEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'wearer',
		'baseTier',
		'allies'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGGadgetCoverageEvent class >> confirmedFor: aGadget wearer: anActor allies: someAllies baseTier: aTier at: aTime [
	(aGadget notNil and: [ aGadget item isGadget ])
		ifFalse: [ self error: 'Expected a confirmed gadget coverage observation' ].
	^ (self
		confirmed: #gadgetCoverageChanged
		source: aGadget
		target: anActor
		at: aTime)
		initializeWearer: anActor
		allies: someAllies
		baseTier: aTier
]

{ #category : 'accessing' }
CGGadgetCoverageEvent >> factAt: aName [
	aName == #alliedActors ifTrue: [ ^ allies copy ].
	aName == #baseGadgetTier ifTrue: [ ^ baseTier ].
	aName == #wearer ifTrue: [ ^ wearer ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGadgetCoverageEvent >> initializeWearer: anActor allies: someAllies baseTier: aTier [
	anActor ifNil: [ self error: 'Expected the wearer of the deployed gadget' ].
	(aTier isInteger and: [ aTier between: 0 and: 6 ])
		ifFalse: [ self error: 'Expected the confirmed base gadget tier from zero through six' ].
	allies := someAllies asArray copy.
	((IdentitySet withAll: allies) size = allies size
		and: [ allies noneSatisfy: [ :ally | ally isNil or: [ ally == anActor ] ] ])
		ifFalse: [ self error: 'Expected distinct allies of the wearer' ].
	wearer := anActor.
	baseTier := aTier.
	^ self
]
