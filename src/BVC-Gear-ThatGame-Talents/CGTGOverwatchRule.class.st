"
Shares a damage bonus after remaining in cover and preserves it on an active cover-to-cover move.
"
Class {
	#name : 'CGTGOverwatchRule',
	#superclass : 'CGTGTeamDamageRule',
	#instVars : [
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGOverwatchRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| before after oldRecipients newRecipients removed added grants |
	before := aBuild ruleStateFor: self origin: aVest.
	after := self
			nextStateAfter: anEvent
			state: before
			in: aBuild
			origin: aVest.
	before == after ifTrue: [ ^ #() ].
	oldRecipients := before
			ifNil: [ #() ]
			ifNotNil: [ :presentValue | presentValue activeRecipients ].
	newRecipients := after
			ifNil: [ #() ]
			ifNotNil: [ :presentValue | presentValue activeRecipients ].
	removed := oldRecipients
			reject: [ :actor | newRecipients identityIncludes: actor ].
	added := (before notNil
			and: [ after notNil and: [ before mode ~~ after mode ] ])
			ifTrue: [ newRecipients ]
			ifFalse: [ newRecipients reject: [ :actor | oldRecipients identityIncludes: actor ] ].
	grants := added
			collect: [ :actor | 
				CGSustainedStatEffect
					grant: (self
							damageContributions: (self profileFor: after mode) second
							combatMode: after mode)
					to: actor
					replacing: aVest ].
	^ (removed
		collect: [ :actor | CGSustainedStatEffect revokeFor: actor replacing: aVest ])
		, grants
]

{ #category : 'encounter state' }
CGTGOverwatchRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: aVest [
	| advanced position mode recipients previous enteredAt active |
	(aBuild equippedItems identityIncludes: aVest) ifFalse: [ ^ nil ].
	advanced := self state: previousState advancedTo: anEvent time.
	anEvent kind == #coverChanged ifFalse: [ ^ advanced ].
	position := anEvent factAt: #coverState.
	position == #exposed ifTrue: [ ^ nil ].
	mode := anEvent combatMode.
	recipients := anEvent factAt: #coverRecipients.
	previous := (advanced notNil and: [ advanced mode == mode ])
			ifTrue: [ advanced ].
	active := previous notNil and: [ previous active ].
	enteredAt := (previous notNil and: [ previous position == #inCover ])
			ifTrue: [ previous enteredAt ]
			ifFalse: [ anEvent time ].
	^ CGTGOverwatchState
		position: position
		enteredAt: enteredAt
		recipients: recipients
		mode: mode
		active: active
]

{ #category : 'profiles' }
CGTGOverwatchRule >> profileFor: aMode [
	^ aMode == #pvp ifTrue: [ pvp ] ifFalse: [ pve ]
]

{ #category : 'configuring' }
CGTGOverwatchRule >> pve: pveProfile pvp: pvpProfile [
	self requireCatalogDraft.
	pve := pveProfile asArray copy.
	pvp := pvpProfile asArray copy
]

{ #category : 'testing' }
CGTGOverwatchRule >> receivesEventsWhileUnequipped [
	^ true
]

{ #category : 'encounter state' }
CGTGOverwatchRule >> state: previousState advancedTo: aTime [
	previousState ifNil: [ ^ nil ].
	(previousState active or: [ previousState position ~~ #inCover ])
		ifTrue: [ ^ previousState ].
	^ aTime
		>= (previousState enteredAt + (self profileFor: previousState mode) first)
		ifTrue: [ previousState activate ]
		ifFalse: [ previousState ]
]
