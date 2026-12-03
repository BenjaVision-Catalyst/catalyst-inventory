Class {
	#name : 'CGGrenadeStatContext',
	#superclass : 'CGStatContext',
	#instVars : [
		'grenadeTargetCount'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGrenadeStatContext class >> recipient: aRecipient targetCount: count [
	^ (self sourceItem: nil recipient: aRecipient)
		grenadeTargetCount: count;
		yourself
]

{ #category : 'accessing' }
CGGrenadeStatContext >> grenadeTargetCount [
	^ grenadeTargetCount ifNil: [ 0 ]
]

{ #category : 'accessing' }
CGGrenadeStatContext >> grenadeTargetCount: count [
	(count isInteger and: [ count >= 0 ])
		ifFalse: [ self error: 'Expected a nonnegative grenade target count' ].
	grenadeTargetCount := count
]
