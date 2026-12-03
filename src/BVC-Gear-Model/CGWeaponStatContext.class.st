"
Supplies verified weapon and target facts to stat calculations.
"
Class {
	#name : 'CGWeaponStatContext',
	#superclass : 'CGStatContext',
	#instVars : [
		'distanceMetres',
		'magazineCapacity',
		'roundsRemaining',
		'targetingWearer',
		'statusAffected',
		'targetStatuses',
		'headshot',
		'targetArmourAndHealthFraction',
		'gadgetTier',
		'target',
		'armorPlateHit',
		'targetInCover',
		'firingStyle'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'weapon facts' }
CGWeaponStatContext >> armorPlateHit [
	^ armorPlateHit
]

{ #category : 'weapon facts' }
CGWeaponStatContext >> armorPlateHit: aBoolean [
	(#(true false) includes: aBoolean)
		ifFalse: [ self error: 'Expected a confirmed armor plate fact' ].
	armorPlateHit := aBoolean
]

{ #category : 'accessing' }
CGWeaponStatContext >> damageTarget [
	^ super damageTarget ifNil: [ target ]
]

{ #category : 'accessing' }
CGWeaponStatContext >> distanceMetres [
	^ distanceMetres
]

{ #category : 'accessing' }
CGWeaponStatContext >> distanceMetres: aDistance [
	CGAttributeValue validateMagnitude: aDistance.
	aDistance < 0 ifTrue: [ self error: 'Target distance must be nonnegative' ].
	distanceMetres := aDistance
]

{ #category : 'accessing' }
CGWeaponStatContext >> firingStyle [
	^ firingStyle ifNil: [ #aimed ]
]

{ #category : 'accessing' }
CGWeaponStatContext >> firingStyle: aStyle [
	(#(aimed hipFire blindFire) includes: aStyle)
		ifFalse: [ self error: 'Expected aimed, hip-fire or blind-fire' ].
	firingStyle := aStyle
]

{ #category : 'accessing' }
CGWeaponStatContext >> gadgetTier [
	^ gadgetTier
]

{ #category : 'accessing' }
CGWeaponStatContext >> gadgetTier: aTier [
	(aTier isInteger and: [ aTier between: 0 and: 6 ])
		ifFalse: [ self error: 'Expected a gadget tier from zero through six' ].
	gadgetTier := aTier
]

{ #category : 'accessing' }
CGWeaponStatContext >> headshot [
	^ headshot
]

{ #category : 'accessing' }
CGWeaponStatContext >> headshot: answer [
	(#(nil true false) includes: answer)
		ifFalse: [ self error: 'The headshot fact must be true, false or unknown' ].
	headshot := answer
]

{ #category : 'accessing' }
CGWeaponStatContext >> magazineCapacity [
	^ magazineCapacity
]

{ #category : 'accessing' }
CGWeaponStatContext >> magazineCapacity: aCapacity remaining: rounds [
	(aCapacity isInteger
		and: [ aCapacity > 0
				and: [ rounds isInteger and: [ rounds between: 0 and: aCapacity ] ] ])
		ifFalse: [ self error: 'Invalid magazine capacity or remaining rounds' ].
	magazineCapacity := aCapacity.
	roundsRemaining := rounds
]

{ #category : 'accessing' }
CGWeaponStatContext >> roundsRemaining [
	^ roundsRemaining
]

{ #category : 'accessing' }
CGWeaponStatContext >> statusAffected [
	^ statusAffected
]

{ #category : 'accessing' }
CGWeaponStatContext >> statusAffected: answer [
	(#(nil true false) includes: answer)
		ifFalse: [ self error: 'A target fact must be true, false or unknown' ].
	statusAffected := answer
]

{ #category : 'accessing' }
CGWeaponStatContext >> target [
	^ target
]

{ #category : 'accessing' }
CGWeaponStatContext >> target: aTarget [
	target := aTarget
]

{ #category : 'target facts' }
CGWeaponStatContext >> targetArmourAndHealthFraction [
	^ targetArmourAndHealthFraction
]

{ #category : 'target facts' }
CGWeaponStatContext >> targetArmourAndHealthRemaining: remaining maximum: total [
	CGAttributeValue validateMagnitude: remaining.
	CGAttributeValue validateMagnitude: total.
	(total > 0 and: [ remaining between: 0 and: total ])
		ifFalse: [ self
				error: 'Expected remaining armour and health within the positive target maximum' ].
	targetArmourAndHealthFraction := remaining / total
]

{ #category : 'target facts' }
CGWeaponStatContext >> targetInCover [
	^ targetInCover
]

{ #category : 'target facts' }
CGWeaponStatContext >> targetInCover: aBoolean [
	(#(nil true false) includes: aBoolean)
		ifFalse: [ self error: 'Expected a confirmed target cover fact or nil' ].
	targetInCover := aBoolean
]

{ #category : 'private - target facts' }
CGWeaponStatContext >> targetStatusSet [
	"Older weapon contexts kept their statuses on this subclass."

	^ super targetStatusSet ifNil: [ targetStatuses ]
]

{ #category : 'accessing' }
CGWeaponStatContext >> targetingWearer [
	^ targetingWearer
]

{ #category : 'accessing' }
CGWeaponStatContext >> targetingWearer: answer [
	(#(nil true false) includes: answer)
		ifFalse: [ self error: 'A target fact must be true, false or unknown' ].
	targetingWearer := answer
]

{ #category : 'accessing' }
CGWeaponStatContext >> weaponContext [
	^ self
]
