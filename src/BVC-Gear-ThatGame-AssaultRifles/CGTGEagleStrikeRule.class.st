"
Builds Eagle Bearer’s Accuracy bonus during continuous fire.
"
Class {
	#name : 'CGTGEagleStrikeRule',
	#superclass : 'CGStatModifierRule',
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'encounter state' }
CGTGEagleStrikeRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	(anEvent weaponSwap ifNotNil: [ :swap | swap source == aWeapon ]) == true
		ifTrue: [ ^ nil ].
	anEvent source == aWeapon ifFalse: [ ^ previous ].
	anEvent kind == #weaponFiringStopped ifTrue: [ ^ nil ].
	anEvent kind == #weaponShot ifTrue: [ ^ (previous ifNil: [ 0 ]) + 1 min: 30 ].
	^ previous
]

{ #category : 'stats' }
CGTGEagleStrikeRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| shots bonus |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	shots := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	bonus := self contributions first.
	^ {CGStatContribution
			flat: shots * bonus magnitude
			to: bonus attribute
			scope: bonus scope}
]
