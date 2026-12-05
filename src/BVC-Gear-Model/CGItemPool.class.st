"
Realizes item instances from its selected item definitions.
"
Class {
	#name : 'CGItemPool',
	#superclass : 'CGPool',
	#instVars : [
		'weightsByItem'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'validation' }
CGItemPool class >> validateWeight: aWeight [
	CGAttributeValue validateMagnitude: aWeight.
	aWeight < 0 ifTrue: [ self error: 'A pool weight cannot be negative' ]
]

{ #category : 'membership' }
CGItemPool >> add: anItem weight: aWeight [
	self requireCatalogDraft.
	self class validateWeight: aWeight.
	super add: anItem.
	weightsByItem ifNil: [ weightsByItem := IdentityDictionary new ].
	weightsByItem at: anItem put: aWeight.
	^ anItem
]

{ #category : 'drawing' }
CGItemPool >> draw: anItem atLevel: aLevel tier: aTier using: aRandom requests: someRequests [
	^ (self requestedMember: anItem)
		newInstanceAtLevel: aLevel
		tier: aTier
		using: aRandom
		requests: someRequests
]

{ #category : 'drawing' }
CGItemPool >> draw: anItem using: aRandom requests: someRequests [
	^ (self requestedMember: anItem)
		newInstanceUsing: aRandom
		requests: someRequests
]

{ #category : 'drawing' }
CGItemPool >> drawAtLevel: aLevel tier: aTier using: aRandom requests: someRequests [
	^ self
		drawFrom: self membersForDraw
		atLevel: aLevel
		tier: aTier
		using: aRandom
		requests: someRequests
]

{ #category : 'drawing' }
CGItemPool >> drawFrom: possibleMembers atLevel: aLevel tier: aTier using: aRandom requests: someRequests [
	| candidates |
	CGItemInstance validateItemLevel: aLevel.
	candidates := possibleMembers
			select: [ :item |
				(item allowsTier: aTier)
					and: [ item canSatisfyGenerationRequests: someRequests ] ].
	^ (self selectMemberFrom: candidates using: aRandom)
		newInstanceAtLevel: aLevel
		tier: aTier
		using: aRandom
		requests: someRequests
]

{ #category : 'drawing' }
CGItemPool >> drawWith: aRandom requests: someRequests [
	| candidates |
	candidates := self membersForDraw.
	someRequests
		ifNotEmpty: [ candidates := candidates
					select: [ :item | item canSatisfyGenerationRequests: someRequests ] ].
	^ (self selectMemberFrom: candidates using: aRandom)
		newInstanceUsing: aRandom
		requests: someRequests
]

{ #category : 'accessing' }
CGItemPool >> memberClass [
	^ CGItem
]

{ #category : 'copying' }
CGItemPool >> postCopy [
	super postCopy.
	weightsByItem := weightsByItem ifNotNil: #copy
]

{ #category : 'drawing' }
CGItemPool >> resultFor: anItem [
	^ anItem newInstance
]

{ #category : 'drawing' }
CGItemPool >> selectMemberFrom: someCandidates using: aRandom [
	| weighted peak scaled total sample target cumulative |
	weighted := (someCandidates collect: [ :item | item -> (self weightOf: item) ])
			select: [ :entry | entry value > 0 ].
	weighted
		ifEmpty: [ self error: 'No eligible item in this pool has positive weight' ].
	sample := aRandom next.
	(sample >= 0 and: [ sample < 1 ])
		ifFalse: [ self error: 'The pool sample must be at least zero and less than one' ].
	peak := (weighted collect: #value) max.
	scaled := weighted collect: [ :entry | entry value / peak ].
	total := scaled sum.
	target := sample * total.
	cumulative := 0.
	scaled
		withIndexDo: [ :weight :index |
			cumulative := cumulative + weight.
			target < cumulative ifTrue: [ ^ (weighted at: index) key ] ].
	^ weighted last key
]

{ #category : 'membership' }
CGItemPool >> weightOf: anItem [
	(self includes: anItem)
		ifFalse: [ self error: 'The item does not belong to this pool' ].
	^ weightsByItem
		ifNil: [ 1 ]
		ifNotNil: [ weightsByItem at: anItem ifAbsent: [ 1 ] ]
]
