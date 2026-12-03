Class {
	#name : 'CGGadgetFieldEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'disrupted',
		'partyDistances'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGGadgetFieldEvent class >> confirmedFor: aGadget disrupted: aBoolean partyDistances: someDistances at: aTime [
	(aGadget notNil
		and: [ aGadget item isGadget and: [ #(true false) includes: aBoolean ] ])
		ifFalse: [ self error: 'Expected the confirmed gadget field and its disruption state' ].
	^ (self
		confirmed: #gadgetFieldObserved
		source: aGadget
		target: nil
		at: aTime) initializeDisrupted: aBoolean partyDistances: someDistances
]

{ #category : 'accessing' }
CGGadgetFieldEvent >> factAt: aName [
	aName == #disrupted ifTrue: [ ^ disrupted ].
	aName == #partyDistances
		ifTrue: [ ^ partyDistances collect: [ :entry | entry key -> entry value ] ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGadgetFieldEvent >> initializeDisrupted: aBoolean partyDistances: someDistances [
	disrupted := aBoolean.
	partyDistances := self snapshotDistances: someDistances.
	^ self
]
