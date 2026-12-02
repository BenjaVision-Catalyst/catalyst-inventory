"
Bounds the running value at a stage declared by the stat rule.
"
Class {
	#name : 'CGStatCap',
	#superclass : 'CFObject',
	#instVars : [
		'stage',
		'minimum',
		'maximum'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGStatCap class >> at: aStage minimum: aMinimum maximum: aMaximum [
	^ self new
		initializeStage: aStage
		minimum: aMinimum
		maximum: aMaximum
]

{ #category : 'evaluation' }
CGStatCap >> applyTo: aValue [
	| bounded |
	bounded := minimum ifNil: [ aValue ] ifNotNil: [ aValue max: minimum ].
	^ maximum ifNil: [ bounded ] ifNotNil: [ bounded min: maximum ]
]

{ #category : 'publishing' }
CGStatCap >> catalogDependencies [
	^ {stage}
]

{ #category : 'initialization' }
CGStatCap >> initializeStage: aStage minimum: aMinimum maximum: aMaximum [
	((#(afterFlat final) includes: aStage)
		or: [ aStage isKindOf: CGCalculationGroup ])
		ifFalse: [ self error: 'A cap stage must be after flat values, after a group, or final' ].
	aMinimum ifNotNil: [ CGAttributeValue validateMagnitude: aMinimum ].
	aMaximum ifNotNil: [ CGAttributeValue validateMagnitude: aMaximum ].
	(aMinimum notNil and: [ aMaximum notNil and: [ aMinimum > aMaximum ] ])
		ifTrue: [ self error: 'The stat minimum exceeds the maximum' ].
	stage := aStage.
	minimum := aMinimum.
	maximum := aMaximum.
	^ self
]

{ #category : 'accessing' }
CGStatCap >> maximum [
	^ maximum
]

{ #category : 'descriptions' }
CGStatCap >> maximumDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #maximum;
		label: 'Maximum';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGStatCap >> minimum [
	^ minimum
]

{ #category : 'descriptions' }
CGStatCap >> minimumDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #minimum;
		label: 'Minimum';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGStatCap >> stage [
	^ stage
]
