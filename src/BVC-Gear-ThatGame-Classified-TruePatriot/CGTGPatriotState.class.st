Class {
	#name : 'CGTGPatriotState',
	#superclass : 'CFObject',
	#instVars : [
		'phaseStartedAt',
		'combatMode',
		'targets',
		'lastWhiteRepairAt'
	],
	#category : 'BVC-Gear-ThatGame-Classified-TruePatriot',
	#package : 'BVC-Gear-ThatGame-Classified-TruePatriot'
}

{ #category : 'instance creation' }
CGTGPatriotState class >> mode: aMode startsAt: aTime [
	^ self new initializeMode: aMode startsAt: aTime
]

{ #category : 'flags' }
CGTGPatriotState >> addFlag: aFlag to: anEnemy token: anEvent [
	| entry |
	entry := targets
			detect: [ :each | each key == anEnemy ]
			ifNone: [ | newEntry |
				newEntry := anEnemy -> IdentityDictionary new.
				targets add: newEntry.
				newEntry ].
	entry value at: aFlag ifAbsentPut: [ anEvent ]
]

{ #category : 'accessing' }
CGTGPatriotState >> combatMode [
	^ combatMode
]

{ #category : 'flags' }
CGTGPatriotState >> currentFlagAt: aTime interval: seconds [
	^ #(red white blue) at: ((aTime - phaseStartedAt) / seconds) floor \\ 3 + 1
]

{ #category : 'flags' }
CGTGPatriotState >> flagsDo: aBlock [
	targets
		do: [ :entry | 
			#(red white blue)
				do: [ :flag | 
					entry value
						at: flag
						ifPresent: [ :token | 
							aBlock
								value: entry key
								value: flag
								value: token ] ] ]
]

{ #category : 'flags' }
CGTGPatriotState >> flagsOn: anEnemy [
	| entry |
	entry := targets
			detect: [ :each | each key == anEnemy ]
			ifNone: [ ^ IdentityDictionary new ].
	^ entry value
]

{ #category : 'initialization' }
CGTGPatriotState >> initializeMode: aMode startsAt: aTime [
	combatMode := aMode.
	phaseStartedAt := aTime.
	targets := OrderedCollection new.
	^ self
]

{ #category : 'accessing' }
CGTGPatriotState >> lastWhiteRepairAt [
	^ lastWhiteRepairAt
]

{ #category : 'copying' }
CGTGPatriotState >> postCopy [
	super postCopy.
	targets := targets collect: [ :entry | entry key -> entry value copy ]
]

{ #category : 'repair' }
CGTGPatriotState >> recordWhiteRepairAt: aTime [
	lastWhiteRepairAt := aTime
]

{ #category : 'flags' }
CGTGPatriotState >> removeFlagsFrom: anEnemy [
	targets := targets reject: [ :entry | entry key == anEnemy ]
]
