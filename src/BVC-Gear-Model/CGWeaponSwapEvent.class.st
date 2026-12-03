"
A confirmed swap between distinct weapons, with an optional selected source for an exclusive swap talent.
"
Class {
	#name : 'CGWeaponSwapEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'talentSource',
		'talentSelectionInitialized',
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWeaponSwapEvent class >> confirmedFrom: outgoing to: incoming applyingTalentFrom: selectedWeapon at: aTime [
	(outgoing notNil and: [ incoming notNil and: [ outgoing ~~ incoming ] ])
		ifFalse: [ self error: 'A weapon swap needs two distinct weapons' ].
	(selectedWeapon isNil
		or: [ selectedWeapon == outgoing or: [ selectedWeapon == incoming ] ])
		ifFalse: [ self error: 'The talent source must be one of the swapped weapons' ].
	^ (self
		confirmed: #weaponSwapped
		source: outgoing
		target: incoming
		at: aTime) initializeTalentSource: selectedWeapon
]

{ #category : 'instance creation' }
CGWeaponSwapEvent class >> confirmedFrom: outgoing to: incoming applyingTalentFrom: selectedWeapon combatMode: aMode at: aTime [
	^ (self
		confirmedFrom: outgoing
		to: incoming
		applyingTalentFrom: selectedWeapon
		at: aTime) initializeCombatMode: aMode
]

{ #category : 'instance creation' }
CGWeaponSwapEvent class >> confirmedFrom: outgoing to: incoming at: aTime [
	^ self
		confirmedFrom: outgoing
		to: incoming
		applyingTalentFrom: nil
		at: aTime
]

{ #category : 'facts' }
CGWeaponSwapEvent >> factAt: aName [
	aName == #combatMode ifTrue: [ ^ combatMode ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGWeaponSwapEvent >> initializeCombatMode: aMode [
	(#(pve pvp) includes: aMode)
		ifFalse: [ self error: 'Expected PvE or PvP for a confirmed weapon swap' ].
	combatMode := aMode.
	^ self
]

{ #category : 'initialization' }
CGWeaponSwapEvent >> initializeTalentSource: aWeapon [
	talentSelectionInitialized == true
		ifTrue: [ self error: 'The confirmed swap already has its talent selection' ].
	talentSource := aWeapon.
	talentSelectionInitialized := true.
	^ self
]

{ #category : 'talent selection' }
CGWeaponSwapEvent >> talentSourceMatching: aBlock [
	| candidates |
	candidates := {self source.
			self target} select: aBlock.
	candidates ifEmpty: [ ^ nil ].
	talentSource
		ifNotNil: [ (candidates identityIncludes: talentSource)
				ifFalse: [ self error: 'The selected weapon does not grant this swap bonus' ].
			^ talentSource ].
	candidates size > 1
		ifTrue: [ self error: 'Select the weapon granting the swap bonus' ].
	^ candidates first
]

{ #category : 'weapon events' }
CGWeaponSwapEvent >> weaponSwap [
	^ self
]
