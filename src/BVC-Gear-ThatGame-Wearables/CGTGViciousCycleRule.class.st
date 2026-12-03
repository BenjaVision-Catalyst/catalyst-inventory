Class {
	#name : 'CGTGViciousCycleRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'damageGroup'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'validation' }
CGTGViciousCycleRule >> catalogDependencies [
	^ {weaponDamage.
		damageGroup}
]

{ #category : 'private' }
CGTGViciousCycleRule >> countsDamageFrom: anEvent [
	^ anEvent kind == #wearerDamaged and: [ (anEvent factAt: #damage) > 0 ]
]

{ #category : 'gameplay' }
CGTGViciousCycleRule >> effectsFor: anEvent in: aBuild origin: aMask [
	| stacks pvp |
	(self countsDamageFrom: anEvent) ifFalse: [ ^ #() ].
	stacks := self stacksIn: aBuild for: aMask.
	stacks < 30
		ifTrue: [ ^ {CGGameplayEffect
					kind: #viciousCycleStacks
					target: anEvent target
					value: stacks + 1} ].
	pvp := (aBuild combatModeForEvent: anEvent) == #pvp.
	^ {CGGameplayEffect
			kind: #viciousCycleStacks
			target: anEvent target
			value: 0.
		CGGameplayEffect
			kind: #purgeStatusEffects
			target: anEvent target
			value: true
			confirms: #statusEffectsPurged.
		CGHealingCloudEffect
			on: anEvent target
			armorFraction: (pvp ifTrue: [ 0.04 ] ifFalse: [ 0.05 ])
			forSeconds: (pvp ifTrue: [ 14 ] ifFalse: [ 10 ])}
]

{ #category : 'gameplay' }
CGTGViciousCycleRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aMask [
	| stacks |
	(self countsDamageFrom: anEvent) ifFalse: [ ^ previous ].
	stacks := self stacksIn: aBuild for: aMask.
	stacks = 30 ifTrue: [ ^ nil ].
	^ (aBuild equipmentPeriodFor: aMask) -> (stacks + 1)
]

{ #category : 'private' }
CGTGViciousCycleRule >> stacksIn: aBuild for: aMask [
	| state |
	state := aBuild ruleStateFor: self origin: aMask.
	(state notNil and: [ state key == (aBuild equipmentPeriodFor: aMask) ])
		ifTrue: [ ^ state value ].
	^ 0
]

{ #category : 'stats' }
CGTGViciousCycleRule >> statContributionsFor: aContext in: aBuild origin: aMask [
	| stacks perStack |
	stacks := self stacksIn: aBuild for: aMask.
	stacks = 0 ifTrue: [ ^ #() ].
	perStack := aContext effectiveCombatMode == #pvp
			ifTrue: [ 0.01 ]
			ifFalse: [ 0.015 ].
	^ {CGStatContribution
			groupBonus: stacks * perStack
			to: weaponDamage
			group: damageGroup
			scope: CGStatScope unrestricted}
]

{ #category : 'initialization' }
CGTGViciousCycleRule >> weaponDamage: anAttribute group: aGroup [
	weaponDamage := anAttribute.
	damageGroup := aGroup
]
