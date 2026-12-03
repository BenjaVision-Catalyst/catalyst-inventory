"
Tells the game host whether to retain the used kit and how to scale its specialization bonus.
"
Class {
	#name : 'CGArmorKitUseModifier',
	#superclass : 'CGGameplayEffect',
	#instVars : [
		'retainsKit'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGArmorKitUseModifier class >> for: aKit retainsKit: aBoolean specializationFactor: aFactor [
	(aKit notNil and: [ #(true false) includes: aBoolean ])
		ifFalse: [ self error: 'Expected the used kit and its retention decision' ].
	CGAttributeValue validateMagnitude: aFactor.
	aFactor > 0
		ifFalse: [ self error: 'Expected a positive specialization bonus factor' ].
	^ (self
		kind: #modifyArmorKitUse
		target: aKit
		value: aFactor
		confirms: #armorKitUseSettled) initializeRetainsKit: aBoolean
]

{ #category : 'initialization' }
CGArmorKitUseModifier >> initializeRetainsKit: aBoolean [
	retainsKit := aBoolean.
	^ self
]

{ #category : 'accessing' }
CGArmorKitUseModifier >> retainsKit [
	^ retainsKit
]

{ #category : 'accessing' }
CGArmorKitUseModifier >> specializationFactor [
	^ self value
]
