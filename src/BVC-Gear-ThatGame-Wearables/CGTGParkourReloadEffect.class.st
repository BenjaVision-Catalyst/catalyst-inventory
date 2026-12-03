Class {
	#name : 'CGTGParkourReloadEffect',
	#superclass : 'CGGameplayEffect',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'gameplay' }
CGTGParkourReloadEffect >> confirmedAt: aTime [
	self error: 'Confirm a Parkour reload with the observed magazine facts'
]

{ #category : 'gameplay' }
CGTGParkourReloadEffect >> confirmedAt: aTime reloadFacts: facts [
	(self event notNil and: [ aTime >= self event time ])
		ifFalse: [ self error: 'Expected an issued Parkour reload' ].
	^ CGWeaponReloadEvent
		confirmedFrom: self target
		at: aTime
		facts: {#wearer -> self event source.
				#viaParkour -> true} , facts
		cause: self
]
