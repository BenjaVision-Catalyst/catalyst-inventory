Class {
	#name : 'CGTGUmbraState',
	#superclass : 'CFObject',
	#instVars : [
		'wearer',
		'coverState',
		'inCombat',
		'sprinting',
		'advancedAt',
		'combatMode',
		'armourStacks',
		'weaponStacks'
	],
	#category : 'BVC-Gear-ThatGame-Classified-UmbraInitiative',
	#package : 'BVC-Gear-ThatGame-Classified-UmbraInitiative'
}

{ #category : 'instance creation' }
CGTGUmbraState class >> mode: aMode at: aTime observing: aCoverEvent [
	^ self new
		initializeMode: aMode
		at: aTime
		observing: aCoverEvent
]

{ #category : 'stacking' }
CGTGUmbraState >> advanceTo: aTime armorGain: armorGain weaponGain: weaponGain [
	| seconds consumed |
	armourStacks := armourStacks min: 5 * armorGain.
	weaponStacks := weaponStacks min: 5 * weaponGain.
	seconds := (aTime - advancedAt) floor.
	seconds = 0 ifTrue: [ ^ 0 ].
	advancedAt := advancedAt + seconds.
	coverState == #inCover
		ifTrue: [ consumed := armourStacks min: 10 * seconds.
			armourStacks := armourStacks - consumed.
			weaponStacks := 5 * weaponGain min: weaponStacks + (weaponGain * seconds).
			^ consumed ].
	(self isOutOfCover and: [ inCombat ])
		ifTrue: [ armourStacks := 5 * armorGain min: armourStacks + (armorGain * seconds) ].
	weaponStacks := 0 max: weaponStacks - (self weaponDecayPerSecond * seconds).
	^ 0
]

{ #category : 'accessing' }
CGTGUmbraState >> armourStacks [
	^ armourStacks
]

{ #category : 'accessing' }
CGTGUmbraState >> combatMode [
	^ combatMode
]

{ #category : 'initialization' }
CGTGUmbraState >> initializeMode: aMode at: aTime observing: aCoverEvent [
	combatMode := aMode.
	advancedAt := aTime.
	armourStacks := 0.
	weaponStacks := 0.
	wearer := aCoverEvent ifNotNil: [ :presentValue | presentValue source ].
	coverState := aCoverEvent ifNotNil: [ aCoverEvent factAt: #coverState ].
	inCombat := aCoverEvent notNil and: [ (aCoverEvent factAt: #inCombat) == true ].
	sprinting := false.
	^ self
]

{ #category : 'testing' }
CGTGUmbraState >> isOutOfCover [
	^ coverState notNil and: [ coverState ~~ #inCover ]
]

{ #category : 'observing' }
CGTGUmbraState >> observe: anEvent [
	| newCover newCombat newSprinting |
	(#(coverChanged wearerMovementChanged) includes: anEvent kind)
		ifTrue: [ wearer := anEvent source ].
	newCover := (anEvent factAt: #coverState) ifNil: [ coverState ].
	newCombat := anEvent kind == #combatEnded
			ifTrue: [ false ]
			ifFalse: [ (anEvent factAt: #inCombat) ifNil: [ inCombat ] ].
	newSprinting := (anEvent factAt: #sprinting) ifNil: [ sprinting ].
	(newCover ~~ coverState
		or: [ newCombat ~~ inCombat or: [ newSprinting ~~ sprinting ] ])
		ifTrue: [ advancedAt := anEvent time ].
	coverState := newCover.
	inCombat := newCombat.
	sprinting := newSprinting
]

{ #category : 'stacking' }
CGTGUmbraState >> weaponDecayPerSecond [
	^ combatMode == #pvp
		ifTrue: [ sprinting ifTrue: [ 5 ] ifFalse: [ 10 ] ]
		ifFalse: [ sprinting ifTrue: [ 1 ] ifFalse: [ 2 ] ]
]

{ #category : 'accessing' }
CGTGUmbraState >> weaponStacks [
	^ weaponStacks
]

{ #category : 'accessing' }
CGTGUmbraState >> wearer [
	^ wearer
]
