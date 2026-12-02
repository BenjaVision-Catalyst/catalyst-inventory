"
The result returned by one scenario action at its scripted server timestamp.
"
Class {
	#name : 'CGGearSimulationStepResult',
	#superclass : 'CFObject',
	#instVars : [
		'time',
		'value'
	],
	#category : 'BVC-Gear-Simulation',
	#package : 'BVC-Gear-Simulation'
}

{ #category : 'instance creation' }
CGGearSimulationStepResult class >> at: aTime value: anObject [
	^ self new initializeAt: aTime value: anObject
]

{ #category : 'initialization' }
CGGearSimulationStepResult >> initializeAt: aTime value: anObject [
	time := aTime.
	value := anObject.
	^ self
]

{ #category : 'accessing' }
CGGearSimulationStepResult >> time [
	^ time
]

{ #category : 'descriptions' }
CGGearSimulationStepResult >> timeDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #time;
		label: 'Server time';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGGearSimulationStepResult >> value [
	^ value
]

{ #category : 'descriptions' }
CGGearSimulationStepResult >> valueDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #value;
		label: 'Action result';
		beReadOnly;
		yourself
]
