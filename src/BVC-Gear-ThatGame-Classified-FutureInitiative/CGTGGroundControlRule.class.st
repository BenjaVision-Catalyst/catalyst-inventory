Class {
	#name : 'CGTGGroundControlRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'weaponDamage',
		'weaponGroup',
		'gadgetDamage',
		'gadgetGroup',
		'tacticalSuperiority',
		'advancedCombatTactics'
	],
	#category : 'BVC-Gear-ThatGame-Classified-FutureInitiative',
	#package : 'BVC-Gear-ThatGame-Classified-FutureInitiative'
}

{ #category : 'rules' }
CGTGGroundControlRule >> auraEffectsFrom: before to: after [
	| previousRecipients recipients removed added |
	before = after ifTrue: [ ^ #() ].
	previousRecipients := before
			ifNil: [ #() ]
			ifNotNil: [ :presentValue | presentValue first ].
	recipients := after
			ifNil: [ #() ]
			ifNotNil: [ :presentValue | presentValue first ].
	removed := previousRecipients
			reject: [ :actor | recipients identityIncludes: actor ].
	added := (before notNil
			and: [ after notNil
					and: [ before second = after second and: [ before third = after third ] ] ])
			ifTrue: [ recipients reject: [ :actor | previousRecipients identityIncludes: actor ] ]
			ifFalse: [ recipients ].
	^ (removed
		collect: [ :actor | CGSustainedStatEffect revokeFor: actor replacing: before fourth ])
		, (added
				collect: [ :actor | 
					CGSustainedStatEffect
						grant: (self damageContributions: after third combatMode: after second)
						to: actor
						replacing: after fourth ])
]

{ #category : 'catalog support' }
CGTGGroundControlRule >> catalogDependencies [
	^ {weaponDamage.
		weaponGroup.
		gadgetDamage.
		gadgetGroup.
		tacticalSuperiority.
		advancedCombatTactics}
]

{ #category : 'rules' }
CGTGGroundControlRule >> damageContributions: aFraction combatMode: aMode [
	| scope |
	scope := CGFullArmorStatScope new
			combatMode: aMode;
			yourself.
	^ {CGStatContribution
			groupBonus: aFraction
			to: weaponDamage
			group: weaponGroup
			scope: scope.
		CGStatContribution
			groupBonus: aFraction
			to: gadgetDamage
			group: gadgetGroup
			scope: scope}
]

{ #category : 'rules' }
CGTGGroundControlRule >> damageFractionInMode: aMode upgraded: upgraded [
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 0.14 ] ifFalse: [ 0.10 ] ]
		ifFalse: [ upgraded ifTrue: [ 0.25 ] ifFalse: [ 0.15 ] ]
]

{ #category : 'rules' }
CGTGGroundControlRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| before after |
	before := aBuild ruleStateFor: self origin: anActivation.
	after := self
			nextStateAfter: anEvent
			state: before
			in: aBuild
			origin: anActivation.
	^ (self auraEffectsFrom: before to: after)
		, (self
				repairEffectsFor: anEvent
				in: aBuild
				origin: anActivation)
]

{ #category : 'rules' }
CGTGGroundControlRule >> nextStateAfter: anEvent state: before in: aBuild origin: anActivation [
	| proximity recipients mode fraction replacementKey |
	anActivation pieceCount < 4 ifTrue: [ ^ nil ].
	proximity := anEvent kind == #proximityChanged
			ifTrue: [ anEvent ]
			ifFalse: [ aBuild proximityObservation ].
	proximity ifNil: [ ^ nil ].
	recipients := (proximity factAt: #alliedDistances) collect: #key.
	recipients ifEmpty: [ ^ nil ].
	mode := aBuild combatModeForEvent: anEvent.
	fraction := self
			damageFractionInMode: mode
			upgraded: (anActivation activeTalents identityIncludes: tacticalSuperiority).
	replacementKey := aBuild.
	^ {recipients.
		mode.
		fraction.
		replacementKey}
]

{ #category : 'rules' }
CGTGGroundControlRule >> receivesEventsWhileUnequipped [
	^ true
]

{ #category : 'rules' }
CGTGGroundControlRule >> repairEffectsFor: anEvent in: aBuild origin: anActivation [
	| proximity wearer recipients points fraction |
	(anActivation pieceCount >= 4
		and: [ anEvent kind == #armorRepaired and: [ (anEvent factAt: #allied) == true ] ])
		ifFalse: [ ^ #() ].
	(anEvent cause notNil and: [ anEvent cause rule == self ]) ifTrue: [ ^ #() ].
	proximity := aBuild proximityObservation ifNil: [ ^ #() ].
	wearer := proximity source.
	(anEvent target ~~ wearer
		and: [ anEvent source == wearer
				or: [ aBuild equippedItems identityIncludes: anEvent source ] ])
		ifFalse: [ ^ #() ].
	points := anEvent factAt: #repairAmount.
	points > 0 ifFalse: [ ^ #() ].
	fraction := self
			repairFractionInMode: (aBuild combatModeForEvent: anEvent)
			upgraded: (anActivation activeTalents identityIncludes: advancedCombatTactics).
	recipients := ((proximity factAt: #alliedDistances)
			select: [ :entry | entry value <= 5 ]) collect: #key.
	^ {wearer} , recipients
		collect: [ :actor | 
			CGGameplayEffect
				kind: #repairArmor
				target: actor
				value: points * fraction
				confirms: #armorRepaired ]
]

{ #category : 'rules' }
CGTGGroundControlRule >> repairFractionInMode: aMode upgraded: upgraded [
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 0.60 ] ifFalse: [ 0.40 ] ]
		ifFalse: [ upgraded ifTrue: [ 1.20 ] ifFalse: [ 0.60 ] ]
]

{ #category : 'rules' }
CGTGGroundControlRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| mode fraction |
	anActivation pieceCount < 4 ifTrue: [ ^ #() ].
	mode := aContext effectiveCombatMode.
	fraction := self
			damageFractionInMode: mode
			upgraded: (anActivation activeTalents identityIncludes: tacticalSuperiority).
	^ self damageContributions: fraction combatMode: mode
]

{ #category : 'initialization' }
CGTGGroundControlRule >> tacticalSuperiority: chest advancedCombatTactics: backpack [
	self requireCatalogDraft.
	tacticalSuperiority := chest.
	advancedCombatTactics := backpack
]

{ #category : 'initialization' }
CGTGGroundControlRule >> weaponDamage: weapon group: weaponDamageGroup gadgetDamage: gadget group: gadgetDamageGroup [
	self requireCatalogDraft.
	weaponDamage := weapon.
	weaponGroup := weaponDamageGroup.
	gadgetDamage := gadget.
	gadgetGroup := gadgetDamageGroup
]
