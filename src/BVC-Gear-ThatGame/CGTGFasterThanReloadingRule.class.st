Class {
	#name : 'CGTGFasterThanReloadingRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'weaponDamageGroup',
		'rateOfFire',
		'weaponTalentGroup'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'catalog' }
CGTGFasterThanReloadingRule >> catalogDependencies [
	^ {weaponDamage.
		weaponDamageGroup.
		rateOfFire.
		weaponTalentGroup}
]

{ #category : 'private' }
CGTGFasterThanReloadingRule >> contributionsWhenActive: isActive [
	^ {CGStatContribution
			groupBonus: (isActive ifTrue: [ 1 / 2 ] ifFalse: [ 0 ])
			to: weaponDamage
			group: weaponDamageGroup
			scope: CGStatScope equippedItem.
		CGStatContribution
			groupBonus: (isActive ifTrue: [ 1 / 5 ] ifFalse: [ 0 ])
			to: rateOfFire
			group: weaponTalentGroup
			scope: CGStatScope equippedItem}
]

{ #category : 'gameplay' }
CGTGFasterThanReloadingRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| state swap |
	state := (aBuild ruleStateFor: self origin: aWeapon)
			ifNil: [ CGTGWhiplashState empty ].
	(anEvent kind == #weaponShot and: [ anEvent source == aWeapon ])
		ifTrue: [ ^ (self contributionsWhenActive: state bonusActive)
				collect: [ :contribution | CGGameplayEffect replaceShotStatOf: aWeapon with: contribution ] ].
	swap := anEvent weaponSwap.
	(swap notNil
		and: [ swap target == aWeapon and: [ state isPrimedAt: anEvent time ] ])
		ifTrue: [ ^ self
				reloadsForDrawOf: aWeapon
				in: aBuild
				state: state
				at: anEvent time ].
	(anEvent kind == #encounterTick
		and: [ state needsHolsteredReloadAt: anEvent time ])
		ifTrue: [ ^ {self holsteredReloadFor: aWeapon} ].
	^ #()
]

{ #category : 'private' }
CGTGFasterThanReloadingRule >> endsBonusOn: anEvent origin: aWeapon [
	| cause |
	anEvent source == aWeapon ifFalse: [ ^ false ].
	anEvent kind == #weaponMagazineEnded ifTrue: [ ^ true ].
	anEvent kind == #weaponReloaded ifFalse: [ ^ false ].
	cause := anEvent cause.
	^ cause isNil
		or: [ cause kind ~~ #reloadHolsteredWeapon or: [ cause origin ~~ aWeapon ] ]
]

{ #category : 'private' }
CGTGFasterThanReloadingRule >> holsteredReloadFor: aWeapon [
	^ CGGameplayEffect
		kind: #reloadHolsteredWeapon
		target: aWeapon
		value: nil
		confirms: #weaponReloaded
]

{ #category : 'gameplay' }
CGTGFasterThanReloadingRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	| swap |
	swap := anEvent weaponSwap.
	swap
		ifNotNil: [ swap source == aWeapon
				ifTrue: [ ^ CGTGWhiplashState holsteredAt: anEvent time ].
			swap target == aWeapon
				ifTrue: [ ^ previous ifNotNil: [ previous drawingAt: anEvent time ] ] ].
	previous ifNil: [ ^ nil ].
	(previous bonusActive and: [ self endsBonusOn: anEvent origin: aWeapon ])
		ifTrue: [ ^ nil ].
	(anEvent kind == #encounterTick
		and: [ previous needsHolsteredReloadAt: anEvent time ])
		ifTrue: [ ^ previous requestingReload ].
	^ previous
]

{ #category : 'private' }
CGTGFasterThanReloadingRule >> reloadsForDrawOf: aWeapon in: aBuild state: state at: aTime [
	| effects |
	effects := OrderedCollection new.
	(state needsHolsteredReloadAt: aTime)
		ifTrue: [ effects add: (self holsteredReloadFor: aWeapon) ].
	aBuild equipmentSlots
		do: [ :slot | 
			(#(primary secondary) includes: slot role)
				ifTrue: [ (aBuild equippedItemAt: slot)
						ifNotNil: [ :weapon | 
							weapon item isWeapon
								ifTrue: [ effects
										add: (CGGameplayEffect
												kind: #reloadWeapon
												target: weapon
												value: nil
												confirms: #weaponReloaded) ] ] ] ].
	^ effects
]

{ #category : 'gameplay' }
CGTGFasterThanReloadingRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| state |
	aContext sourceItem == aWeapon ifFalse: [ ^ #() ].
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	^ state bonusActive
		ifTrue: [ self contributionsWhenActive: true ]
		ifFalse: [ #() ]
]

{ #category : 'catalog' }
CGTGFasterThanReloadingRule >> weaponDamage: damage damageGroup: damageGroup rateOfFire: rate talentGroup: rateGroup [
	self requireCatalogDraft.
	weaponDamage := damage.
	weaponDamageGroup := damageGroup.
	rateOfFire := rate.
	weaponTalentGroup := rateGroup.
	^ self
]
