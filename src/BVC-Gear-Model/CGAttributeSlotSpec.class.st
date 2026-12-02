"
Declares the eligible attributes and hard maximums for one attribute slot.
"
Class {
	#name : 'CGAttributeSlotSpec',
	#superclass : 'CFObject',
	#instVars : [
		'pool',
		'maximums',
		'excludeMajor'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGAttributeSlotSpec class >> attribute: anAttributeName maximum: aMaximum [
	^ self
		pool: nil
		maximums: {anAttributeName -> aMaximum}
		excludingMajor: false
]

{ #category : 'instance creation' }
CGAttributeSlotSpec class >> pool: aPoolName maximums: attributeMaximums excludingMajor: aBoolean [
	^ self new
		initializePool: aPoolName
		maximums: attributeMaximums
		excludingMajor: aBoolean
]

{ #category : 'accessing' }
CGAttributeSlotSpec >> excludeMajor [
	^ excludeMajor
]

{ #category : 'initialization' }
CGAttributeSlotSpec >> initializePool: aPoolName maximums: attributeMaximums excludingMajor: aBoolean [
	pool := aPoolName.
	maximums := attributeMaximums asArray copy.
	excludeMajor := aBoolean.
	^ self
]

{ #category : 'accessing' }
CGAttributeSlotSpec >> maximums [
	^ maximums copy
]

{ #category : 'accessing' }
CGAttributeSlotSpec >> pool [
	^ pool
]
