"
Tracks one holster period, its pistol and the charge prepared on draw.
"
Class {
	#name : 'CGTGQuickDrawState',
	#superclass : 'CFObject',
	#instVars : [
		'wearPeriod',
		'pistol',
		'pistolPeriod',
		'holsteredAt',
		'preparedStacks'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'instance creation' }
CGTGQuickDrawState class >> wearing: anEquipmentPeriod pistol: aPistol during: aPistolPeriod holsteredAt: aTime [
	^ self new
		initializeWearPeriod: anEquipmentPeriod
		pistol: aPistol
		during: aPistolPeriod
		holsteredAt: aTime
]

{ #category : 'encounter state' }
CGTGQuickDrawState >> beginHolsterAt: time [
	holsteredAt := time.
	preparedStacks := 0.
	^ self
]

{ #category : 'timing' }
CGTGQuickDrawState >> chargeAt: time [
	holsteredAt ifNil: [ ^ 0 ].
	^ (((time - holsteredAt) * 10 / 3) floor max: 0) min: 100
]

{ #category : 'encounter state' }
CGTGQuickDrawState >> drawAt: time [
	^ self copy drawnWith: (self chargeAt: time)
]

{ #category : 'encounter state' }
CGTGQuickDrawState >> drawnWith: stacks [
	holsteredAt := nil.
	preparedStacks := stacks.
	^ self
]

{ #category : 'encounter state' }
CGTGQuickDrawState >> holsteredAt: time [
	^ self copy beginHolsterAt: time
]

{ #category : 'initialization' }
CGTGQuickDrawState >> initializeWearPeriod: anEquipmentPeriod pistol: aPistol during: aPistolPeriod holsteredAt: aTime [
	wearPeriod := anEquipmentPeriod.
	pistol := aPistol.
	pistolPeriod := aPistolPeriod.
	holsteredAt := aTime.
	preparedStacks := 0.
	^ self
]

{ #category : 'testing' }
CGTGQuickDrawState >> matches: aPistol during: aPistolPeriod wearing: anEquipmentPeriod [
	^ pistol == aPistol
		and: [ pistolPeriod == aPistolPeriod and: [ wearPeriod == anEquipmentPeriod ] ]
]

{ #category : 'accessing' }
CGTGQuickDrawState >> pistol [
	^ pistol
]

{ #category : 'accessing' }
CGTGQuickDrawState >> preparedStacks [
	^ preparedStacks
]
