"
Charges a holstered pistol and applies the bonus to its next shot.
"
Class {
	#name : 'CGTGQuickDrawRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'damage',
		'pistolType'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'publishing' }
CGTGQuickDrawRule >> catalogDependencies [
	^ {damage.
		pistolType}
]

{ #category : 'gameplay' }
CGTGQuickDrawRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| state stacks swap |
	state := (self
			stateFor: (aBuild ruleStateFor: self origin: anItem)
			in: aBuild
			origin: anItem) ifNil: [ ^ #() ].
	swap := anEvent weaponSwap.
	(swap notNil
		and: [ swap target == state pistol and: [ aBuild includesWeaponsInSwap: swap ] ])
		ifTrue: [ stacks := state chargeAt: anEvent time.
			^ stacks > 0
				ifTrue: [ {CGGameplayEffect
							kind: #quickDrawReady
							target: state pistol
							value: stacks} ]
				ifFalse: [ #() ] ].
	(anEvent kind == #weaponShot and: [ anEvent source == state pistol ])
		ifFalse: [ ^ #() ].
	stacks := state preparedStacks.
	stacks <= 0 ifTrue: [ ^ #() ].
	^ anEvent shotHitEnemy
		ifTrue: [ {CGGameplayEffect
					modifyShotDamageOf: state pistol
					with: (CGStatContribution
							amplifier: 1 + (stacks * 0.10)
							to: damage
							scope: CGStatScope unrestricted).
				CGGameplayEffect
					kind: #forceHeadshot
					target: state pistol
					value: nil
					confirms: #weaponHit} ]
		ifFalse: [ {CGGameplayEffect
					kind: #quickDrawSpent
					target: state pistol
					value: stacks} ]
]

{ #category : 'encounter state' }
CGTGQuickDrawRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anItem [
	| state swap |
	state := (self
			stateFor: previous
			in: aBuild
			origin: anItem) ifNil: [ ^ nil ].
	swap := anEvent weaponSwap.
	(swap notNil and: [ aBuild includesWeaponsInSwap: swap ])
		ifTrue: [ swap target == state pistol ifTrue: [ ^ state drawAt: anEvent time ].
			swap source == state pistol ifTrue: [ ^ state holsteredAt: anEvent time ] ].
	(anEvent kind == #weaponShot
		and: [ anEvent source == state pistol and: [ state preparedStacks > 0 ] ])
		ifTrue: [ ^ state copy drawnWith: 0 ].
	^ state
]

{ #category : 'configuring' }
CGTGQuickDrawRule >> pistolType: aType [
	self requireCatalogDraft.
	pistolType := aType
]

{ #category : 'encounter state' }
CGTGQuickDrawRule >> stateFor: previous in: aBuild origin: anItem [
	| pistol wearPeriod pistolPeriod wornAt equippedAt initiallyHolstered |
	pistol := aBuild auxiliaryWeapon ifNil: [ ^ nil ].
	pistol type == pistolType ifFalse: [ ^ nil ].
	wearPeriod := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ nil ].
	pistolPeriod := aBuild equipmentPeriodFor: pistol.
	(previous notNil
		and: [ previous
				matches: pistol
				during: pistolPeriod
				wearing: wearPeriod ]) ifTrue: [ ^ previous ].
	wornAt := wearPeriod startedAt.
	equippedAt := pistolPeriod startedAt.
	initiallyHolstered := ((aBuild activeHandheldItems identityIncludes: pistol)
			not and: [ wornAt notNil and: [ equippedAt notNil ] ])
			ifTrue: [ wornAt max: equippedAt ].
	^ CGTGQuickDrawState
		wearing: wearPeriod
		pistol: pistol
		during: pistolPeriod
		holsteredAt: initiallyHolstered
]

{ #category : 'configuring' }
CGTGQuickDrawRule >> weaponDamage: anAttribute [
	self requireCatalogDraft.
	damage := anAttribute
]
