Class {
	#name : 'CGTGTransfusionRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'gameplay' }
CGTGTransfusionRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| state amount ally effects bonus |
	anEvent source == aWeapon ifFalse: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	(anEvent shotHitEnemy and: [ state guaranteesHeadshotsAt: anEvent time ])
		ifTrue: [ ^ {CGGameplayEffect
					kind: #forceHeadshot
					target: aWeapon
					value: nil
					confirms: #weaponHit} ].
	amount := self repairAmountFor: anEvent state: state.
	amount = 0 ifTrue: [ ^ #() ].
	ally := (anEvent factAt: #repairTargetKind) == #ally.
	effects := OrderedCollection
			with: (CGGameplayEffect
					kind: (ally ifTrue: [ #repairArmor ] ifFalse: [ #repairGadget ])
					target: anEvent target
					value: amount
					confirms: (ally ifTrue: [ #armorRepaired ] ifFalse: [ #gadgetRepaired ])).
	ally
		ifTrue: [ bonus := (anEvent factAt: #gadgetRepairBonus)
					ifNil: [ self error: 'An ally repair needs the confirmed Gadget Repair bonus' ].
			bonus > 0
				ifTrue: [ effects
						add: (CGBonusArmorEffect
								on: anEvent target
								armorFraction: bonus * state count * 2
								forSeconds: 10) ] ].
	^ effects
]

{ #category : 'gameplay' }
CGTGTransfusionRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	| state |
	anEvent source == aWeapon ifFalse: [ ^ previous ].
	state := previous ifNil: [ CGTGTransfusionState empty ].
	(anEvent hitEnemy
		and: [ (anEvent factAt: #headshot) == true
				or: [ (anEvent factAt: #hitZone) == #head ] ])
		ifTrue: [ ^ state gainingStack ].
	(self repairAmountFor: anEvent state: state) > 0
		ifTrue: [ ^ state afterRepairAt: anEvent time ].
	^ previous
]

{ #category : 'private' }
CGTGTransfusionRule >> repairAmountFor: anEvent state: state [
	| damage |
	(anEvent kind == #weaponHit
		and: [ anEvent target notNil
				and: [ (anEvent factAt: #repairTargetKind) notNil and: [ state count > 0 ] ] ])
		ifFalse: [ ^ 0 ].
	damage := (anEvent factAt: #damage)
			ifNil: [ self error: 'Transfusion needs the confirmed shot damage' ].
	^ damage * state count / 2
]
