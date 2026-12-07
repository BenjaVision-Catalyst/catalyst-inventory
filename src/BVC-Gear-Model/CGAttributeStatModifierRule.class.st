"
Converts fixed and rolled values of an object's source attribute into explicitly scoped stat contributions. The authored operation defines the meaning of each magnitude: a flat value, a fractional group bonus, or a direct amplifier factor.
"
Class {
	#name : 'CGAttributeStatModifierRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'sourceAttribute',
		'attribute',
		'operation',
		'group',
		'scope'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGAttributeStatModifierRule class >> from: aSourceAttribute to: anAttribute operation: anOperation group: aGroup scope: aScope [
	^ self new
		initializeFrom: aSourceAttribute
		to: anAttribute
		operation: anOperation
		group: aGroup
		scope: aScope
]

{ #category : 'publishing' }
CGAttributeStatModifierRule >> catalogDependencies [
	^ {sourceAttribute.
		attribute.
		group.
		scope}
]

{ #category : 'evaluating' }
CGAttributeStatModifierRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'initialization' }
CGAttributeStatModifierRule >> initializeFrom: aSourceAttribute to: anAttribute operation: anOperation group: aGroup scope: aScope [
	self requireCatalogDraft.
	(aSourceAttribute isKindOf: CGAttribute)
		ifFalse: [ self error: 'Expected a Gear source attribute' ].
	CGStatContribution
		validateAttribute: anAttribute
		operation: anOperation
		group: aGroup
		scope: aScope.
	sourceAttribute := aSourceAttribute.
	attribute := anAttribute.
	operation := anOperation.
	group := aGroup.
	scope := aScope.
	^ self
]

{ #category : 'configuring' }
CGAttributeStatModifierRule >> scope: aScope [
	self requireCatalogDraft.
	CGStatContribution
		validateAttribute: attribute
		operation: operation
		group: group
		scope: aScope.
	scope := aScope
]

{ #category : 'evaluating' }
CGAttributeStatModifierRule >> statContributionsFor: aContext in: aBuild origin: anOrigin [
	| values |
	(anOrigin respondsTo: #attributeValues) ifFalse: [ ^ #() ].
	values := anOrigin attributeValues
			select: [ :value | sourceAttribute hasSameStatIdentityAs: value attribute ].
	^ values
		collect: [ :value | 
			CGStatContribution
				attribute: attribute
				operation: operation
				group: group
				magnitude: value magnitude
				scope: scope ]
]
