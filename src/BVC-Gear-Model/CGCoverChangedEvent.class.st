"
Confirms the wearer’s cover state and current allied recipients.
"
Class {
	#name : 'CGCoverChangedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'coverState',
		'allies',
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGCoverChangedEvent class >> confirmedFor: aWearer state: aPosition allies: otherPlayers combatMode: aMode at: aTime [
	aWearer ifNil: [ self error: 'Expected the observed wearer' ].
	^ (self
		confirmed: #coverChanged
		source: aWearer
		target: aWearer
		at: aTime)
		initializeState: aPosition
		allies: otherPlayers
		combatMode: aMode
]

{ #category : 'facts' }
CGCoverChangedEvent >> factAt: aName [
	aName == #coverState ifTrue: [ ^ coverState ].
	aName == #coverRecipients ifTrue: [ ^ allies copy ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGCoverChangedEvent >> initializeState: aPosition allies: otherPlayers combatMode: aMode [
	(#(inCover coverToCover exposed) includes: aPosition)
		ifFalse: [ self error: 'Expected a confirmed cover state' ].
	(#(pve pvp) includes: aMode)
		ifFalse: [ self error: 'Expected PvE or PvP for the cover change' ].
	(otherPlayers anySatisfy: #isNil)
		ifTrue: [ self error: 'Expected confirmed allied recipients' ].
	coverState := aPosition.
	allies := {self source}
			, (otherPlayers reject: [ :actor | actor == self source ]) asArray.
	(IdentitySet withAll: allies) size = allies size
		ifFalse: [ self error: 'List each ally once' ].
	combatMode := aMode.
	^ self
]
