"
An authored Gadget definition.
"
Class {
	#name : 'CGGadget',
	#superclass : 'CGItem',
	#instVars : [
		'cooldownDuration'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGGadget class >> itemTypeClass [
	^ CGGadgetType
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
		and: [ (aDuration isFloat not or: [ aDuration isFinite ]) and: [ aDuration > 0 ] ])
		ifFalse: [ self error: 'A gadget cooldown must be a finite, positive duration in seconds' ].
	cooldownDuration := aDuration
]

{ #category : 'descriptions' }
CGGadget >> cooldownDurationDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #cooldownDuration;
		label: 'Cooldown (seconds)';
		yourself
]

{ #category : 'testing' }
CGGadget >> isGadget [
	^ true
]

{ #category : 'testing' }
CGGadget >> mustUnequipWithSpecialization: aSpecialization [
	^ (self isAvailableWithSpecialization: aSpecialization) not
]
