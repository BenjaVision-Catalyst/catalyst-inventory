Class {
	#name : 'CGHollowPointAmmo',
	#superclass : 'CFObject',
	#instVars : [
		'weaponDamage',
		'damageFactor',
		'combatMode'
	],
	#category : 'BVC-Gear-Model-Gameplay',
	#package : 'BVC-Gear-Model',
	#tag : 'Gameplay'
}

{ #category : 'instance creation' }
CGHollowPointAmmo class >> weaponDamage: anAttribute factor: aFactor combatMode: aMode [
	^ self new
		initializeWeaponDamage: anAttribute
		factor: aFactor
		combatMode: aMode
]

{ #category : 'gameplay' }
CGHollowPointAmmo >> damageEffectsFor: aShot [
	^ {self
			issue: (CGGameplayEffect
					modifyShotDamageOf: aShot source
					with: (CGStatContribution
							amplifier: damageFactor
							to: weaponDamage
							scope: CGStatScope unrestricted))
			from: aShot}
]

{ #category : 'accessing' }
CGHollowPointAmmo >> damageFactor [
	^ damageFactor
]

{ #category : 'gameplay' }
CGHollowPointAmmo >> hitEffectsFor: aHit [
	^ {self
			issue: (CGGameplayEffect
					kind: #applyStatus
					target: aHit target
					value: #bleed
					confirms: #statusApplied)
			from: aHit}
]

{ #category : 'initialization' }
CGHollowPointAmmo >> initializeWeaponDamage: anAttribute factor: aFactor combatMode: aMode [
	CGAttributeValue validateMagnitude: aFactor.
	(anAttribute notNil and: [ aFactor > 1 and: [ #(pve pvp) includes: aMode ] ])
		ifFalse: [ self
				error: 'Expected a weapon damage attribute, positive amplification and combat mode' ].
	weaponDamage := anAttribute.
	damageFactor := aFactor.
	combatMode := aMode.
	^ self
]

{ #category : 'gameplay' }
CGHollowPointAmmo >> issue: anEffect from: anEvent [
	anEffect combatMode: combatMode.
	^ anEffect
		issuedFrom: anEvent
		origin: self
		rule: nil
]

{ #category : 'testing' }
CGHollowPointAmmo >> permitsCombatMode: aMode [
	^ combatMode == aMode
]
