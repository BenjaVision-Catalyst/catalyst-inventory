"
Declares a talent and refers to its rules and related talents by their source names.
"
Class {
	#name : 'CGTalentSpec',
	#superclass : 'CFObject',
	#instVars : [
		'label',
		'scope',
		'gameplayRules',
		'relatedTalents'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'authoring' }
CGTalentSpec >> addGameplayRule: aName [
	gameplayRules add: aName
]

{ #category : 'building' }
CGTalentSpec >> buildTalentIn: aBuilder [
	^ aBuilder buildTalent: self
]

{ #category : 'accessing' }
CGTalentSpec >> gameplayRules [
	^ gameplayRules copy
]

{ #category : 'initialization' }
CGTalentSpec >> initialize [
	super initialize.
	gameplayRules := OrderedCollection new.
	relatedTalents := OrderedCollection new
]

{ #category : 'accessing' }
CGTalentSpec >> label [
	^ label
]

{ #category : 'accessing' }
CGTalentSpec >> label: aValue [
	label := aValue
]

{ #category : 'accessing' }
CGTalentSpec >> relatedTalents [
	^ relatedTalents copy
]

{ #category : 'authoring' }
CGTalentSpec >> relatedTo: aName [
	relatedTalents add: aName
]

{ #category : 'accessing' }
CGTalentSpec >> scope [
	^ scope
]

{ #category : 'accessing' }
CGTalentSpec >> scope: aValue [
	scope := aValue
]
