"
Builds temporary gadget tiers and triggers overcharge from a defeat at tier six.
"
Class {
	#name : 'CGTGFuturePerfectRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'gadgetTier',
		'stackDuration',
		'maximumStacks'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'catalog' }
CGTGFuturePerfectRule >> catalogDependencies [
	^ super catalogDependencies , {gadgetTier}
]

{ #category : 'evaluation' }
CGTGFuturePerfectRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| state |
	((anEvent isWeaponDefeatFrom: aWeapon)
		and: [ (anEvent factAt: #gadgetTierBeforeDefeat) = 6 ]) ifFalse: [ ^ #() ].
	state := aBuild ruleStateFor: self origin: aWeapon.
	(state notNil and: [ (state canOverchargeAt: anEvent time) not ])
		ifTrue: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #overchargeGadgets
			target: nil
			value: 15}
]

{ #category : 'configuring' }
CGTGFuturePerfectRule >> gadgetTier: anAttribute stackDuration: aDuration maximumStacks: aCount [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aDuration.
	(aDuration > 0 and: [ aCount isInteger and: [ aCount > 0 ] ])
		ifFalse: [ self error: 'A gadget tier stack needs a positive duration and stack limit' ].
	gadgetTier := anAttribute.
	stackDuration := aDuration.
	maximumStacks := aCount
]

{ #category : 'encounter state' }
CGTGFuturePerfectRule >> nextStateAfter: anEvent state: previousState origin: aWeapon [
	| tier active readyAt |
	(anEvent isWeaponDefeatFrom: aWeapon) ifFalse: [ ^ previousState ].
	tier := (anEvent factAt: #gadgetTierBeforeDefeat) ifNil: [ ^ previousState ].
	active := previousState
			ifNil: [ #() ]
			ifNotNil: [ previousState activeStackExpiriesAt: anEvent time ].
	readyAt := previousState
			ifNotNil: [ :presentValue | presentValue overchargeReadyAt ].
	tier = 6
		ifTrue: [ (readyAt notNil and: [ anEvent time < readyAt ]) ifTrue: [ ^ previousState ].
			^ CGTGFuturePerfectState
				stackExpiries: active
				overchargeReadyAt: anEvent time + 90 ].
	active size >= maximumStacks ifTrue: [ ^ previousState ].
	^ CGTGFuturePerfectState
		stackExpiries: (active copyWith: anEvent time + stackDuration)
		overchargeReadyAt: readyAt
]

{ #category : 'stats' }
CGTGFuturePerfectRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| state active |
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	active := (state activeStackExpiriesAt: aBuild confirmedServerTime) size.
	active = 0 ifTrue: [ ^ #() ].
	^ {CGStatContribution
			flat: active
			to: gadgetTier
			scope: CGStatScope unrestricted}
]
