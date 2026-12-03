"
Bypasses reloads and grants reserve ammunition at each hundred enemy hits.
"
Class {
	#name : 'CGTGBulletHellRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-LightMachineGuns',
	#package : 'BVC-Gear-ThatGame-LightMachineGuns'
}

{ #category : 'testing' }
CGTGBulletHellRule >> countsHit: anEvent from: aWeapon [
	^ anEvent source == aWeapon and: [ anEvent hitEnemy ]
]

{ #category : 'evaluation' }
CGTGBulletHellRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| wearer recipients |
	((self countsHit: anEvent from: aWeapon)
		and: [ (aBuild ruleStateFor: self origin: aWeapon) = 99 ]) ifFalse: [ ^ #() ].
	wearer := (anEvent factAt: #attacker) ifNil: [ aBuild ].
	recipients := OrderedCollection with: wearer.
	(anEvent factAt: #allyDistances)
		ifNotNil: [ :allies | 
			allies
				do: [ :entry | (recipients identityIncludes: entry key) ifFalse: [ recipients add: entry key ] ] ].
	^ recipients
		collect: [ :recipient | 
			CGGameplayEffect
				kind: #replenishAmmoReserves
				target: recipient
				value: 100
				confirms: #ammoReservesReplenished ]
]

{ #category : 'encounter state' }
CGTGBulletHellRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	(self countsHit: anEvent from: aWeapon) ifFalse: [ ^ previous ].
	previous = 99 ifTrue: [ ^ nil ].
	^ (previous ifNil: [ 0 ]) + 1
]

{ #category : 'weapon properties' }
CGTGBulletHellRule >> usesMagazine [
	^ false
]
