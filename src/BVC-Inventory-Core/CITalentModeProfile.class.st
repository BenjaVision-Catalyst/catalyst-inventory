Class {
	#name : 'CITalentModeProfile',
	#superclass : 'Object',
	#instVars : [
		'status',
		'parameters',
		'sources'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CITalentModeProfile class >> status: aStatus parameters: overrides sources: workbookCells [
	^ self new
		initializeStatus: aStatus
		parameters: overrides
		sources: workbookCells
]

{ #category : 'initialization' }
CITalentModeProfile >> initializeStatus: aStatus parameters: overrides sources: workbookCells [
	(#(documented conflicting unspecified) includes: aStatus)
		ifFalse: [ self error: 'Unknown talent mode status' ].
	status := aStatus.
	parameters := overrides copy.
	sources := workbookCells collect: [ :value | value ifNotNil: #copy ].
	^ self
]

{ #category : 'accessing' }
CITalentModeProfile >> isResolved [
	^ status = #documented
]

{ #category : 'accessing' }
CITalentModeProfile >> parameters [
	^ parameters copy
]

{ #category : 'descriptions' }
CITalentModeProfile >> parametersDescription [
	<magritteDescription>
	^ MAMemoDescription new
		accessor: (MAPluggableAccessor
				read: [ :model | 
					| values |
					values := model parameters.
					String cr
						join: (values keys sorted
								collect: [ :key | key asString , ' = ' , (values at: key) printString ]) ]
				write: nil);
		label: 'Parameters';
		beReadOnly;
		priority: 85;
		yourself
]

{ #category : 'accessing' }
CITalentModeProfile >> sourceText [
	^ String cr
		join: (sources keys sorted
				collect: [ :key | (sources at: key) ifNil: [ key ] ifNotNil: [ :value | key , ' · ' , value ] ])
]

{ #category : 'descriptions' }
CITalentModeProfile >> sourceTextDescription [
	<magritteDescription>
	^ MAMemoDescription new
		accessor: #sourceText;
		label: 'Sources';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CITalentModeProfile >> sources [
	^ sources collect: [ :value | value ifNotNil: #copy ]
]

{ #category : 'accessing' }
CITalentModeProfile >> status [
	^ status
]

{ #category : 'accessing' }
CITalentModeProfile >> statusLabel [
	^ status asString
]

{ #category : 'descriptions' }
CITalentModeProfile >> statusLabelDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #statusLabel;
		label: 'Status';
		priority: 10;
		beReadOnly;
		yourself
]
