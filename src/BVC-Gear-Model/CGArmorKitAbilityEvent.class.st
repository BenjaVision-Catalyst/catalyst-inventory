Class {
	#name : 'CGArmorKitAbilityEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'armor',
		'combatMode'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGArmorKitAbilityEvent class >> confirmedWith: aSnapshot combatMode: aMode at: aTime [
	(aSnapshot class == CGArmorSnapshot and: [ #(pve pvp) includes: aMode ])
		ifFalse: [ self error: 'Expected confirmed wearer armor and combat mode' ].
	^ (self
		confirmed: #armorKitAbilityUsed
		source: aSnapshot wearer
		target: nil
		at: aTime) initializeArmor: aSnapshot combatMode: aMode
]

{ #category : 'accessing' }
CGArmorKitAbilityEvent >> factAt: aName [
	aName == #wearerArmor ifTrue: [ ^ armor ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGArmorKitAbilityEvent >> initializeArmor: aSnapshot combatMode: aMode [
	armor := aSnapshot.
	combatMode := aMode.
	^ self
]
