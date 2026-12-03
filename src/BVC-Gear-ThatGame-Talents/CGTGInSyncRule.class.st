"
Tracks the two In Sync bonuses for a carried weapon and doubles each while both are active.
"
Class {
	#name : 'CGTGInSyncRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage',
		'weaponDamageGroup',
		'gadgetDamage',
		'gadgetBonusGroup',
		'magnitude',
		'durationSeconds'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'catalog' }
CGTGInSyncRule >> catalogDependencies [
	^ {weaponDamage.
		weaponDamageGroup.
		gadgetDamage.
		gadgetBonusGroup}
]

{ #category : 'gameplay' }
CGTGInSyncRule >> effectsFor: anEvent in: aBuild origin: anOrigin [
	^ #()
]

{ #category : 'testing' }
CGTGInSyncRule >> gadgetAction: anEvent in: aBuild forWeapon: aWeapon [
	(anEvent kind == #gadgetDeployed
		or: [ anEvent kind == #gadgetDamagedEnemy and: [ anEvent target notNil ] ])
		ifFalse: [ ^ false ].
	(aBuild includesEquippedGadget: anEvent source) ifFalse: [ ^ false ].
	^ aBuild equipmentSlots isEmpty
		or: [ aBuild activeHandheldItems identityIncludes: aWeapon ]
]

{ #category : 'configuring' }
CGTGInSyncRule >> gadgetDamage: anAttribute group: aGroup [
	self requireCatalogDraft.
	gadgetDamage := anAttribute.
	gadgetBonusGroup := aGroup
]

{ #category : 'configuring' }
CGTGInSyncRule >> magnitude: aMagnitude durationSeconds: aDuration [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: aMagnitude.
	CGAttributeValue validateMagnitude: aDuration.
	(aMagnitude > 0 and: [ aDuration > 0 ])
		ifFalse: [ self error: 'In Sync needs a positive bonus and duration' ].
	magnitude := aMagnitude.
	durationSeconds := aDuration
]

{ #category : 'gameplay' }
CGTGInSyncRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: aWeapon [
	| expiry |
	(anEvent kind == #weaponHit
		and: [ anEvent source == aWeapon and: [ anEvent target notNil ] ])
		ifTrue: [ expiry := anEvent time + durationSeconds.
			^ (previousState ifNil: [ CGTGInSyncWindows new ])
				withGadgetBonusUntil: expiry ].
	(self
		gadgetAction: anEvent
		in: aBuild
		forWeapon: aWeapon) ifFalse: [ ^ previousState ].
	expiry := anEvent time + durationSeconds.
	^ (previousState ifNil: [ CGTGInSyncWindows new ]) withWeaponBonusUntil: expiry
]

{ #category : 'stats' }
CGTGInSyncRule >> statContributionsFor: aContext in: aBuild origin: aWeapon [
	| state time weaponActive gadgetActive bonus |
	state := aBuild ruleStateFor: self origin: aWeapon.
	state ifNil: [ ^ #() ].
	time := aBuild confirmedServerTime.
	weaponActive := state weaponBonusActiveAt: time.
	gadgetActive := state gadgetBonusActiveAt: time.
	bonus := (weaponActive and: [ gadgetActive ])
			ifTrue: [ magnitude * 2 ]
			ifFalse: [ magnitude ].
	(weaponActive and: [ aContext sourceItem == aWeapon ])
		ifTrue: [ ^ {CGStatContribution
					groupBonus: bonus
					to: weaponDamage
					group: weaponDamageGroup
					scope: CGStatScope equippedItem} ].
	(gadgetActive and: [ aBuild includesEquippedGadget: aContext sourceItem ])
		ifTrue: [ ^ {CGStatContribution
					groupBonus: bonus
					to: gadgetDamage
					group: gadgetBonusGroup
					scope: CGStatScope unrestricted} ].
	^ #()
]

{ #category : 'configuring' }
CGTGInSyncRule >> weaponDamage: anAttribute group: aGroup [
	self requireCatalogDraft.
	weaponDamage := anAttribute.
	weaponDamageGroup := aGroup
]
