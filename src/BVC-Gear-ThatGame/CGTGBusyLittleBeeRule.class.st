Class {
	#name : 'CGTGBusyLittleBeeRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'private' }
CGTGBusyLittleBeeRule >> activatesOn: aSwap state: state in: aBuild origin: aWeapon [
	^ aSwap source == aWeapon
		and: [ state pendingCount > 0 and: [ aBuild includesEquippedWeapon: aSwap target ] ]
]

{ #category : 'catalog' }
CGTGBusyLittleBeeRule >> catalogDependencies [
	^ {weaponDamage}
]

{ #category : 'gameplay' }
CGTGBusyLittleBeeRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| state swap effects |
	state := (aBuild ruleStateFor: self origin: aWeapon)
			ifNil: [ CGTGBusyLittleBeeState empty ].
	(anEvent kind == #weaponShot
		and: [ aBuild includesEquippedWeapon: anEvent source ])
		ifTrue: [ ^ self
				effectsForShot: anEvent
				state: state
				in: aBuild ].
	swap := anEvent weaponSwap.
	effects := OrderedCollection new.
	swap
		ifNotNil: [ state amplifiedWeapon
				ifNotNil: [ :previous | 
					effects
						add: (CGGameplayEffect
								kind: #clearBusyLittleBee
								target: previous
								value: nil) ].
			(self
				activatesOn: swap
				state: state
				in: aBuild
				origin: aWeapon)
				ifTrue: [ effects
						add: (CGGameplayEffect
								kind: #activateBusyLittleBee
								target: swap target
								value: state pendingCount) ].
			^ effects ].
	(anEvent kind == #encounterTick
		and: [ state expiresAt notNil and: [ anEvent time >= state expiresAt ] ])
		ifTrue: [ effects
				add: (CGGameplayEffect
						kind: #clearBusyLittleBee
						target: state amplifiedWeapon
						value: nil) ].
	^ effects
]

{ #category : 'private' }
CGTGBusyLittleBeeRule >> effectsForShot: anEvent state: state in: aBuild [
	| factor bonus effects |
	factor := state amplifierFor: anEvent source at: anEvent time.
	bonus := aBuild headhunterDamageFor: anEvent.
	effects := OrderedCollection new.
	factor = 1
		ifFalse: [ effects
				add: (CGGameplayEffect
						modifyShotDamageOf: anEvent source
						with: (CGStatContribution
								amplifier: factor
								to: weaponDamage
								scope: CGStatScope unrestricted)) ].
	bonus > 0
		ifTrue: [ effects
				add: (CGHeadhunterDamageEffect
						addResolvedShotDamage: bonus
						to: anEvent source
						attribute: weaponDamage) ].
	^ effects
]

{ #category : 'gameplay' }
CGTGBusyLittleBeeRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aWeapon [
	| state swap |
	state := previous ifNil: [ CGTGBusyLittleBeeState empty ].
	swap := anEvent weaponSwap.
	swap
		ifNotNil: [ (self
				activatesOn: swap
				state: state
				in: aBuild
				origin: aWeapon)
				ifTrue: [ ^ state activatingFor: swap target at: anEvent time ].
			^ state clearingAmplifier asRuleState ].
	(anEvent kind == #encounterTick
		and: [ state expiresAt notNil and: [ anEvent time >= state expiresAt ] ])
		ifTrue: [ ^ state clearingAmplifier asRuleState ].
	(anEvent source == aWeapon and: [ anEvent hitEnemy ])
		ifTrue: [ ^ state marking: anEvent target ].
	^ previous
]

{ #category : 'catalog' }
CGTGBusyLittleBeeRule >> weaponDamage: anAttribute [
	self requireCatalogDraft.
	weaponDamage := anAttribute
]
