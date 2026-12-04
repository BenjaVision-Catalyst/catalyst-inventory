Class {
	#name : 'CGTGAggressiveReconRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'weaponDamage',
		'totalDamageGroup',
		'reloadSpeed',
		'specializedDestruction',
		'signatureMoves'
	],
	#category : 'BVC-Gear-ThatGame-Classified-TipOfTheSpear',
	#package : 'BVC-Gear-ThatGame-Classified-TipOfTheSpear'
}

{ #category : 'catalog' }
CGTGAggressiveReconRule >> catalogDependencies [
	^ super catalogDependencies
		, {weaponDamage.
				totalDamageGroup.
				reloadSpeed.
				specializedDestruction.
				signatureMoves}
]

{ #category : 'gameplay' }
CGTGAggressiveReconRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| stateAndGrants state grants |
	stateAndGrants := self
			transitionFor: anEvent
			previous: (aBuild ruleStateFor: self origin: anActivation)
			in: aBuild
			origin: anActivation.
	state := stateAndGrants first.
	grants := stateAndGrants second.
	grants = 0 ifTrue: [ ^ #() ].
	state combatMode == #pvp
		ifTrue: [ ^ {CGGameplayEffect
					kind: #grantGrenades
					target: state wearer
					value: grants
					confirms: #grenadeStockChanged} ].
	^ {CGGameplayEffect
			kind: #grantSignatureAmmo
			target: state weapon
			value: grants
			confirms: #signatureAmmoGranted}
]

{ #category : 'gameplay' }
CGTGAggressiveReconRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	^ (self
		transitionFor: anEvent
		previous: previous
		in: aBuild
		origin: anActivation) first
]

{ #category : 'gameplay' }
CGTGAggressiveReconRule >> signatureTransitionFor: anEvent state: state origin: anActivation [
	| chest backpack grants |
	state weapon
		ifNil: [ ^ {state.
				0} ].
	chest := anActivation activeTalents identityIncludes: specializedDestruction.
	backpack := anActivation activeTalents identityIncludes: signatureMoves.
	grants := state ammoGrantsDueAt: anEvent time.
	(anEvent isWeaponDefeatFrom: state weapon)
		ifTrue: [ state recordSignatureDefeatAt: anEvent time.
			(chest and: [ state killCount \\ 3 = 0 ]) ifTrue: [ grants := grants + 1 ] ].
	(anEvent source == state weapon and: [ anEvent isMagazineLoad ])
		ifTrue: [ state consumeReloadBonus ].
	(backpack
		and: [ anEvent kind == #signatureAmmoDepleted and: [ anEvent source == state weapon ] ])
		ifTrue: [ state recordTotalDamageAt: anEvent time forSeconds: 15 ].
	^ {state.
		backpack ifTrue: [ grants * 2 ] ifFalse: [ grants ]}
]

{ #category : 'initialization' }
CGTGAggressiveReconRule >> specializedDestruction: chest signatureMoves: backpack [
	specializedDestruction := chest.
	signatureMoves := backpack
]

{ #category : 'gameplay' }
CGTGAggressiveReconRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| state when contributions signatureFraction |
	(aBuild includesEquippedWeapon: aContext sourceItem) ifFalse: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: anActivation) ifNil: [ ^ #() ].
	state combatMode == aContext effectiveCombatMode ifFalse: [ ^ #() ].
	when := aBuild confirmedServerTime.
	contributions := OrderedCollection new.
	(state totalDamageActiveAt: when)
		ifTrue: [ (state combatMode == #pvp
				or: [ anActivation activeTalents identityIncludes: signatureMoves ])
				ifTrue: [ contributions
						add: (CGStatContribution
								groupBonus: (state combatMode == #pvp ifTrue: [ 0.15 ] ifFalse: [ 0.50 ])
								to: weaponDamage
								group: totalDamageGroup
								scope: CGStatScope unrestricted) ] ].
	(state weapon == aContext sourceItem
		and: [ state weapon == aBuild signatureWeapon ])
		ifTrue: [ (state signatureDamageActiveAt: when)
				ifTrue: [ signatureFraction := (anActivation activeTalents
							identityIncludes: specializedDestruction)
							ifTrue: [ 0.30 ]
							ifFalse: [ 0.15 ].
					contributions
						add: (CGStatContribution
								amplifier: 1 + signatureFraction
								to: weaponDamage
								scope: CGStatScope unrestricted) ].
			state reloadPending
				ifTrue: [ contributions
						add: (CGStatContribution
								flat: 0.25
								to: reloadSpeed
								scope: CGStatScope unrestricted) ] ].
	^ contributions
]

{ #category : 'gameplay' }
CGTGAggressiveReconRule >> stateFor: anEvent previous: previous in: aBuild [
	| mode signature actor |
	mode := aBuild combatModeForEvent: anEvent.
	signature := mode == #pve ifTrue: [ aBuild signatureWeapon ].
	actor := mode == #pvp ifTrue: [ self wearerFor: anEvent in: aBuild ].
	previous
		ifNotNil: [ (previous combatMode == mode and: [ previous weapon == signature ])
				ifTrue: [ (previous wearer isNil and: [ actor notNil ])
						ifTrue: [ ^ previous copy
								wearer: actor;
								yourself ].
					^ previous ] ].
	^ CGTGAggressiveReconState new
		combatMode: mode
			weapon: signature
			wearer: actor;
		nextAmmoAt: anEvent time + 60;
		yourself
]

{ #category : 'gameplay' }
CGTGAggressiveReconRule >> transitionFor: anEvent previous: previous in: aBuild origin: anActivation [
	| state grants |
	state := (self
			stateFor: anEvent
			previous: previous
			in: aBuild) copy.
	state combatMode == #pve
		ifTrue: [ ^ self
				signatureTransitionFor: anEvent
				state: state
				origin: anActivation ].
	(anEvent kind == #grenadeDamage
		and: [ aBuild includesEquippedWeapon: anEvent source ])
		ifTrue: [ state recordTotalDamageAt: anEvent time forSeconds: 10 ].
	grants := state wearer
			ifNil: [ 0 ]
			ifNotNil: [ state ammoGrantsDueAt: anEvent time ].
	^ {state.
		grants}
]

{ #category : 'initialization' }
CGTGAggressiveReconRule >> weaponDamage: damage group: aGroup reloadSpeed: reload [
	weaponDamage := damage.
	totalDamageGroup := aGroup.
	reloadSpeed := reload
]

{ #category : 'gameplay' }
CGTGAggressiveReconRule >> wearerFor: anEvent in: aBuild [
	anEvent defeatCreditActor ifNotNil: [ :wearer | ^ wearer ].
	(#(grenadeStockChanged coverChanged proximityChanged) includes: anEvent kind)
		ifTrue: [ ^ anEvent source ].
	^ aBuild proximityObservation
		ifNotNil: [ :presentValue | presentValue source ]
		ifNil: [ aBuild coverObservation ifNotNil: [ :presentValue | presentValue source ] ]
]
