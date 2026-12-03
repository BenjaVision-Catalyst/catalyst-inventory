Class {
	#name : 'CGTGCrunchTimeRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'gadgetHaste'
	],
	#category : 'BVC-Gear-ThatGame-Specialization-Survivalist',
	#package : 'BVC-Gear-ThatGame-Specialization-Survivalist'
}

{ #category : 'catalog' }
CGTGCrunchTimeRule >> catalogDependencies [
	^ super catalogDependencies , {gadgetHaste}
]

{ #category : 'gameplay' }
CGTGCrunchTimeRule >> effectsFor: anEvent in: aBuild origin: aPerk [
	^ #()
]

{ #category : 'initialization' }
CGTGCrunchTimeRule >> gadgetHaste: anAttribute [
	gadgetHaste := anAttribute
]

{ #category : 'calculating' }
CGTGCrunchTimeRule >> gadgetHasteIn: aBuild [
	^ (aBuild coverObservation
		ifNil: [ false ]
		ifNotNil: [ :observation | (observation factAt: #coverState) == #inCover ])
		ifTrue: [ self hasteInCover ]
		ifFalse: [ 0 ]
]

{ #category : 'calculating' }
CGTGCrunchTimeRule >> hasteInCover [
	^ 0.10
]

{ #category : 'calculating' }
CGTGCrunchTimeRule >> statContributionsFor: aContext in: aBuild origin: aPerk [
	^ {CGStatContribution
			flat: self hasteInCover
			to: gadgetHaste
			scope: CGCoverStatScope unrestricted}
]
