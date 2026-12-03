"
An authored weapon definition.
"
Class {
	#name : 'CGWeapon',
	#superclass : 'CGTool',
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'accessing' }
CGWeapon class >> itemTypeClass [
	^ CGWeaponType
]

{ #category : 'testing' }
CGWeapon >> canShareTalents [
	^ (self allowsTier: CGItemTier exotic) not
		and: [ self talentSlots anySatisfy: [ :slot | slot talentPool notNil ] ]
]

{ #category : 'gameplay' }
CGWeapon >> damage: anAmount afterFalloff: aMultiplier [
	CGAttributeValue validateMagnitude: anAmount.
	CGAttributeValue validateMagnitude: aMultiplier.
	(anAmount >= 0 and: [ aMultiplier between: 0 and: 1 ])
		ifFalse: [ self
				error: 'Expected nonnegative damage and a falloff factor from zero to one' ].
	^ self hasDamageFalloff
		ifTrue: [ anAmount * aMultiplier ]
		ifFalse: [ anAmount ]
]

{ #category : 'gameplay' }
CGWeapon >> fireMode [
	^ nil
]

{ #category : 'gameplay' }
CGWeapon >> hasDamageFalloff [
	^ true
]

{ #category : 'testing' }
CGWeapon >> isWeapon [
	^ true
]

{ #category : 'gameplay' }
CGWeapon >> roundsPerTrigger [
	^ 1
]
