Class {
	#name : 'CGGrenadeImpactEvent',
	#superclass : 'CGGameplayEvent',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGrenadeImpactEvent class >> confirmedOn: anEnemy from: aGrenade at: aTime [
	(anEnemy isNil or: [ aGrenade isNil ])
		ifTrue: [ self error: 'Expected an enemy hit by an attributed grenade effect' ].
	^ self
		confirmed: #grenadeImpact
		source: aGrenade
		target: anEnemy
		at: aTime
]
