Class {
	#name : 'CIStorageDeviceProvider',
	#superclass : 'Object',
	#classVars : [
		'Provider'
	],
	#category : 'BVC-Inventory-Runtime',
	#package : 'BVC-Inventory-Runtime'
}

{ #category : 'accessing' }
CIStorageDeviceProvider class >> current [
	^ Provider
]

{ #category : 'accessing' }
CIStorageDeviceProvider class >> device: id in: store [
	^ self subclassResponsibility
]

{ #category : 'accessing' }
CIStorageDeviceProvider class >> install [
	"Install the product's device catalog during product initialization."
	Provider := self
]

{ #category : 'accessing' }
CIStorageDeviceProvider class >> query: fields user: owner store: store [
	^ self subclassResponsibility
]
