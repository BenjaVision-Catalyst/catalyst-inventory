"
One player's confirmed use by equipment type and earned expertise by canonical catalog item. Share this object across the player's gear sets.
"
Class {
	#name : 'CGPlayerGearProgression',
	#superclass : 'CFObject',
	#instVars : [
		'playerLevel',
		'useByType',
		'expertiseByDefinition',
		'creditedUseEvents'
	],
	#category : 'BVC-Gear-Runtime',
	#package : 'BVC-Gear-Runtime'
}

{ #category : 'instance creation' }
CGPlayerGearProgression class >> atPlayerLevel: aLevel [
	^ self new
		playerLevel: aLevel;
		yourself
]

{ #category : 'progression' }
CGPlayerGearProgression class >> maximumPlayerLevel [
	^ 100
]

{ #category : 'expertise' }
CGPlayerGearProgression >> awardExpertiseLevel: aLevel forDefinition: anItem [
	playerLevel = self class maximumPlayerLevel
		ifFalse: [ self error: 'Expertise opens at player level 100' ].
	(self isProficientWithType: anItem type)
		ifFalse: [ self error: 'Expertise requires proficiency with the item type' ].
	(aLevel isInteger and: [ aLevel between: 1 and: anItem maximumExpertiseLevel ])
		ifFalse: [ self error: 'The expertise level falls outside the item definition limits' ].
	aLevel < (self expertiseLevelForDefinition: anItem)
		ifTrue: [ self error: 'An expertise award cannot lower the earned level' ].
	expertiseByDefinition at: anItem expertiseDefinition put: aLevel.
	^ aLevel
]

{ #category : 'proficiency' }
CGPlayerGearProgression >> confirmedUseForType: anItemType [
	^ useByType at: anItemType ifAbsent: [ 0 ]
]

{ #category : 'expertise' }
CGPlayerGearProgression >> expertiseLevelFor: anItem [
	^ self expertiseLevelForDefinition: anItem item
]

{ #category : 'expertise' }
CGPlayerGearProgression >> expertiseLevelForDefinition: anItem [
	^ expertiseByDefinition at: anItem expertiseDefinition ifAbsent: [ 0 ]
]

{ #category : 'initialization' }
CGPlayerGearProgression >> initialize [
	super initialize.
	playerLevel := 1.
	useByType := IdentityDictionary new.
	expertiseByDefinition := IdentityDictionary new.
	creditedUseEvents := IdentitySet new
]

{ #category : 'proficiency' }
CGPlayerGearProgression >> isProficientWithType: anItemType [
	| target |
	target := anItemType proficiencyTarget.
	^ target notNil and: [ (self confirmedUseForType: anItemType) >= target ]
]

{ #category : 'accessing' }
CGPlayerGearProgression >> playerLevel [
	^ playerLevel
]

{ #category : 'accessing' }
CGPlayerGearProgression >> playerLevel: aLevel [
	(aLevel isInteger and: [ aLevel between: 1 and: self class maximumPlayerLevel ])
		ifFalse: [ self error: 'Player level must be an integer between 1 and 100' ].
	playerLevel := aLevel
]

{ #category : 'descriptions' }
CGPlayerGearProgression >> playerLevelDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #playerLevel;
		label: 'Player level';
		yourself
]

{ #category : 'proficiency' }
CGPlayerGearProgression >> recordConfirmedUse: anEvent [
	| amount type target previous updated |
	(creditedUseEvents includes: anEvent) ifTrue: [ ^ self ].
	amount := anEvent itemUseAmount.
	amount ifNil: [ self error: 'Expected a confirmed item use amount' ].
	type := anEvent source type.
	type ifNil: [ self error: 'Confirmed use needs an item type' ].
	target := type proficiencyTarget.
	target ifNil: [ ^ self ].
	previous := self confirmedUseForType: type.
	previous >= target ifTrue: [ ^ self ].
	updated := previous + amount min: target.
	useByType at: type put: updated.
	creditedUseEvents add: anEvent
]

{ #category : 'grade' }
CGPlayerGearProgression >> upgradeGradeOf: anItem to: aGrade [
	(aGrade isInteger
		and: [ aGrade between: anItem grade and: (self expertiseLevelFor: anItem) ])
		ifFalse: [ self error: 'An item grade upgrade must be within the earned expertise level' ].
	anItem grade: aGrade.
	^ aGrade
]
