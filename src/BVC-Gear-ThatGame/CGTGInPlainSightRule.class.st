Class {
	#name : 'CGTGInPlainSightRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'catalog' }
CGTGInPlainSightRule >> catalogDependencies [
	^ {weaponDamage}
]

{ #category : 'private' }
CGTGInPlainSightRule >> decoyFor: anEvent in: aBuild [
	| selected decoys |
	selected := anEvent factAt: #decoy.
	selected
		ifNotNil: [ (aBuild includesEquippedGadget: selected)
				ifFalse: [ self error: 'The observed Decoy is no longer equipped' ].
			^ selected ].
	decoys := aBuild equippedItems
			select: [ :item | item item isGadget and: [ item type isDecoy ] ].
	decoys size > 1
		ifTrue: [ self
				error: 'A Mantis reset needs the observed Decoy when several are equipped' ].
	^ decoys ifNotEmpty: [ decoys first ] ifEmpty: [ nil ]
]

{ #category : 'gameplay' }
CGTGInPlainSightRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| state decoy |
	state := (aBuild ruleStateFor: self origin: aWeapon)
			ifNil: [ CGTGMantisState empty ].
	(anEvent source == aWeapon and: [ anEvent shotHitEnemy ])
		ifTrue: [ ^ self shotEffectsOn: anEvent origin: aWeapon ].
	(self leavesScopeOn: anEvent origin: aWeapon)
		ifTrue: [ ^ state isScoped
				ifTrue: [ {CGGameplayEffect
							kind: #clearMantisFocus
							target: aWeapon
							value: nil} ]
				ifFalse: [ #() ] ].
	(state isScoped
		and: [ anEvent kind == #weaponEnemyFocusObserved
				and: [ anEvent source == aWeapon and: [ aBuild includesEquippedWeapon: aWeapon ] ] ])
		ifTrue: [ ^ {CGGameplayEffect
					kind: #showMantisFocus
					target: anEvent target
					value: ((anEvent factAt: #targetingWearer)
							ifTrue: [ #red ]
							ifFalse: [ #orange ])} ].
	(self startsPendingCooldownOn: anEvent state: state)
		ifTrue: [ ^ {self resetDecoy: anEvent source token: anEvent} ].
	(self
		wearerHeadshotDefeatWith: anEvent
		in: aBuild
		origin: aWeapon) ifFalse: [ ^ #() ].
	decoy := (self decoyFor: anEvent in: aBuild) ifNil: [ ^ #() ].
	(aBuild isGadgetDeployed: decoy) ifTrue: [ ^ #() ].
	(aBuild gadgetCooldownRemainingFor: decoy at: anEvent time) = 0
		ifTrue: [ ^ #() ].
	^ {self resetDecoy: decoy token: (aBuild currentGadgetCooldownFor: decoy)}
]

{ #category : 'private' }
CGTGInPlainSightRule >> leavesScopeOn: anEvent origin: aWeapon [
	(anEvent weaponSwap ifNotNil: [ :swap | swap source == aWeapon ]) == true
		ifTrue: [ ^ true ].
	^ anEvent source == aWeapon and: [ anEvent kind == #weaponUnscoped ]
]

{ #category : 'gameplay' }
CGTGInPlainSightRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aWeapon [
	| state decoy |
	state := previous ifNil: [ CGTGMantisState empty ].
	(state pendingDecoy notNil
		and: [ (aBuild includesEquippedGadget: state pendingDecoy) not ])
		ifTrue: [ state := state pendingDecoy: nil ].
	(self leavesScopeOn: anEvent origin: aWeapon)
		ifTrue: [ ^ (state scoped: false) asRuleState ].
	(anEvent kind == #weaponScoped and: [ anEvent source == aWeapon ])
		ifTrue: [ ^ state scoped: true ].
	(self startsPendingCooldownOn: anEvent state: state)
		ifTrue: [ ^ (state pendingDecoy: nil) asRuleState ].
	(self
		wearerHeadshotDefeatWith: anEvent
		in: aBuild
		origin: aWeapon)
		ifTrue: [ decoy := self decoyFor: anEvent in: aBuild.
			(decoy notNil and: [ aBuild isGadgetDeployed: decoy ])
				ifTrue: [ ^ state pendingDecoy: decoy ] ].
	^ state asRuleState
]

{ #category : 'testing' }
CGTGInPlainSightRule >> receivesEventsWhileUnequipped [
	^ true
]

{ #category : 'private' }
CGTGInPlainSightRule >> resetDecoy: aDecoy token: anObject [
	^ CGGameplayEffect
		kind: #resetGadgetCooldown
		target: aDecoy
		value: anObject
		confirms: #gadgetCooldownReset
]

{ #category : 'private' }
CGTGInPlainSightRule >> shotEffectsOn: anEvent origin: aWeapon [
	| effects bonus |
	effects := OrderedCollection new.
	((anEvent factAt: #targetingWearer) == false
		and: [ anEvent wasHeadshot or: [ (anEvent factAt: #weakpoint) == true ] ])
		ifTrue: [ effects
				add: (CGGameplayEffect
						modifyShotDamageOf: aWeapon
						with: (CGStatContribution
								amplifier: 3 / 2
								to: weaponDamage
								scope: CGStatScope equippedItem)) ].
	bonus := (anEvent factAt: #headhunterBonus) ifNil: [ 0 ].
	bonus > 0
		ifTrue: [ effects
				add: (CGHeadhunterDamageEffect
						addResolvedShotDamage: bonus
						to: aWeapon
						attribute: weaponDamage) ].
	^ effects
]

{ #category : 'private' }
CGTGInPlainSightRule >> startsPendingCooldownOn: anEvent state: state [
	^ anEvent kind == #gadgetCooldownStarted
		and: [ state pendingDecoy notNil
				and: [ anEvent source == state pendingDecoy
						and: [ anEvent source item cooldownDuration > 0 ] ] ]
]

{ #category : 'catalog' }
CGTGInPlainSightRule >> weaponDamage: anAttribute [
	self requireCatalogDraft.
	weaponDamage := anAttribute
]

{ #category : 'private' }
CGTGInPlainSightRule >> wearerHeadshotDefeatWith: anEvent in: aBuild origin: aWeapon [
	^ anEvent source == aWeapon
		and: [ anEvent defeatedEnemy notNil
				and: [ anEvent wasHeadshot and: [ aBuild includesEquippedWeapon: aWeapon ] ] ]
]
