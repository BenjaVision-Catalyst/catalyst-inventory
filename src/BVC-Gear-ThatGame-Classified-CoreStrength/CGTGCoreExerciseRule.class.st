Class {
	#name : 'CGTGCoreExerciseRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'weaponCore',
		'weaponDamage',
		'weaponDamageGroup',
		'armour',
		'utility',
		'gadgetEfficiency',
		'referenceArmour',
		'referenceWeaponDamage',
		'chestTalent'
	],
	#category : 'BVC-Gear-ThatGame-Classified-CoreStrength',
	#package : 'BVC-Gear-ThatGame-Classified-CoreStrength'
}

{ #category : 'private' }
CGTGCoreExerciseRule >> amountFrom: coreTypes excluding: aType reference: aMagnitude fraction: fraction [
	^ (coreTypes count: [ :each | each ~~ aType ]) * aMagnitude * fraction
]

{ #category : 'catalog support' }
CGTGCoreExerciseRule >> catalogDependencies [
	^ {weaponCore.
		weaponDamage.
		weaponDamageGroup.
		armour.
		utility.
		gadgetEfficiency.
		chestTalent}
]

{ #category : 'initialization' }
CGTGCoreExerciseRule >> chestTalent: aTalent [
	chestTalent := aTalent
]

{ #category : 'gameplay' }
CGTGCoreExerciseRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	^ #()
]

{ #category : 'private' }
CGTGCoreExerciseRule >> equippedCoreTypesIn: aBuild [
	| values |
	values := (aBuild equippedItems select: [ :piece | piece item isGear ])
			flatCollect: [ :piece | piece fixedAttributes , (piece majorAttributeRolls collect: #value) ].
	^ (values collect: #attribute)
		select: [ :attribute | attribute == weaponCore or: [ attribute == armour or: [ attribute == utility ] ] ]
]

{ #category : 'initialization' }
CGTGCoreExerciseRule >> referenceWeaponDamage: aFraction armour: points [
	referenceWeaponDamage := aFraction.
	referenceArmour := points
]

{ #category : 'gameplay' }
CGTGCoreExerciseRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| coreTypes fraction pvp efficiency |
	coreTypes := self equippedCoreTypesIn: aBuild.
	coreTypes ifEmpty: [ ^ #() ].
	pvp := aContext effectiveCombatMode == #pvp.
	fraction := self
			transferFractionInPvp: pvp
			upgraded: (anActivation activeTalents identityIncludes: chestTalent).
	efficiency := pvp ifTrue: [ 0.10 ] ifFalse: [ 0.15 ].
	^ {CGStatContribution
			groupBonus: (self
					amountFrom: coreTypes
					excluding: weaponCore
					reference: referenceWeaponDamage
					fraction: fraction)
			to: weaponDamage
			group: weaponDamageGroup
			scope: CGStatScope unrestricted.
		CGStatContribution
			flat: (self
					amountFrom: coreTypes
					excluding: armour
					reference: referenceArmour
					fraction: fraction)
			to: armour
			scope: CGStatScope unrestricted.
		CGStatContribution
			flat: (self
					amountFrom: coreTypes
					excluding: utility
					reference: efficiency
					fraction: fraction)
			to: gadgetEfficiency
			scope: CGStatScope unrestricted}
]

{ #category : 'private' }
CGTGCoreExerciseRule >> transferFractionInPvp: pvp upgraded: upgraded [
	^ pvp
		ifTrue: [ upgraded ifTrue: [ 0.25 ] ifFalse: [ 0.15 ] ]
		ifFalse: [ upgraded ifTrue: [ 0.75 ] ifFalse: [ 0.40 ] ]
]

{ #category : 'initialization' }
CGTGCoreExerciseRule >> weaponCore: aCore weaponDamage: aDamage damageGroup: aGroup armour: anArmour utility: aUtility efficiency: anEfficiency [
	weaponCore := aCore.
	weaponDamage := aDamage.
	weaponDamageGroup := aGroup.
	armour := anArmour.
	utility := aUtility.
	gadgetEfficiency := anEfficiency
]
