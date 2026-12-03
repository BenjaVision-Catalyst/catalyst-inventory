"
Requests an armour repair for the wearer and allies on a damaging critical hit.
"
Class {
	#name : 'CGTGCaduceusRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'evaluation' }
CGTGCaduceusRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| damage wearer recipients |
	(anEvent kind == #weaponHit
		and: [ anEvent source == aWeapon
				and: [ anEvent target notNil and: [ (anEvent factAt: #critical) == true ] ] ])
		ifFalse: [ ^ #() ].
	damage := (anEvent factAt: #damage) ifNil: [ ^ #() ].
	damage > 0 ifFalse: [ ^ #() ].
	wearer := (anEvent factAt: #attacker) ifNil: [ aBuild ].
	recipients := OrderedCollection with: wearer.
	(anEvent factAt: #allyDistances)
		ifNotNil: [ :allies | 
			allies
				do: [ :entry | entry key ~~ wearer ifTrue: [ recipients add: entry key ] ] ].
	^ recipients
		collect: [ :recipient | 
			CGGameplayEffect
				kind: #repairArmorPoints
				target: recipient
				value: damage * 0.015
				confirms: #armorPointsRepaired ]
]
