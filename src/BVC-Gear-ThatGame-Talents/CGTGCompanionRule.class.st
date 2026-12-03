"
Grants one bonus when an eligible ally or gadget is within range.
"
Class {
	#name : 'CGTGCompanionRule',
	#superclass : 'CGTGConditionalWeaponDamageRule',
	#instVars : [
		'radius'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'testing' }
CGTGCompanionRule >> conditionIn: anObservation [
	^ anObservation notNil
		and: [ anObservation hasEligibleCompanionWithin: radius ]
]

{ #category : 'observations' }
CGTGCompanionRule >> observationIn: aBuild [
	^ aBuild proximityObservation
]

{ #category : 'observations' }
CGTGCompanionRule >> observes: anEvent [
	^ anEvent kind == #proximityChanged
]

{ #category : 'configuring' }
CGTGCompanionRule >> radius: metres [
	self requireCatalogDraft.
	radius := metres
]
