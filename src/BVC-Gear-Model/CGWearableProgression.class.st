"
Catalog-authored level curve and armor budget for one wearable type.
"
Class {
	#name : 'CGWearableProgression',
	#superclass : 'CFObject',
	#instVars : [
		'maximumArmor',
		'armorAttribute',
		'minimumFraction',
		'curvature',
		'tierCutoffs'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWearableProgression class >> maximumArmor: anAmount attribute: anAttribute minimumFraction: aFraction curvature: aCurvature tierCutoffs: cutoffs [
	^ self new
		initializeMaximumArmor: anAmount
		attribute: anAttribute
		minimumFraction: aFraction
		curvature: aCurvature
		tierCutoffs: cutoffs
]

{ #category : 'validation' }
CGWearableProgression class >> validateBaseArmorMultiplier: aMultiplier [
	CGAttributeValue validateMagnitude: aMultiplier.
	aMultiplier > 0
		ifFalse: [ self error: 'Expected a positive base armor multiplier' ]
]

{ #category : 'validation' }
CGWearableProgression class >> validateLevel: aLevel [
	CGAttributeValue validateMagnitude: aLevel.
	(aLevel between: 0 and: 1)
		ifFalse: [ self error: 'Expected a normalized gear level from zero to one' ]
]

{ #category : 'accessing' }
CGWearableProgression >> armorAttribute [
	^ armorAttribute
]

{ #category : 'evaluating' }
CGWearableProgression >> baseArmorAt: aLevel [
	^ self baseArmorAt: aLevel multiplier: 1
]

{ #category : 'evaluating' }
CGWearableProgression >> baseArmorAt: aLevel multiplier: aMultiplier [
	| adjustedMaximum growth |
	self class validateLevel: aLevel.
	self class validateBaseArmorMultiplier: aMultiplier.
	adjustedMaximum := maximumArmor * aMultiplier.
	aLevel = 0 ifTrue: [ ^ (adjustedMaximum * minimumFraction) rounded ].
	aLevel = 1 ifTrue: [ ^ adjustedMaximum rounded ].
	growth := 1 - ((1 + (curvature * (1 - aLevel))) ln / (1 + curvature) ln).
	^ (adjustedMaximum * (minimumFraction + ((1 - minimumFraction) * growth)))
		rounded
]

{ #category : 'initialization' }
CGWearableProgression >> initializeMaximumArmor: anAmount attribute: anAttribute minimumFraction: aFraction curvature: aCurvature tierCutoffs: cutoffs [
	(anAmount isInteger and: [ anAmount > 0 ])
		ifFalse: [ self error: 'Expected positive maximum armor' ].
	(anAttribute isKindOf: CGAttribute)
		ifFalse: [ self error: 'Expected the catalog armor attribute' ].
	self class validateLevel: aFraction.
	CGAttributeValue validateMagnitude: aCurvature.
	aCurvature > 0 ifFalse: [ self error: 'Expected positive armor curvature' ].
	cutoffs size = 3 ifFalse: [ self error: 'Expected three tier cutoffs' ].
	cutoffs do: [ :level | self class validateLevel: level ].
	(0 < cutoffs first
		and: [ cutoffs first < cutoffs second
				and: [ cutoffs second < cutoffs third and: [ cutoffs third < 1 ] ] ])
		ifFalse: [ self error: 'Expected strictly increasing tier cutoffs inside the level range' ].
	maximumArmor := anAmount.
	armorAttribute := anAttribute.
	minimumFraction := aFraction.
	curvature := aCurvature.
	tierCutoffs := cutoffs asArray copy.
	^ self
]

{ #category : 'testing' }
CGWearableProgression >> matchesArmorAttribute: anAttribute [
	^ anAttribute == armorAttribute
		or: [ anAttribute label = armorAttribute label
				and: [ anAttribute unit = armorAttribute unit ] ]
]

{ #category : 'evaluating' }
CGWearableProgression >> tierFor: anItem at: aLevel [
	self class validateLevel: aLevel.
	(anItem allowsTier: CGItemTier gearSet) ifTrue: [ ^ CGItemTier gearSet ].
	(anItem allowsTier: CGItemTier exotic) ifTrue: [ ^ CGItemTier exotic ].
	^ CGItemTier progressionTiers
		at: 1 + (tierCutoffs count: [ :cutoff | aLevel >= cutoff ])
]

{ #category : 'accessing' }
CGWearableProgression >> withArmorAttribute: anAttribute [
	^ self class
		maximumArmor: maximumArmor
		attribute: anAttribute
		minimumFraction: minimumFraction
		curvature: curvature
		tierCutoffs: tierCutoffs
]
