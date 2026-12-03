"
Records how much bonus armor the wearer has after a confirmed change.
"
Class {
	#name : 'CGBonusArmorChangedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'amount'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGBonusArmorChangedEvent class >> confirmedFor: aWearer amount: aValue at: aTime [
	CGAttributeValue validateMagnitude: aValue.
	(aWearer notNil and: [ aValue >= 0 ])
		ifFalse: [ self error: 'Expected a wearer and nonnegative bonus armor' ].
	^ (self
		confirmed: #bonusArmorChanged
		source: aWearer
		target: aWearer
		at: aTime) initializeAmount: aValue
]

{ #category : 'facts' }
CGBonusArmorChangedEvent >> factAt: aName [
	aName == #bonusArmor ifTrue: [ ^ amount ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGBonusArmorChangedEvent >> initializeAmount: aValue [
	amount := aValue.
	^ self
]
