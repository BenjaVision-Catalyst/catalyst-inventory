"
Declares the named objects that a source method needs to construct a gameplay rule.
"
Class {
	#name : 'CGGameplayRuleSpec',
	#superclass : 'CFObject',
	#instVars : [
		'references',
		'definition'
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
