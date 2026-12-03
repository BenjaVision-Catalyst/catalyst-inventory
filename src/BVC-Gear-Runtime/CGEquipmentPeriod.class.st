"
Records one continuous equipment interval and its confirmed start.
"
Class {
	#name : 'CGEquipmentPeriod',
	#superclass : 'CFObject',
	#instVars : [
		'startedAt'
	],
	#category : 'BVC-Gear-Runtime',
	#package : 'BVC-Gear-Runtime'
}

{ #category : 'instance creation' }
CGEquipmentPeriod class >> startingAt: aTime [
	^ self new
		startAt: aTime;
		yourself
]

{ #category : 'server time' }
CGEquipmentPeriod >> startAt: aTime [
	startedAt ifNil: [ startedAt := aTime ]
]

{ #category : 'accessing' }
CGEquipmentPeriod >> startedAt [
	^ startedAt
]
