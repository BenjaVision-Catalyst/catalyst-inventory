"
Confirms damage taken by a deployed Shield and the wearer's armor and allies.
"
Class {
	#name : 'CGShieldDamagedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'damage',
		'armor',
		'allies',
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGShieldDamagedEvent class >> confirmedFor: aShield amount: anAmount armor: anArmorSnapshot allies: otherPlayers combatMode: aMode at: aTime [
	(aShield notNil and: [ aShield item isGadget and: [ aShield type isShield ] ])
		ifFalse: [ self error: 'Expected the damaged Shield' ].
	anArmorSnapshot class == CGArmorSnapshot
		ifFalse: [ self error: 'Expected the wearer’s confirmed armor' ].
	^ (self
		confirmed: #shieldDamaged
		source: aShield
		target: anArmorSnapshot wearer
		at: aTime)
		initializeDamage: anAmount
		armor: anArmorSnapshot
		allies: otherPlayers
		combatMode: aMode
]

{ #category : 'facts' }
CGShieldDamagedEvent >> factAt: aName [
	aName == #shieldDamage ifTrue: [ ^ damage ].
	aName == #wearerArmor ifTrue: [ ^ armor ].
	aName == #alliedRecipients ifTrue: [ ^ allies copy ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGShieldDamagedEvent >> initializeDamage: anAmount armor: anArmorSnapshot allies: otherPlayers combatMode: aMode [
	CGAttributeValue validateMagnitude: anAmount.
	anAmount < 0 ifTrue: [ self error: 'Expected nonnegative Shield damage' ].
	(#(pve pvp) includes: aMode)
		ifFalse: [ self error: 'Expected PvE or PvP for Shield damage' ].
	(otherPlayers anySatisfy: #isNil)
		ifTrue: [ self error: 'Expected confirmed allied recipients' ].
	allies := (otherPlayers reject: [ :actor | actor == anArmorSnapshot wearer ])
			asArray copy.
	(IdentitySet withAll: allies) size = allies size
		ifFalse: [ self error: 'List each ally once' ].
	armor := anArmorSnapshot.
	damage := anAmount.
	combatMode := aMode.
	^ self
]
