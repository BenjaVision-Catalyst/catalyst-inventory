"
Issues bonus armor against the confirmed maximum armor of the wearer.
"
Class {
	#name : 'CGTGArmorGrantRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGArmorGrantRule >> grantTo: anActor points: points forSeconds: duration [
	^ (CGGameplayEffect
		kind: #grantBonusArmorPoints
		target: anActor
		value: points
		confirms: #bonusArmorGranted) initializeDurationSeconds: duration
]

{ #category : 'profiles' }
CGTGArmorGrantRule >> profileFor: aMode [
	^ aMode == #pvp ifTrue: [ pvp ] ifFalse: [ pve ]
]

{ #category : 'configuring' }
CGTGArmorGrantRule >> pve: pveProfile pvp: pvpProfile [
	self requireCatalogDraft.
	pve := pveProfile asArray copy.
	pvp := pvpProfile asArray copy
]

{ #category : 'encounter state' }
CGTGArmorGrantRule >> stateFrom: previous during: aPeriod [
	^ (previous notNil and: [ previous key == aPeriod ]) ifTrue: [ previous value ]
]
