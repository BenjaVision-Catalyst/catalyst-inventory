"
A target’s Strega stack count and shared expiry.
"
Class {
	#name : 'CGTGUnnerveMark',
	#superclass : 'CFObject',
	#instVars : [
		'count',
		'expiresAt'
	],
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'instance creation' }
CGTGUnnerveMark class >> count: aCount expiresAt: aTime [
	^ self new initializeCount: aCount expiresAt: aTime
]

{ #category : 'accessing' }
CGTGUnnerveMark >> countAt: aTime [
	^ aTime < expiresAt ifTrue: [ count ] ifFalse: [ 0 ]
]

{ #category : 'accessing' }
CGTGUnnerveMark >> expiresAt [
	^ expiresAt
]

{ #category : 'initialization' }
CGTGUnnerveMark >> initializeCount: aCount expiresAt: aTime [
	count := aCount.
	expiresAt := aTime.
	^ self
]
