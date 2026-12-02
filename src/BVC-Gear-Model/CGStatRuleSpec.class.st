"
Declares the attribute and calculation groups of a stat rule.
"
Class {
	#name : 'CGStatRuleSpec',
	#superclass : 'CFObject',
	#instVars : [
		'attribute',
		'groups',
		'caps'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGStatRuleSpec class >> attribute: anAttributeName groups: someGroupNames caps: someCaps [
	^ self new
		initializeAttribute: anAttributeName
		groups: someGroupNames
		caps: someCaps
]

{ #category : 'accessing' }
CGStatRuleSpec >> attribute [
	^ attribute
]

{ #category : 'accessing' }
CGStatRuleSpec >> caps [
	^ caps
]

{ #category : 'accessing' }
CGStatRuleSpec >> groups [
	^ groups
]

{ #category : 'initialization' }
CGStatRuleSpec >> initializeAttribute: anAttributeName groups: someGroupNames caps: someCaps [
	attribute := anAttributeName.
	groups := someGroupNames asArray copy.
	caps := someCaps asArray copy.
	^ self
]
