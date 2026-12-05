"
Per-weapon aim state. Its current angular cone is shared by the reticle and shot sampling.
"
Class {
	#name : 'CGWeaponAimState',
	#superclass : 'CFObject',
	#instVars : [
		'profile',
		'bloom',
		'recoil'
	],
	#category : 'BVC-Gear-Runtime',
	#package : 'BVC-Gear-Runtime'
}

{ #category : 'instance creation' }
CGWeaponAimState class >> profile: aProfile [
	^ self new initializeProfile: aProfile
]

{ #category : 'simulation' }
CGWeaponAimState >> advanceBy: seconds using: handling [
	CGAttributeValue validateMagnitude: seconds.
	seconds < 0 ifTrue: [ self error: 'Expected elapsed time' ].
	bloom := bloom - (seconds * profile spreadRecovery * (1 + handling accuracy))
			max: 0.
	recoil := recoil * (seconds * profile recoilRecovery) negated exp
]

{ #category : 'initialization' }
CGWeaponAimState >> initializeProfile: aProfile [
	(aProfile isKindOf: CGWeaponAimProfile)
		ifFalse: [ self error: 'Expected a weapon aim profile' ].
	profile := aProfile.
	bloom := 0.
	recoil := 0 @ 0.
	^ self
]

{ #category : 'simulation' }
CGWeaponAimState >> recordShotUsing: handling lateralSample: aSample [
	| kick nextRecoil availableBloom |
	CGAttributeValue validateMagnitude: aSample.
	(aSample between: -1 and: 1)
		ifFalse: [ self error: 'Expected a signed unit recoil sample' ].
	availableBloom := (self spreadLimitUsing: handling)
			- (self settledSpreadUsing: handling).
	bloom := bloom + (profile bloomPerShot * (1 - (0.9 * handling accuracy)))
			min: availableBloom.
	kick := profile recoilKick * (1 - (0.93 * handling stability)).
	nextRecoil := recoil + ((kick x * aSample) @ kick y).
	recoil := ((nextRecoil x max: (4 * kick x) negated) min: 4 * kick x)
			@ (nextRecoil y min: 4 * kick y)
]

{ #category : 'reticle' }
CGWeaponAimState >> reticleCentre [
	^ recoil copy
]

{ #category : 'private - simulation' }
CGWeaponAimState >> settledSpreadUsing: handling [
	^ profile idleSpread * (1 - (0.97 * handling accuracy))
]

{ #category : 'simulation' }
CGWeaponAimState >> shotOffsetFor: aSample using: handling [
	((aSample isKindOf: Point) and: [ aSample x squared + aSample y squared <= 1 ])
		ifFalse: [ self error: 'Expected a spread sample inside the unit disc' ].
	^ recoil + (aSample * (self spreadRadiusUsing: handling))
]

{ #category : 'private - simulation' }
CGWeaponAimState >> spreadLimitUsing: handling [
	^ profile maximumSpread * (1 - (0.92 * handling accuracy))
]

{ #category : 'reticle' }
CGWeaponAimState >> spreadRadiusUsing: handling [
	^ (self settledSpreadUsing: handling) + bloom
		min: (self spreadLimitUsing: handling)
]
