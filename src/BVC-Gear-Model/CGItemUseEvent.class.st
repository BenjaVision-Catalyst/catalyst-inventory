"
Confirmed use of a carried item, with an amount in the units defined for its type's proficiency target.
"
Class {
	#name : 'CGItemUseEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'amount'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGItemUseEvent class >> confirmedFor: anItem amount: anAmount at: aTime [
	^ self
		confirmedFor: anItem
		amount: anAmount
		at: aTime
		cause: nil
]

{ #category : 'instance creation' }
CGItemUseEvent class >> confirmedFor: anItem amount: anAmount at: aTime cause: anEffect [
	^ self new
		initializeItem: anItem
		amount: anAmount
		at: aTime
		cause: anEffect
]

{ #category : 'initialization' }
CGItemUseEvent >> initializeItem: anItem amount: anAmount at: aTime cause: anEffect [
	CGAttributeValue validateMagnitude: anAmount.
	anAmount > 0
		ifFalse: [ self error: 'Confirmed use must have a positive amount' ].
	super
		initializeKind: #itemUsed
		source: anItem
		target: nil
		time: aTime
		cause: anEffect.
	amount := anAmount.
	^ self
]

{ #category : 'accessing' }
CGItemUseEvent >> itemUseAmount [
	^ amount
]

{ #category : 'descriptions' }
CGItemUseEvent >> itemUseAmountDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #itemUseAmount;
		label: 'Confirmed use amount';
		beReadOnly;
		yourself
]
