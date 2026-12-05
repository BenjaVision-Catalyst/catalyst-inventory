"
Game tuning for reticle spread, bloom recovery and recoil. Angular offsets are in game-view degrees.
"
Class {
	#name : 'CGWeaponAimProfile',
	#superclass : 'CFObject',
	#instVars : [
		'idleSpread',
		'maximumSpread',
		'bloomPerShot',
		'spreadRecovery',
		'recoilKick',
		'recoilRecovery'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGWeaponAimProfile class >> idleSpread: anIdle maximumSpread: aMaximum bloomPerShot: aBloom spreadRecovery: aSpreadRecovery recoilKick: aKick recoilRecovery: aRecoilRecovery [
	^ self new
		initializeIdleSpread: anIdle
		maximumSpread: aMaximum
		bloomPerShot: aBloom
		spreadRecovery: aSpreadRecovery
		recoilKick: aKick
		recoilRecovery: aRecoilRecovery
]

{ #category : 'accessing' }
CGWeaponAimProfile >> bloomPerShot [
	^ bloomPerShot
]

{ #category : 'accessing' }
CGWeaponAimProfile >> idleSpread [
	^ idleSpread
]

{ #category : 'initialization' }
CGWeaponAimProfile >> initializeIdleSpread: anIdle maximumSpread: aMaximum bloomPerShot: aBloom spreadRecovery: aSpreadRecovery recoilKick: aKick recoilRecovery: aRecoilRecovery [
	(aKick isKindOf: Point)
		ifFalse: [ self error: 'Expected a two-axis recoil kick' ].
	{anIdle.
		aMaximum.
		aBloom.
		aSpreadRecovery.
		aKick x.
		aKick y.
		aRecoilRecovery}
		do: [ :value |
			CGAttributeValue validateMagnitude: value.
			value < 0 ifTrue: [ self error: 'Expected nonnegative aim tuning' ] ].
	(anIdle <= aMaximum and: [ aSpreadRecovery > 0 and: [ aRecoilRecovery > 0 ] ])
		ifFalse: [ self error: 'Expected an ordered spread range and positive recovery' ].
	idleSpread := anIdle.
	maximumSpread := aMaximum.
	bloomPerShot := aBloom.
	spreadRecovery := aSpreadRecovery.
	recoilKick := aKick copy.
	recoilRecovery := aRecoilRecovery.
	^ self
]

{ #category : 'accessing' }
CGWeaponAimProfile >> maximumSpread [
	^ maximumSpread
]

{ #category : 'accessing' }
CGWeaponAimProfile >> recoilKick [
	^ recoilKick copy
]

{ #category : 'accessing' }
CGWeaponAimProfile >> recoilRecovery [
	^ recoilRecovery
]

{ #category : 'accessing' }
CGWeaponAimProfile >> spreadRecovery [
	^ spreadRecovery
]
