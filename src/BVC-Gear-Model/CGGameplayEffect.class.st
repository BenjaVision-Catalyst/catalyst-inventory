"
An effect for the game host, linked to the confirmed event and rule that issued it.
"
Class {
	#name : 'CGGameplayEffect',
	#superclass : 'CFObject',
	#instVars : [
		'kind',
		'target',
		'value',
		'confirmationKind',
		'event',
		'origin',
		'rule',
		'durationSeconds',
		'combatMode'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGameplayEffect class >> addResolvedShotDamage: anAmount to: aWeapon attribute: anAttribute [
	^ self
		modifyShotDamageOf: aWeapon
		with: (CGStatContribution
				flatAfterAmplifiers: anAmount
				to: anAttribute
				scope: CGStatScope unrestricted)
]

{ #category : 'instance creation' }
CGGameplayEffect class >> applyDamage: aMagnitude to: anEnemy [
	CGAttributeValue validateMagnitude: aMagnitude.
	(anEnemy notNil and: [ aMagnitude > 0 ])
		ifFalse: [ self error: 'Expected an enemy and positive damage' ].
	^ self
		kind: #applyDamage
		target: anEnemy
		value: aMagnitude
		confirms: #damageApplied
]

{ #category : 'instance creation' }
CGGameplayEffect class >> applyStatus: aStatus to: aTarget forSeconds: aDuration [
	^ (self
		kind: #applyStatus
		target: aTarget
		value: aStatus
		confirms: #statusApplied) initializeDurationSeconds: aDuration
]

{ #category : 'instance creation' }
CGGameplayEffect class >> kind: aKind target: aTarget value: aValue [
	^ self
		kind: aKind
		target: aTarget
		value: aValue
		confirms: nil
]

{ #category : 'instance creation' }
CGGameplayEffect class >> kind: aKind target: aTarget value: aValue confirms: aConfirmationKind [
	^ self new
		initializeKind: aKind
		target: aTarget
		value: aValue
		confirmationKind: aConfirmationKind
]

{ #category : 'instance creation' }
CGGameplayEffect class >> modifyShotDamageOf: aWeapon with: aContribution [
	^ self
		kind: #modifyShotDamage
		target: aWeapon
		value: aContribution
]

{ #category : 'instance creation' }
CGGameplayEffect class >> refillMagazineOf: aWeapon [
	^ self
		kind: #refillMagazine
		target: aWeapon
		value: nil
		confirms: #magazineRefilled
]

{ #category : 'instance creation' }
CGGameplayEffect class >> replaceShotStatOf: aWeapon with: contribution [
	^ self
		kind: #replaceShotStat
		target: aWeapon
		value: contribution
]

{ #category : 'instance creation' }
CGGameplayEffect class >> resetGadgetCooldownOf: aGadget token: aToken [
	^ self
		kind: #resetGadgetCooldown
		target: aGadget
		value: aToken
		confirms: #gadgetCooldownReset
]

{ #category : 'instance creation' }
CGGameplayEffect class >> restoreMagazineRoundOf: aWeapon [
	^ self restoreMagazineRounds: 1 to: aWeapon
]

{ #category : 'instance creation' }
CGGameplayEffect class >> restoreMagazineRounds: aCount to: aWeapon [
	(aCount isInteger and: [ aCount > 0 ])
		ifFalse: [ self error: 'Expected positive magazine rounds' ].
	^ self
		kind: #restoreMagazineRounds
		target: aWeapon
		value: aCount
		confirms: #magazineRoundsRestored
]

{ #category : 'initialization' }
CGGameplayEffect >> bindEvent: anEvent origin: anOrigin rule: aRule [
	event := anEvent.
	origin := anOrigin.
	rule := aRule.
	^ self
]

{ #category : 'accessing' }
CGGameplayEffect >> combatMode [
	^ combatMode
]

{ #category : 'accessing' }
CGGameplayEffect >> combatMode: aMode [
	(aMode notNil and: [ (#(pve pvp) includes: aMode) not ])
		ifTrue: [ self error: 'Expected PvE or PvP' ].
	combatMode := aMode
]

{ #category : 'accessing' }
CGGameplayEffect >> confirmationKind [
	^ confirmationKind
]

{ #category : 'descriptions' }
CGGameplayEffect >> confirmationKindDescription [
	<magritteDescription>
	^ MASymbolDescription new
		accessor: #confirmationKind;
		label: 'Confirmation kind';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'confirmation' }
CGGameplayEffect >> confirmedAt: aTime [
	(event notNil and: [ confirmationKind notNil ])
		ifFalse: [ self error: 'The issued effect does not require a gameplay confirmation' ].
	confirmationKind == #signatureAmmoPointsGranted
		ifTrue: [ ^ CGSignatureAmmoPointsEvent
				confirmed: value
				for: target
				at: aTime
				cause: self ].
	^ CGGameplayEvent
		confirmed: confirmationKind
		source: target
		target: nil
		at: aTime
		cause: self
]

{ #category : 'cooldown effects' }
CGGameplayEffect >> cooldownReductionSeconds [
	^ nil
]

{ #category : 'cooldown effects' }
CGGameplayEffect >> cooldownSupportSeconds [
	^ nil
]

{ #category : 'accessing' }
CGGameplayEffect >> durationSeconds [
	^ durationSeconds
]

{ #category : 'confirmation' }
CGGameplayEffect >> effectsForConfirmation: anEvent [
	^ #()
]

{ #category : 'accessing' }
CGGameplayEffect >> event [
	^ event
]

{ #category : 'descriptions' }
CGGameplayEffect >> eventDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #event;
		label: 'Triggering event';
		classes: {CGGameplayEvent};
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CGGameplayEffect >> initializeDurationSeconds: aDuration [
	CGAttributeValue validateMagnitude: aDuration.
	(durationSeconds notNil or: [ aDuration <= 0 ])
		ifTrue: [ self error: 'Expected a positive effect duration' ].
	durationSeconds := aDuration.
	^ self
]

{ #category : 'initialization' }
CGGameplayEffect >> initializeKind: aKind target: aTarget value: aValue confirmationKind: aConfirmationKind [
	aKind isSymbol
		ifFalse: [ self error: 'A gameplay effect needs a symbolic kind' ].
	(aConfirmationKind isNil or: [ aConfirmationKind isSymbol ])
		ifFalse: [ self error: 'Expected a symbolic confirmation kind' ].
	kind := aKind.
	target := aTarget.
	value := aValue.
	confirmationKind := aConfirmationKind.
	^ self
]

{ #category : 'testing' }
CGGameplayEffect >> isHeadhunterDamage [
	^ false
]

{ #category : 'testing' }
CGGameplayEffect >> isStatusSpread [
	^ false
]

{ #category : 'confirmation' }
CGGameplayEffect >> issuedEffectsForConfirmation: anEvent [
	^ (self effectsForConfirmation: anEvent)
		collect: [ :effect | 
			| issued |
			issued := effect
					issuedFrom: anEvent
					origin: self origin
					rule: self rule.
			combatMode ifNotNil: [ issued combatMode: combatMode ].
			issued ]
]

{ #category : 'issuance' }
CGGameplayEffect >> issuedFrom: anEvent origin: anOrigin rule: aRule [
	kind isSymbol ifFalse: [ self error: 'Expected a configured gameplay effect' ].
	^ self copy
		bindEvent: anEvent
		origin: anOrigin
		rule: aRule
]

{ #category : 'accessing' }
CGGameplayEffect >> kind [
	^ kind
]

{ #category : 'descriptions' }
CGGameplayEffect >> kindDescription [
	<magritteDescription>
	^ MASymbolDescription new
		accessor: #kind;
		label: 'Effect kind';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGGameplayEffect >> origin [
	^ origin
]

{ #category : 'descriptions' }
CGGameplayEffect >> originDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #origin;
		label: 'Equipped origin';
		classes: {Object};
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'testing' }
CGGameplayEffect >> permitsCombatMode: aMode [
	^ combatMode isNil or: [ combatMode == aMode ]
]

{ #category : 'accessing' }
CGGameplayEffect >> rule [
	^ rule
]

{ #category : 'descriptions' }
CGGameplayEffect >> ruleDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #rule;
		label: 'Issuing rule';
		classes: {CGGameplayRule};
		priority: 60;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGGameplayEffect >> target [
	^ target
]

{ #category : 'descriptions' }
CGGameplayEffect >> targetDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #target;
		label: 'Effect target';
		classes: {Object};
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'stats' }
CGGameplayEffect >> timedStatContributionsFor: aRecipient at: aTime [
	^ #()
]

{ #category : 'gameplay' }
CGGameplayEffect >> timedStatContributionsForContext: aContext at: aTime [
	^ self timedStatContributionsFor: aContext recipient at: aTime
]

{ #category : 'gameplay' }
CGGameplayEffect >> timedStatReplacementAppliesTo: aContext [
	^ self target == aContext recipient
]

{ #category : 'stats' }
CGGameplayEffect >> timedStatReplacementKey [
	^ nil
]

{ #category : 'accessing' }
CGGameplayEffect >> timedStatStackingKey [
	^ nil
]

{ #category : 'accessing' }
CGGameplayEffect >> value [
	^ value
]
