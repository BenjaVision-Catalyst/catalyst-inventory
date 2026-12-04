Class {
	#name : 'CGGrenade',
	#superclass : 'CGItem',
	#instVars : [
		'statuses',
		'delivery',
		'targetKind',
		'statusDuration',
		'damages'
	],
	#category : 'BVC-Gear-Model-Items',
	#package : 'BVC-Gear-Model',
	#tag : 'Items'
}

{ #category : 'accessing' }
CGGrenade class >> itemTypeClass [
	^ CGGrenadeType
]

{ #category : 'testing' }
CGGrenade >> acceptsImpactKind: aKind [
	^ targetKind == #anyTarget or: [ targetKind == aKind ]
]

{ #category : 'accessing' }
CGGrenade >> damages [
	^ damages
]

{ #category : 'accessing' }
CGGrenade >> delivery [
	^ delivery
]

{ #category : 'testing' }
CGGrenade >> isGrenade [
	^ true
]

{ #category : 'accessing' }
CGGrenade >> statusDuration [
	^ statusDuration
]

{ #category : 'accessing' }
CGGrenade >> statuses [
	^ statuses ifNil: [ #() ] ifNotNil: [ :presentValue | presentValue copy ]
]

{ #category : 'configuration' }
CGGrenade >> statuses: someStatuses delivery: aDelivery targetKind: aTargetKind duration: aDuration damages: aBoolean [
	self requireCatalogDraft.
	statuses := someStatuses asArray copy.
	delivery := aDelivery.
	targetKind := aTargetKind.
	statusDuration := aDuration.
	damages := aBoolean
]

{ #category : 'accessing' }
CGGrenade >> targetKind [
	^ targetKind
]
