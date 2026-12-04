"
An authored Gadget definition.
"
Class {
	#name : 'CGGadget',
	#superclass : 'CGItem',
	#instVars : [
		'cooldownDuration',
		'variantLabel',
		'statTracks',
		'cooldownTrack',
		'expertise',
		'overchargeRule',
		'damageAttributes'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGGadget class >> itemTypeClass [
	^ CGGadgetType
]

{ #category : 'publishing' }
CGGadget >> catalogDependencies [
	^ super catalogDependencies , self statTracks , self damageAttributes
		, (expertise ifNil: [ #() ] ifNotNil: [ {expertise} ])
]

{ #category : 'catalog validation' }
CGGadget >> catalogValidationErrors [
	^ self cooldownDuration
		ifNil: [ {'Specify the initial cooldown for gadget ' , self label asString} ]
		ifNotNil: [ #() ]
]

{ #category : 'accessing' }
CGGadget >> cooldownDuration [
	^ cooldownDuration
]

{ #category : 'accessing' }
CGGadget >> cooldownDuration: aDuration [
	self requireCatalogDraft.
	(aDuration isNumber
		and: [ (aDuration isFloat not
				or: [ aDuration isNaN not and: [ aDuration isInfinite not ] ])
				and: [ aDuration > 0 ] ])
		ifFalse: [ self error: 'A gadget cooldown must be a finite, positive duration in seconds' ].
	cooldownDuration := aDuration
]

{ #category : 'cooldowns' }
CGGadget >> cooldownDurationAtTier: aTier additionalHaste: aHaste [
	CGAttributeValue validateMagnitude: aHaste.
	aHaste > -1
		ifFalse: [ self error: 'Gadget haste must be greater than minus one' ].
	^ (cooldownTrack
		ifNotNil: [ cooldownTrack secondsAtTier: aTier additionalHaste: aHaste ])
		ifNil: [ cooldownDuration / (1 + aHaste) ]
]

{ #category : 'descriptions' }
CGGadget >> cooldownDurationDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #cooldownDuration;
		label: 'Cooldown (seconds)';
		yourself
]

{ #category : 'accessing' }
CGGadget >> damageAttributes [
	^ damageAttributes
		ifNil: [ #() ]
		ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'accessing' }
CGGadget >> damageAttributes: someAttributes [
	self requireCatalogDraft.
	damageAttributes := someAttributes asArray copy
]

{ #category : 'accessing' }
CGGadget >> expertise [
	^ expertise
]

{ #category : 'accessing' }
CGGadget >> expertise: anExpertiseRule [
	self requireCatalogDraft.
	expertise := anExpertiseRule
]

{ #category : 'gameplay' }
CGGadget >> gameplayRules [
	^ super gameplayRules
		, (overchargeRule ifNil: [ #() ] ifNotNil: [ {overchargeRule} ])
]

{ #category : 'testing' }
CGGadget >> hasDamageAttributeProfile [
	^ damageAttributes notNil
]

{ #category : 'testing' }
CGGadget >> isGadget [
	^ true
]

{ #category : 'gadget stats' }
CGGadget >> magnitudeOf: aTrack atTier: aTier withFittings: someFittings [
	^ self
		magnitudeOf: aTrack
		atTier: aTier
		withFittings: someFittings
		expertiseLevel: 0
]

{ #category : 'gadget stats' }
CGGadget >> magnitudeOf: aTrack atTier: aTier withFittings: someFittings expertiseLevel: aLevel [
	| base bonus |
	(self statTracks identityIncludes: aTrack)
		ifFalse: [ self error: 'The stat track does not belong to this gadget' ].
	base := aTrack magnitudeAtTier: aTier.
	base ifNil: [ ^ nil ].
	bonus := expertise
			ifNil: [ 0 ]
			ifNotNil: [ expertise statBonusFor: aTrack atLevel: aLevel ].
	someFittings
		do: [ :fitting | 
			fitting modDefinition gameplayRules
				do: [ :rule | 
					bonus := bonus
							+ (rule
									gadgetStatBonusFor: aTrack
									base: base
									fitting: fitting) ] ].
	^ base + bonus
]

{ #category : 'gadget stats' }
CGGadget >> markedHitMultiplierAtLevel: aLevel whenMarked: aBoolean [
	^ expertise
		ifNil: [ 1 ]
		ifNotNil: [ expertise markedHitMultiplierAtLevel: aLevel whenMarked: aBoolean ]
]

{ #category : 'testing' }
CGGadget >> mustUnequipWithSpecialization: aSpecialization [
	^ (self isAvailableWithSpecialization: aSpecialization) not
]

{ #category : 'accessing' }
CGGadget >> overchargeRule: aRule [
	self requireCatalogDraft.
	overchargeRule := aRule
]

{ #category : 'accessing' }
CGGadget >> overchargeRuleAtTier: aTier [
	^ aTier == #overcharge ifTrue: [ overchargeRule ]
]

{ #category : 'accessing' }
CGGadget >> statTrackNamed: aLabel [
	^ self statTracks
		detect: [ :track | track label = aLabel ]
		ifNone: [ self error: 'Unknown gadget stat: ' , aLabel ]
]

{ #category : 'accessing' }
CGGadget >> statTracks [
	^ statTracks ifNil: [ #() ] ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'descriptions' }
CGGadget >> statTracksDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #statTracks;
		label: 'Gadget stats';
		classes: {CGGadgetStatTrack};
		priority: 75;
		beReadOnly;
		yourself
]

{ #category : 'testing' }
CGGadget >> supportsDamageAttribute: anAttribute [
	^ self damageAttributes identityIncludes: anAttribute
]

{ #category : 'accessing' }
CGGadget >> variantLabel [
	^ variantLabel ifNil: [ self label ]
]

{ #category : 'catalog authoring' }
CGGadget >> variantLabel: aLabel tracks: someTracks cooldown: cooldownStat [
	self requireCatalogDraft.
	(someTracks identityIncludes: cooldownStat)
		ifFalse: [ self error: 'The gadget cooldown must be one of its stat tracks' ].
	(someTracks collect: #label) asSet size = someTracks size
		ifFalse: [ self error: 'Duplicate gadget stat labels' ].
	self cooldownDuration: cooldownStat baseMagnitude.
	variantLabel := aLabel.
	statTracks := someTracks asArray copy.
	cooldownTrack := cooldownStat
]
