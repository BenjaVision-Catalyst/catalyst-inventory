"
Redirects half of pending weapon damage to one eligible nearby enemy.
"
Class {
	#name : 'CGTGBewilderedRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'gameplay' }
CGTGBewilderedRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| points other |
	(anEvent kind == #weaponDamageAllocation
		and: [ (aBuild includesEquippedWeapon: anEvent source)
				and: [ (anEvent factAt: #damageLayer) ~~ #armorPlate ] ]) ifFalse: [ ^ #() ].
	points := anEvent factAt: #damage.
	points <= 0 ifTrue: [ ^ #() ].
	other := (anEvent factAt: #nearbyEnemies)
			detect: [ :entry | entry key ~~ anEvent target and: [ entry value <= 30 ] ]
			ifNone: [ ^ #() ].
	^ {CGWeaponDamageRedirectEffect
			from: anEvent target
			to: other key
			originalDamage: points
			redirecting: points / 2}
]
