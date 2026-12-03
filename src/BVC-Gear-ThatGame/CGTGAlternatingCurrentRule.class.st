"
Builds and transfers a gadget damage stack between the two equipped gadgets.
"
Class {
	#name : 'CGTGAlternatingCurrentRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'gadgetDamage',
		'group'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'publishing' }
CGTGAlternatingCurrentRule >> catalogDependencies [
	^ {gadgetDamage.
		group}
]

{ #category : 'gameplay' }
CGTGAlternatingCurrentRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| previous current |
	anEvent kind == #encounterTick ifFalse: [ ^ #() ].
	previous := aBuild ruleStateFor: self origin: anItem.
	current := self
			stackAt: anEvent time
			in: aBuild
			origin: anItem.
	previous = current ifTrue: [ ^ #() ].
	current
		ifNil: [ ^ {CGGameplayEffect
					kind: #alternatingCurrentEnded
					target: previous key
					value: 0} ].
	^ {CGGameplayEffect
			kind: #alternatingCurrentStacks
			target: current key
			value: current value}
]

{ #category : 'configuring' }
CGTGAlternatingCurrentRule >> gadgetDamage: anAttribute group: aGroup [
	self requireCatalogDraft.
	gadgetDamage := anAttribute.
	group := aGroup
]

{ #category : 'encounter state' }
CGTGAlternatingCurrentRule >> nextStateAfter: anEvent state: prior in: aBuild origin: anItem [
	^ anEvent kind == #encounterTick
		ifTrue: [ self
				stackAt: anEvent time
				in: aBuild
				origin: anItem ]
		ifFalse: [ prior ]
]

{ #category : 'timing' }
CGTGAlternatingCurrentRule >> stackAt: time in: aBuild origin: anItem [
	| gadgets periods started elapsed index |
	time ifNil: [ ^ nil ].
	gadgets := aBuild equippedItems select: [ :item | item item isGadget ].
	gadgets ifEmpty: [ ^ nil ].
	gadgets := gadgets first: (gadgets size min: 2).
	periods := {anItem} , gadgets
			collect: [ :item | (aBuild equipmentPeriodFor: item) ifNotNil: #startedAt ].
	(periods anySatisfy: #isNil) ifTrue: [ ^ nil ].
	started := periods max.
	elapsed := (time - started) floor.
	elapsed <= 0 ifTrue: [ ^ nil ].
	gadgets size = 1 ifTrue: [ ^ gadgets first -> (elapsed min: 10) ].
	index := elapsed < 20
			ifTrue: [ 1 ]
			ifFalse: [ (elapsed // 10) even ifTrue: [ 2 ] ifFalse: [ 1 ] ].
	^ (gadgets at: index) -> (elapsed min: 10)
]

{ #category : 'stat calculation' }
CGTGAlternatingCurrentRule >> statContributionsFor: aContext in: aBuild origin: anItem [
	| active |
	active := (self
			stackAt: aBuild confirmedServerTime
			in: aBuild
			origin: anItem) ifNil: [ ^ #() ].
	active key == aContext sourceItem ifFalse: [ ^ #() ].
	^ {CGStatContribution
			groupBonus: active value * 0.03
			to: gadgetDamage
			group: group
			scope: CGStatScope unrestricted}
]
