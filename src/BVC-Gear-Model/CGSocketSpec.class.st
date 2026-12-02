"
Declares a typed item socket with an optional named factory modification.
"
Class {
	#name : 'CGSocketSpec',
	#superclass : 'CFObject',
	#instVars : [
		'label',
		'interface',
		'fixedMod'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGSocketSpec class >> label: aLabel interface: anInterfaceName fixedMod: aModName [
	^ self new
		initializeLabel: aLabel
		interface: anInterfaceName
		fixedMod: aModName
]

{ #category : 'accessing' }
CGSocketSpec >> fixedMod [
	^ fixedMod
]

{ #category : 'initialization' }
CGSocketSpec >> initializeLabel: aLabel interface: anInterfaceName fixedMod: aModName [
	label := aLabel.
	interface := anInterfaceName.
	fixedMod := aModName.
	^ self
]

{ #category : 'accessing' }
CGSocketSpec >> interface [
	^ interface
]

{ #category : 'accessing' }
CGSocketSpec >> label [
	^ label
]
