"
The current Cover Shooter stack count and expiry.
"
Class {
	#name : 'CGTGCoverShooterState',
	#superclass : 'CFObject',
	#instVars : [
		'count',
		'expiresAt'
	],
	#category : 'BVC-Gear-ThatGame-LightMachineGuns',
	#package : 'BVC-Gear-ThatGame-LightMachineGuns'
}

{ #category : 'instance creation' }
CGTGCoverShooterState class >> count: aCount expiresAt: aTime [
	^ self new initializeCount: aCount expiresAt: aTime
]

{ #category : 'evaluation' }
CGTGCoverShooterState >> countAt: aTime [
	^ aTime < expiresAt ifTrue: [ count ] ifFalse: [ 0 ]
]

{ #category : 'accessing' }
CGTGCoverShooterState >> expiresAt [
	^ expiresAt
]

{ #category : 'initialization' }
CGTGCoverShooterState >> initializeCount: aCount expiresAt: aTime [
	count := aCount.
	expiresAt := aTime.
	^ self
]
