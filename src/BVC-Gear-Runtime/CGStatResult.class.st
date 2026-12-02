"
The resolved stat value and exact contributions used in its calculation.
"
Class {
	#name : 'CGStatResult',
	#superclass : 'CFObject',
	#instVars : [
		'statRule',
		'context',
		'baseValue',
		'value',
		'contributions'
	],
	#category : 'BVC-Gear-Runtime',
	#package : 'BVC-Gear-Runtime'
}

{ #category : 'instance creation' }
CGStatResult class >> rule: aRule context: aContext base: aBase value: aValue contributions: someContributions [
	^ self new
		initializeRule: aRule
		context: aContext
		base: aBase
		value: aValue
		contributions: someContributions
]

{ #category : 'accessing' }
CGStatResult >> baseValue [
	^ baseValue
]

{ #category : 'descriptions' }
CGStatResult >> baseValueDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #baseValue;
		label: 'Base value';
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGStatResult >> context [
	^ context
]

{ #category : 'descriptions' }
CGStatResult >> contextDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #context;
		label: 'Context';
		classes: {CGStatContext};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGStatResult >> contributions [
	^ contributions copy
]

{ #category : 'descriptions' }
CGStatResult >> contributionsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #contributions;
		label: 'Applied contributions';
		classes: {CGStatContribution};
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CGStatResult >> initializeRule: aRule context: aContext base: aBase value: aValue contributions: someContributions [
	statRule := aRule.
	context := aContext.
	baseValue := aBase.
	value := aValue.
	contributions := someContributions asArray copy.
	^ self
]

{ #category : 'accessing' }
CGStatResult >> statRule [
	^ statRule
]

{ #category : 'descriptions' }
CGStatResult >> statRuleDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #statRule;
		label: 'Stat rule';
		classes: {CGStatRule};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGStatResult >> value [
	^ value
]

{ #category : 'descriptions' }
CGStatResult >> valueDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #value;
		label: 'Resolved value';
		priority: 40;
		beReadOnly;
		yourself
]
