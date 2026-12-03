Class {
	#name : 'CGPartyArmorPickupCollectedEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'partyArmorMaximums'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGPartyArmorPickupCollectedEvent class >> confirmedPickup: anEffect collectedBy: aCollector partyArmor: someAmounts at: aTime [
	(anEffect notNil
		and: [ anEffect confirmationKind == #partyArmorRepairPickupCollected ])
		ifFalse: [ self error: 'Expected an issued party armor repair pickup' ].
	^ (self
		confirmed: #partyArmorRepairPickupCollected
		source: anEffect target
		target: aCollector
		at: aTime
		cause: anEffect) initializePartyArmor: someAmounts
]

{ #category : 'accessing' }
CGPartyArmorPickupCollectedEvent >> factAt: aName [
	aName == #partyArmorMaximums
		ifTrue: [ ^ partyArmorMaximums collect: [ :entry | entry key -> entry value ] ].
	^ super factAt: aName
]

{ #category : 'initialization' }
CGPartyArmorPickupCollectedEvent >> initializePartyArmor: someAmounts [
	| seen |
	partyArmorMaximums ifNotNil: [ self error: 'Party armor is already recorded' ].
	someAmounts isSequenceable
		ifFalse: [ self
				error: 'Expected an ordered list of party members and their maximum armor' ].
	seen := IdentitySet new.
	partyArmorMaximums := someAmounts asArray
			collect: [ :entry | 
				| member armor |
				member := entry key.
				armor := entry value.
				CGAttributeValue validateMagnitude: armor.
				(member isNil or: [ (seen includes: member) or: [ armor < 0 ] ])
					ifTrue: [ self error: 'Expected unique party members with nonnegative maximum armor' ].
				seen add: member.
				member -> armor ].
	(seen includes: self target)
		ifFalse: [ self error: 'Expected the collector in the confirmed party' ].
	^ self
]
