"
Supplies authored stat contributions while its source is equipped and eligible.
"
Class {
	#name : 'CGStatModifierRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'contributions'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGStatModifierRule class >> contributions: someContributions [
	^ self new initializeContributions: someContributions
]

{ #category : 'publishing' }
CGStatModifierRule >> catalogDependencies [
	^ self contributions
]

{ #category : 'accessing' }
CGStatModifierRule >> contributions [
	^ contributions copy
]

{ #category : 'descriptions' }
CGStatModifierRule >> contributionsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #contributions;
		label: 'Stat contributions';
		classes: {CGStatContribution};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'evaluation' }
CGStatModifierRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'initialization' }
CGStatModifierRule >> initializeContributions: someContributions [
	self requireCatalogDraft.
	(someContributions allSatisfy: [ :each | each isKindOf: CGStatContribution ])
		ifFalse: [ self error: 'Expected stat contributions' ].
	contributions := someContributions asArray copy.
	^ self
]

{ #category : 'evaluation' }
CGStatModifierRule >> statContributionsFor: aContext in: aBuild origin: anOrigin [
	^ self contributions
]
