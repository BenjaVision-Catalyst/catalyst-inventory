Class {
	#name : 'CGArmorBrokenEvent',
	#superclass : 'CGGameplayEvent',
	#instVars : [
		'wearerArmor'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGArmorBrokenEvent class >> confirmedFor: aRecipient wearerArmor: aSnapshot at: aTime [
	(aRecipient notNil and: [ aSnapshot class == CGArmorSnapshot ])
		ifFalse: [ self
				error: 'Expected the ally or wearer with broken armor and the wearer armor snapshot' ].
	^ (self
		confirmed: #armorBroken
		source: aSnapshot wearer
		target: aRecipient
		at: aTime) initializeWearerArmor: aSnapshot
]

{ #category : 'accessing' }
CGArmorBrokenEvent >> factAt: name [
	name == #wearerArmor ifTrue: [ ^ wearerArmor ].
	^ super factAt: name
]

{ #category : 'initialization' }
CGArmorBrokenEvent >> initializeWearerArmor: aSnapshot [
	wearerArmor := aSnapshot.
	^ self
]
