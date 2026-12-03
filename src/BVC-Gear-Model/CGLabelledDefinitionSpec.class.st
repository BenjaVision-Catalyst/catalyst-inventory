"
The common label and descriptive comment of a source-declared Gear definition.
"
Class {
	#name : 'CGLabelledDefinitionSpec',
	#superclass : 'CFObject',
	#instVars : [
		'label',
		'comment'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGLabelledDefinitionSpec >> comment [
	^ comment
]

{ #category : 'accessing' }
CGLabelledDefinitionSpec >> comment: aText [
	comment := aText
]

{ #category : 'accessing' }
CGLabelledDefinitionSpec >> label [
	^ label
]

{ #category : 'accessing' }
CGLabelledDefinitionSpec >> label: aLabel [
	label := aLabel
]
