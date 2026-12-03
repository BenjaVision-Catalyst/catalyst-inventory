"
Turns a positive wearable reduction attribute into a negative Threat group contribution.
"
Class {
	#name : 'CGTGThreatReductionRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'reduction',
		'threat',
		'group'
	],
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'publishing' }
CGTGThreatReductionRule >> catalogDependencies [
	^ {reduction.
		threat.
		group}
]

{ #category : 'gameplay' }
CGTGThreatReductionRule >> effectsFor: anEvent in: aBuild origin: anItem [
	^ #()
]

{ #category : 'configuring' }
CGTGThreatReductionRule >> reduction: anAttribute threat: aThreatAttribute group: aGroup [
	self requireCatalogDraft.
	reduction := anAttribute.
	threat := aThreatAttribute.
	group := aGroup
]

{ #category : 'stat calculation' }
CGTGThreatReductionRule >> statContributionsFor: aContext in: aBuild origin: anItem [
	^ (anItem attributeValues select: [ :value | value attribute == reduction ])
		collect: [ :value | 
			CGStatContribution
				groupBonus: value magnitude negated
				to: threat
				group: group
				scope: CGStatScope unrestricted ]
]
