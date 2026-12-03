Class {
	#name : 'CGPartyArmorRepairPickup',
	#superclass : 'CGGameplayEffect',
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGPartyArmorRepairPickup class >> at: anEnemy fraction: aFraction [
	CGAttributeValue validateMagnitude: aFraction.
	(anEnemy notNil and: [ aFraction > 0 and: [ aFraction <= 1 ] ])
		ifFalse: [ self error: 'Expected a defeated enemy and a positive armor repair fraction' ].
	^ self
		kind: #spawnPartyArmorRepairPickup
		target: anEnemy
		value: aFraction
		confirms: #partyArmorRepairPickupCollected
]

{ #category : 'accessing' }
CGPartyArmorRepairPickup >> armorRepairFraction [
	^ self value
]

{ #category : 'confirmation' }
CGPartyArmorRepairPickup >> effectsForConfirmation: anEvent [
	| party |
	party := (anEvent factAt: #partyArmorMaximums)
			ifNil: [ self
					error: 'Confirm the pickup with the affected party members and their maximum armor' ].
	^ party
		collect: [ :entry | 
			CGGameplayEffect
				kind: #repairArmor
				target: entry key
				value: entry value * self armorRepairFraction
				confirms: #armorRepaired ]
]

{ #category : 'accessing' }
CGPartyArmorRepairPickup >> grantsBonusArmor [
	^ false
]
