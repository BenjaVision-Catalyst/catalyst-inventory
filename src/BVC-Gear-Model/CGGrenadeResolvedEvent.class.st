"
Confirms the combined enemy defeats from one owned game grenade.
"
Class {
	#name : 'CGGrenadeResolvedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'defeats',
		'combatMode',
		'wearerArmor',
		'defeatedEnemies'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGrenadeResolvedEvent class >> confirmedFor: aGrenade armor: anArmorSnapshot defeats: count combatMode: aMode at: aTime [
	anArmorSnapshot class == CGArmorSnapshot
		ifFalse: [ self error: 'Expected the grenade owner’s confirmed armor' ].
	^ (self
		confirmedFor: aGrenade
		thrownBy: anArmorSnapshot wearer
		defeats: count
		combatMode: aMode
		at: aTime) initializeWearerArmor: anArmorSnapshot
]

{ #category : 'instance creation' }
CGGrenadeResolvedEvent class >> confirmedFor: aGrenade thrownBy: aWearer defeatedEnemies: someEnemies combatMode: aMode at: aTime [
	| targets |
	targets := someEnemies asArray.
	((targets noneSatisfy: #isNil)
		and: [ (IdentitySet withAll: targets) size = targets size ])
		ifFalse: [ self error: 'Expected distinct confirmed enemy defeats' ].
	^ (self
		confirmedFor: aGrenade
		thrownBy: aWearer
		defeats: targets size
		combatMode: aMode
		at: aTime) initializeDefeatedEnemies: targets
]

{ #category : 'instance creation' }
CGGrenadeResolvedEvent class >> confirmedFor: aGrenade thrownBy: aWearer defeats: aCount at: aTime [
	(aGrenade notNil and: [ aWearer notNil ])
		ifFalse: [ self error: 'Expected the game grenade and its owner' ].
	(aCount isInteger and: [ aCount >= 0 ])
		ifFalse: [ self error: 'Expected a nonnegative number of enemy defeats' ].
	^ (self
		confirmed: #grenadeResolved
		source: aGrenade
		target: aWearer
		at: aTime) initializeDefeats: aCount
]

{ #category : 'instance creation' }
CGGrenadeResolvedEvent class >> confirmedFor: aGrenade thrownBy: aWearer defeats: aCount combatMode: aMode at: aTime [
	^ (self
		confirmedFor: aGrenade
		thrownBy: aWearer
		defeats: aCount
		at: aTime) initializeCombatMode: aMode
]

{ #category : 'gameplay' }
CGGrenadeResolvedEvent >> defeatCountIn: aBuild [
	^ defeats
]

{ #category : 'gameplay' }
CGGrenadeResolvedEvent >> defeatCreditActor [
	^ self target
]

{ #category : 'gameplay' }
CGGrenadeResolvedEvent >> defeatedEnemiesIn: aBuild [
	^ defeatedEnemies ifNil: [ #() ] ifNotNil: [ defeatedEnemies copy ]
]

{ #category : 'facts' }
CGGrenadeResolvedEvent >> factAt: aName [
	aName == #grenadeDefeats ifTrue: [ ^ defeats ].
	aName == #combatMode ifTrue: [ ^ combatMode ].
	aName == #wearerArmor ifTrue: [ ^ wearerArmor ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGGrenadeResolvedEvent >> initializeCombatMode: aMode [
	(#(pve pvp) includes: aMode)
		ifFalse: [ self error: 'Expected PvE or PvP for a resolved grenade' ].
	combatMode := aMode.
	^ self
]

{ #category : 'initialization' }
CGGrenadeResolvedEvent >> initializeDefeatedEnemies: targets [
	defeatedEnemies := targets copy.
	^ self
]

{ #category : 'initialization' }
CGGrenadeResolvedEvent >> initializeDefeats: aCount [
	defeats := aCount.
	^ self
]

{ #category : 'initialization' }
CGGrenadeResolvedEvent >> initializeWearerArmor: anArmorSnapshot [
	anArmorSnapshot class == CGArmorSnapshot
		ifFalse: [ self error: 'Expected the wearer’s confirmed armor' ].
	wearerArmor := anArmorSnapshot.
	^ self
]
