Class {
	#name : 'CGTGBondState',
	#superclass : 'CFObject',
	#instVars : [
		'period',
		'mode',
		'profile',
		'recipients'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'instance creation' }
CGTGBondState class >> period: aPeriod mode: aMode profile: aProfile recipients: someRecipients [
	^ self new
		initializePeriod: aPeriod
		mode: aMode
		profile: aProfile
		recipients: someRecipients
]

{ #category : 'testing' }
CGTGBondState >> hasSameProfileAs: other [
	^ other notNil
		and: [ period == other period
				and: [ mode == other mode and: [ profile == other profile ] ] ]
]

{ #category : 'testing' }
CGTGBondState >> hasSameRecipientsAs: other [
	| others |
	others := other recipients.
	^ recipients size = others size
		and: [ recipients allSatisfy: [ :actor | others identityIncludes: actor ] ]
]

{ #category : 'initialization' }
CGTGBondState >> initializePeriod: aPeriod mode: aMode profile: aProfile recipients: someRecipients [
	period := aPeriod.
	mode := aMode.
	profile := aProfile.
	recipients := someRecipients asArray copy.
	^ self
]

{ #category : 'accessing' }
CGTGBondState >> mode [
	^ mode
]

{ #category : 'accessing' }
CGTGBondState >> period [
	^ period
]

{ #category : 'accessing' }
CGTGBondState >> profile [
	^ profile
]

{ #category : 'accessing' }
CGTGBondState >> recipients [
	^ recipients copy
]
