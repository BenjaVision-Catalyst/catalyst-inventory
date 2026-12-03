Class {
	#name : 'CGGrenadeImpactEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'targetKind'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGrenadeImpactEvent class >> confirmedOn: aTarget from: aGrenade at: aTime [
	^ self
		confirmedOn: aTarget
		kind: #enemy
		from: aGrenade
		at: aTime
]

{ #category : 'instance creation' }
CGGrenadeImpactEvent class >> confirmedOn: aTarget kind: aTargetKind from: aGrenade at: aTime [
	(aTarget isNil or: [ aGrenade isNil ])
		ifTrue: [ self error: 'Expected a target hit by an attributed grenade effect' ].
	(#(enemy electricalAbility ally) includes: aTargetKind)
		ifFalse: [ self error: 'Expected the confirmed grenade impact target kind' ].
	^ (self
		confirmed: #grenadeImpact
		source: aGrenade
		target: aTarget
		at: aTime) initializeTargetKind: aTargetKind
]

{ #category : 'accessing' }
CGGrenadeImpactEvent >> factAt: aName [
	aName == #targetKind ifTrue: [ ^ targetKind ifNil: [ #enemy ] ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGrenadeImpactEvent >> initializeTargetKind: aKind [
	targetKind := aKind.
	^ self
]
