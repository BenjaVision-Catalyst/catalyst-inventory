"
Replaces concussion grenades and emits bounded secondary explosions on confirmed festive hits.
"
Class {
	#name : 'CGTGFireworksShowRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'gameplay' }
CGTGFireworksShowRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| radius fraction eligible |
	anEvent kind == #grenadeSelected
		ifTrue: [ ^ anEvent target == #concussionGrenade
				ifTrue: [ {CGGameplayEffect
							kind: #replaceGrenade
							target: anEvent source
							value: #festiveGrenade} ]
				ifFalse: [ #() ] ].
	anEvent kind == #festiveGrenadeHit ifFalse: [ ^ #() ].
	radius := anEvent combatMode == #pvp ifTrue: [ 10 ] ifFalse: [ 20 ].
	fraction := anEvent combatMode == #pvp ifTrue: [ 0.15 ] ifFalse: [ 1 ].
	eligible := (anEvent factAt: #nearbyEnemies)
			select: [ :entry | entry key ~~ anEvent target and: [ entry value <= radius ] ].
	^ (eligible first: (eligible size min: 2))
		collect: [ :entry | 
			CGGameplayEffect
				kind: #detonateFestiveGrenade
				target: entry key
				value: (anEvent factAt: #explosionReferenceDamage) * fraction
				confirms: #festiveExplosionResolved ]
]
