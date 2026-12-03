Class {
	#name : 'CGTGIncineratorPrototypeEffect',
	#superclass : 'CGGameplayEffect',
	#category : 'BVC-Gear-ThatGame-Classified-OrtizExuro',
	#package : 'BVC-Gear-ThatGame-Classified-OrtizExuro'
}

{ #category : 'instance creation' }
CGTGIncineratorPrototypeEffect class >> configure: aTurret [
	^ self
		kind: #configureIncineratorPrototype
		target: aTurret
		value: 360
]

{ #category : 'testing' }
CGTGIncineratorPrototypeEffect >> protectsWearer [
	^ true
]

{ #category : 'accessing' }
CGTGIncineratorPrototypeEffect >> rotationDegrees [
	^ self value
]
