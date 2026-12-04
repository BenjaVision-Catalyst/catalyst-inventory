"
An authored wielded tool definition. Weapons specialize this common tool model.
"
Class {
	#name : 'CGTool',
	#superclass : 'CGItem',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGTool class >> itemTypeClass [
	^ CGToolType
]

{ #category : 'testing' }
CGTool >> isAuxiliary [
	^ self type
		ifNil: [ false ]
		ifNotNil: [ :presentValue | presentValue auxiliary ]
]
