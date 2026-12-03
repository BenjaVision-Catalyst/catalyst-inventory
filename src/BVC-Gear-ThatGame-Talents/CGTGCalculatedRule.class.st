"
Reduces active gadget cooldowns after a confirmed defeat from cover.
"
Class {
	#name : 'CGTGCalculatedRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'fraction'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'testing' }
CGTGCalculatedRule >> defeatCountOn: anEvent in: aBuild [
	anEvent kind == #grenadeResolved
		ifTrue: [ ^ (anEvent factAt: #grenadeDefeats) ifNil: [ 0 ] ].
	^ (anEvent isWearerDefeatIn: aBuild) ifTrue: [ 1 ] ifFalse: [ 0 ]
]

{ #category : 'testing' }
CGTGCalculatedRule >> defeatInCoverOn: anEvent in: aBuild [
	| inCover |
	inCover := anEvent factAt: #inCover.
	inCover ifNotNil: [ ^ inCover ].
	^ aBuild coverObservation
		ifNil: [ false ]
		ifNotNil: [ :observation | (observation factAt: #coverState) == #inCover ]
]

{ #category : 'gameplay' }
CGTGCalculatedRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| count reduction |
	count := self defeatCountOn: anEvent in: aBuild.
	(count > 0 and: [ self defeatInCoverOn: anEvent in: aBuild ])
		ifFalse: [ ^ #() ].
	reduction := 1 - (1 - fraction raisedToInteger: count).
	^ (aBuild coolingGadgetsAt: anEvent time)
		collect: [ :gadget | 
			| timer |
			timer := aBuild currentGadgetCooldownFor: gadget.
			CGGadgetCooldownReduction
				of: gadget
				seconds: (timer remainingAt: anEvent time) * reduction
				token: timer resetToken ]
]

{ #category : 'configuring' }
CGTGCalculatedRule >> fraction: aFraction [
	self requireCatalogDraft.
	fraction := aFraction
]
