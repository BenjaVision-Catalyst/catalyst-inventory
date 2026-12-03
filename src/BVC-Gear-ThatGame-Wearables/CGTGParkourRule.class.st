Class {
	#name : 'CGTGParkourRule',
	#superclass : 'CGTGArmorGrantRule',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'gameplay' }
CGTGParkourRule >> effectsFor: anEvent in: aBuild origin: kneepads [
	| effects armor sourceWeapon activeWeapons mode fraction duration |
	(#(vault coverToCover) includes: (anEvent factAt: #traversalAction))
		ifFalse: [ ^ #() ].
	effects := OrderedCollection new.
	sourceWeapon := anEvent factAt: #drawnWeapon.
	(sourceWeapon isNil and: [ anEvent kind == #coverChanged ])
		ifTrue: [ activeWeapons := aBuild activeHandheldItems
					select: [ :item | item item isWeapon ].
			activeWeapons size = 1 ifTrue: [ sourceWeapon := activeWeapons first ] ].
	((aBuild includesEquippedWeapon: sourceWeapon)
		and: [ aBuild equipmentSlots isEmpty
				or: [ aBuild activeHandheldItems identityIncludes: sourceWeapon ] ])
		ifTrue: [ effects
				add: (CGTGParkourReloadEffect
						kind: #refillMagazine
						target: sourceWeapon
						value: nil
						confirms: #weaponReloaded) ].
	armor := anEvent factAt: #wearerArmor.
	armor
		ifNotNil: [ mode := aBuild combatModeForEvent: anEvent.
			fraction := mode == #pvp ifTrue: [ 0.30 ] ifFalse: [ 0.25 ].
			duration := mode == #pvp ifTrue: [ 3 ] ifFalse: [ 5 ].
			effects
				add: (self
						grantTo: armor wearer
						points: armor maximum * fraction
						forSeconds: duration) ].
	^ effects
]
