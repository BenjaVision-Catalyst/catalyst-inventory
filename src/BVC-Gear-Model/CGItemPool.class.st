"
Realizes item instances from its selected item definitions.
"
Class {
	#name : 'CGItemPool',
	#superclass : 'CGPool',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGItemPool >> memberClass [
	^ CGItem
]

{ #category : 'drawing' }
CGItemPool >> resultFor: anItem [
	^ anItem newInstance
]
