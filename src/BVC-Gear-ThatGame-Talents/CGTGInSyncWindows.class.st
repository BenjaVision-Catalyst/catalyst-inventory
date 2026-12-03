"
The independent weapon and gadget expiry times of one carried weapon’s In Sync talent.
"
Class {
	#name : 'CGTGInSyncWindows',
	#superclass : 'Object',
	#instVars : [
		'weaponBonusUntil',
		'gadgetBonusUntil'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'instance creation' }
CGTGInSyncWindows class >> weaponBonusUntil: weaponExpiry gadgetBonusUntil: gadgetExpiry [
	^ self new
		initializeWeaponBonusUntil: weaponExpiry
		gadgetBonusUntil: gadgetExpiry
]

{ #category : 'testing' }
CGTGInSyncWindows >> gadgetBonusActiveAt: aTime [
	^ gadgetBonusUntil notNil and: [ aTime < gadgetBonusUntil ]
]

{ #category : 'initialization' }
CGTGInSyncWindows >> initializeWeaponBonusUntil: weaponExpiry gadgetBonusUntil: gadgetExpiry [
	weaponBonusUntil := weaponExpiry.
	gadgetBonusUntil := gadgetExpiry.
	^ self
]

{ #category : 'testing' }
CGTGInSyncWindows >> weaponBonusActiveAt: aTime [
	^ weaponBonusUntil notNil and: [ aTime < weaponBonusUntil ]
]

{ #category : 'accessing' }
CGTGInSyncWindows >> withGadgetBonusUntil: anExpiry [
	^ self class weaponBonusUntil: weaponBonusUntil gadgetBonusUntil: anExpiry
]

{ #category : 'accessing' }
CGTGInSyncWindows >> withWeaponBonusUntil: anExpiry [
	^ self class weaponBonusUntil: anExpiry gadgetBonusUntil: gadgetBonusUntil
]
