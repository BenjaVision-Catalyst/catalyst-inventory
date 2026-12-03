"
Tracks the next game damage pulse alongside the confirmed landing.
"
Class {
	#name : 'CGTGDeliverySchedule',
	#superclass : 'CFObject',
	#instVars : [
		'equipmentPeriod',
		'landing',
		'nextAt'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'instance creation' }
CGTGDeliverySchedule class >> period: aPeriod landing: anEvent nextAt: aTime [
	^ self new
		initializePeriod: aPeriod
		landing: anEvent
		nextAt: aTime
]

{ #category : 'accessing' }
CGTGDeliverySchedule >> equipmentPeriod [
	^ equipmentPeriod
]

{ #category : 'initialization' }
CGTGDeliverySchedule >> initializePeriod: aPeriod landing: anEvent nextAt: aTime [
	equipmentPeriod := aPeriod.
	landing := anEvent.
	nextAt := aTime.
	^ self
]

{ #category : 'accessing' }
CGTGDeliverySchedule >> landing [
	^ landing
]

{ #category : 'scheduling' }
CGTGDeliverySchedule >> movingNextTo: aTime [
	^ self class
		period: equipmentPeriod
		landing: landing
		nextAt: aTime
]

{ #category : 'accessing' }
CGTGDeliverySchedule >> nextAt [
	^ nextAt
]
