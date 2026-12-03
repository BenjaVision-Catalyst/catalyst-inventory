Class {
	#name : 'CGTGImperviousState',
	#superclass : 'CFObject',
	#instVars : [
		'period',
		'combatMode',
		'recipients'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'instance creation' }
CGTGImperviousState class >> period: aPeriod mode: aMode recipients: someRecipients [
	^ self new
		initializePeriod: aPeriod
		mode: aMode
		recipients: someRecipients
]

{ #category : 'accessing' }
CGTGImperviousState >> combatMode [
	^ combatMode
]

{ #category : 'initialization' }
CGTGImperviousState >> initializePeriod: aPeriod mode: aMode recipients: someRecipients [
	period := aPeriod.
	combatMode := aMode.
	recipients := someRecipients
]

{ #category : 'accessing' }
CGTGImperviousState >> period [
	^ period
]

{ #category : 'accessing' }
CGTGImperviousState >> recipients [
	^ recipients
]
