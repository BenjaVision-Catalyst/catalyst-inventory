"
Declares a typed item socket with an optional named factory modification.
"
Class {
	#name : 'CGSocketSpec',
	#superclass : 'CFObject',
	#instVars : [
		'label',
		'interface',
		'fixedMod',
		'valueLimits',
		'allowedMods'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGSocketSpec class >> label: aLabel interface: anInterfaceName [
	^ self
		label: aLabel
		interface: anInterfaceName
		fixedMod: nil
]

{ #category : 'instance creation' }
CGSocketSpec class >> label: aLabel interface: anInterfaceName fixedMod: aModName [
	^ self new
		initializeLabel: aLabel
		interface: anInterfaceName
		fixedMod: aModName
]

{ #category : 'accessing' }
CGSocketSpec >> allowedMods [
	^ allowedMods ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'accessing' }
CGSocketSpec >> allowedMods: someNames [
	allowedMods := someNames asArray copy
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

{ #category : 'value limits' }
CGSocketSpec >> limit: anAttributeName minimum: aMinimum maximum: aMaximum [
	valueLimits ifNil: [ valueLimits := OrderedCollection new ].
	valueLimits
		add: {anAttributeName.
				aMinimum.
				aMaximum}
]

{ #category : 'value limits' }
CGSocketSpec >> valueLimits [
	^ valueLimits ifNil: [ #() ] ifNotNil: [ valueLimits collect: #copy ]
]
