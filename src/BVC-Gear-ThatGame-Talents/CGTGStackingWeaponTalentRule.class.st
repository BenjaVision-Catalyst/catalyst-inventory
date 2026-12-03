"
Applies weapon talent contributions for the active stacks on an encounter item.
"
Class {
	#name : 'CGTGStackingWeaponTalentRule',
	#superclass : 'CGTGTimedWeaponTalentRule',
	#instVars : [
		'maximumStacks',
		'refreshesStackExpiry'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'encounter state' }
CGTGStackingWeaponTalentRule >> activeExpiriesFrom: aState at: aTime [
	^ aState
		ifNil: [ #() ]
		ifNotNil: [ :expiries | expiries select: [ :expiry | aTime < expiry ] ]
]

{ #category : 'configuring' }
CGTGStackingWeaponTalentRule >> maximumStacks: aLimit [
	self requireCatalogDraft.
	(aLimit isInteger and: [ aLimit > 0 ])
		ifFalse: [ self error: 'The stack limit must be a positive integer' ].
	maximumStacks := aLimit
]

{ #category : 'encounter state' }
CGTGStackingWeaponTalentRule >> nextStateAfter: anEvent state: previousState origin: anOrigin [
	| active expiry |
	(self matchesTrigger: anEvent origin: anOrigin) ifFalse: [ ^ previousState ].
	active := self activeExpiriesFrom: previousState at: anEvent time.
	expiry := anEvent time + durationSeconds.
	refreshesStackExpiry == true
		ifTrue: [ ^ Array new: (active size + 1 min: maximumStacks) withAll: expiry ].
	^ active size = maximumStacks
		ifTrue: [ previousState ]
		ifFalse: [ active copyWith: expiry ]
]

{ #category : 'configuring' }
CGTGStackingWeaponTalentRule >> refreshesStackExpiry: aBoolean [
	self requireCatalogDraft.
	(#(true false) includes: aBoolean)
		ifFalse: [ self error: 'The stack expiry refresh setting must be true or false' ].
	refreshesStackExpiry := aBoolean
]

{ #category : 'stats' }
CGTGStackingWeaponTalentRule >> statContributionsFor: aContext in: aBuild origin: anOrigin [
	| count |
	aContext sourceItem == anOrigin ifFalse: [ ^ #() ].
	count := (self
			activeExpiriesFrom: (aBuild ruleStateFor: self origin: anOrigin)
			at: aBuild confirmedServerTime) size.
	count isZero ifTrue: [ ^ #() ].
	^ self contributions
		collect: [ :contribution | 
			CGStatContribution
				attribute: contribution attribute
				operation: contribution operation
				group: contribution group
				magnitude: (contribution operation == #amplifier
						ifTrue: [ contribution magnitude raisedTo: count ]
						ifFalse: [ contribution magnitude * count ])
				scope: contribution scope ]
]
