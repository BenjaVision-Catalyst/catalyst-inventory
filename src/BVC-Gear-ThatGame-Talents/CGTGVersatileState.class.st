"
Records a qualifying swap's destination, timing and per-type cooldowns.
"
Class {
	#name : 'CGTGVersatileState',
	#superclass : 'CFObject',
	#instVars : [
		'wearPeriod',
		'destination',
		'weaponPeriod',
		'activeUntil',
		'readyByType'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'initialization' }
CGTGVersatileState >> activate: aWeapon during: aPeriod at: time [
	destination := aWeapon.
	weaponPeriod := aPeriod.
	activeUntil := time + 10.
	readyByType := readyByType copy.
	readyByType at: aWeapon type put: time + 5.
	^ self
]

{ #category : 'testing' }
CGTGVersatileState >> appliesTo: aWeapon during: aPeriod at: time [
	^ destination == aWeapon
		and: [ weaponPeriod == aPeriod and: [ self hasWindowAt: time ] ]
]

{ #category : 'testing' }
CGTGVersatileState >> canActivateType: aType at: time [
	^ time >= (readyByType at: aType ifAbsent: [ time ])
]

{ #category : 'initialization' }
CGTGVersatileState >> clearWindow [
	destination := nil.
	weaponPeriod := nil.
	activeUntil := nil.
	^ self
]

{ #category : 'copying' }
CGTGVersatileState >> copyActivating: aWeapon during: aPeriod at: time [
	^ self copy
		activate: aWeapon
		during: aPeriod
		at: time
]

{ #category : 'copying' }
CGTGVersatileState >> copyWithoutWindow [
	^ self copy clearWindow
]

{ #category : 'testing' }
CGTGVersatileState >> hasWindowAt: time [
	^ activeUntil notNil and: [ time < activeUntil ]
]

{ #category : 'initialization' }
CGTGVersatileState >> initializeWearPeriod: aPeriod [
	wearPeriod := aPeriod.
	readyByType := IdentityDictionary new.
	^ self
]

{ #category : 'accessing' }
CGTGVersatileState >> wearPeriod [
	^ wearPeriod
]
