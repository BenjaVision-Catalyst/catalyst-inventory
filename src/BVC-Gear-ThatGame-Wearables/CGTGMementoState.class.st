Class {
	#name : 'CGTGMementoState',
	#superclass : 'CFObject',
	#instVars : [
		'period',
		'stacks',
		'longUntil',
		'shortUntil',
		'weaponBonus',
		'efficiencyBonus',
		'combatMode'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'instance creation' }
CGTGMementoState class >> period: aPeriod mode: aMode stacks: aCount longUntil: longEnd shortUntil: shortEnd weaponBonus: weapon efficiencyBonus: efficiency [
	^ self new
		initializePeriod: aPeriod
		mode: aMode
		stacks: aCount
		longUntil: longEnd
		shortUntil: shortEnd
		weaponBonus: weapon
		efficiencyBonus: efficiency
]

{ #category : 'accessing' }
CGTGMementoState >> combatMode [
	^ combatMode
]

{ #category : 'stats' }
CGTGMementoState >> efficiencyBonusAt: aTime [
	^ aTime < shortUntil ifTrue: [ efficiencyBonus ] ifFalse: [ 0 ]
]

{ #category : 'initialization' }
CGTGMementoState >> initializePeriod: aPeriod mode: aMode stacks: aCount longUntil: longEnd shortUntil: shortEnd weaponBonus: weapon efficiencyBonus: efficiency [
	period := aPeriod.
	combatMode := aMode.
	stacks := aCount.
	longUntil := longEnd.
	shortUntil := shortEnd.
	weaponBonus := weapon.
	efficiencyBonus := efficiency.
	^ self
]

{ #category : 'accessing' }
CGTGMementoState >> period [
	^ period
]

{ #category : 'accessing' }
CGTGMementoState >> stacks [
	^ stacks
]

{ #category : 'stats' }
CGTGMementoState >> stacksAt: aTime [
	^ aTime < longUntil ifTrue: [ stacks ] ifFalse: [ 0 ]
]

{ #category : 'stats' }
CGTGMementoState >> weaponBonusAt: aTime [
	^ aTime < shortUntil ifTrue: [ weaponBonus ] ifFalse: [ 0 ]
]
