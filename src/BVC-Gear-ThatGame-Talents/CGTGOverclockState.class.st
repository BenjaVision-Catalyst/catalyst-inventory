"
Records the deployed coverage and server time of one support observation.
"
Class {
	#name : 'CGTGOverclockState',
	#superclass : 'CFObject',
	#instVars : [
		'period',
		'observedAt',
		'groups'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'instance creation' }
CGTGOverclockState class >> during: anEquipmentPeriod at: aTime groups: mappings [
	^ self new
		initializePeriod: anEquipmentPeriod
		at: aTime
		groups: mappings
]

{ #category : 'gameplay' }
CGTGOverclockState >> continuingRecipientsFrom: previous [
	| seen continuing |
	seen := IdentitySet new.
	continuing := groups
			flatCollect: [ :group | 
				| old |
				old := previous groups
						detect: [ :entry | entry key == group key ]
						ifNone: [ nil ].
				old
					ifNil: [ #() ]
					ifNotNil: [ group value select: [ :actor | old value identityIncludes: actor ] ] ].
	^ continuing
		select: [ :actor | 
			(seen includes: actor)
				ifTrue: [ false ]
				ifFalse: [ seen add: actor.
					true ] ]
]

{ #category : 'accessing' }
CGTGOverclockState >> groups [
	^ groups
]

{ #category : 'initialization' }
CGTGOverclockState >> initializePeriod: aPeriod at: aTime groups: mappings [
	period := aPeriod.
	observedAt := aTime.
	groups := mappings asArray copy.
	^ self
]

{ #category : 'accessing' }
CGTGOverclockState >> observedAt [
	^ observedAt
]

{ #category : 'accessing' }
CGTGOverclockState >> period [
	^ period
]

{ #category : 'gameplay' }
CGTGOverclockState >> recipients [
	| seen |
	seen := IdentitySet new.
	^ (groups flatCollect: #value)
		select: [ :actor | 
			(seen includes: actor)
				ifTrue: [ false ]
				ifFalse: [ seen add: actor.
					true ] ]
]
