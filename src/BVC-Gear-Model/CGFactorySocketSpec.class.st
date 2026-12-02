"
Declares a locked factory socket and its named interface and modification.
"
Class {
	#name : 'CGFactorySocketSpec',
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
CGFactorySocketSpec class >> label: aLabel interface: anInterfaceName fixedMod: aModName [
	^ self new
		initializeLabel: aLabel
		interface: anInterfaceName
		fixedMod: aModName
]

{ #category : 'accessing' }
CGFactorySocketSpec >> fixedMod [
	^ fixedMod
]

{ #category : 'initialization' }
CGFactorySocketSpec >> initializeLabel: aLabel interface: anInterfaceName fixedMod: aModName [
	label := aLabel.
	interface := anInterfaceName.
	fixedMod := aModName.
	^ self
]

{ #category : 'accessing' }
CGFactorySocketSpec >> interface [
	^ interface
]

{ #category : 'accessing' }
CGFactorySocketSpec >> label [
	^ label
]
