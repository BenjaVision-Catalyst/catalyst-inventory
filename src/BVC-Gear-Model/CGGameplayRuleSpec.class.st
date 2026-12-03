"
Declares the named objects that a source method needs to construct a gameplay rule.
"
Class {
	#name : 'CGGameplayRuleSpec',
	#superclass : 'CFObject',
	#instVars : [
		'references',
		'definition',
		'lateReferences',
		'lateConfiguration'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGameplayRuleSpec class >> references: someNames build: aBlock [
	^ self new initializeReferences: someNames build: aBlock
]

{ #category : 'building' }
CGGameplayRuleSpec >> buildUsing: aResolver [
	^ definition valueWithArguments: (aResolver value: references)
]

{ #category : 'initialization' }
CGGameplayRuleSpec >> initializeReferences: someNames build: aBlock [
	references := someNames asArray copy.
	definition := aBlock.
	^ self
]

{ #category : 'building' }
CGGameplayRuleSpec >> link: aRule using: aResolver [
	lateConfiguration
		valueWithArguments: {aRule} , (aResolver value: lateReferences)
]

{ #category : 'authoring' }
CGGameplayRuleSpec >> linking: someNames configure: aBlock [
	lateReferences := someNames asArray copy.
	lateConfiguration := aBlock
]

{ #category : 'building' }
CGGameplayRuleSpec >> needsLinking [
	^ lateConfiguration notNil
]
