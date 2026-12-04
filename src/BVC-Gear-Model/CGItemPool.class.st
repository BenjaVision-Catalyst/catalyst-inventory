"
Realizes item instances from its selected item definitions.
"
Class {
	#name : 'CGItemPool',
	#superclass : 'CGPool',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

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
	candidates isEmpty
		ifTrue: [ self error: 'No item in this pool satisfies the tier and generation requests' ].
	^ (candidates at: (CGPool randomIndexFor: candidates size using: aRandom))
		newInstanceAtLevel: aLevel
		tier: aTier
		using: aRandom
		requests: someRequests
]

{ #category : 'drawing' }
CGItemPool >> drawWith: aRandom requests: someRequests [
	| candidates |
	someRequests isEmpty
		ifTrue: [ ^ (self memberUsing: [ :size | CGPool randomIndexFor: size using: aRandom ])
				newInstanceUsing: aRandom
				requests: someRequests ].
	candidates := self membersForDraw
			select: [ :item | item canSatisfyGenerationRequests: someRequests ].
	candidates isEmpty
		ifTrue: [ self error: 'No item in this pool satisfies the generation requests' ].
	^ (candidates at: (CGPool randomIndexFor: candidates size using: aRandom))
		newInstanceUsing: aRandom
		requests: someRequests
]

{ #category : 'accessing' }
CGItemPool >> memberClass [
	^ CGItem
]

{ #category : 'drawing' }
CGItemPool >> resultFor: anItem [
	^ anItem newInstance
]
