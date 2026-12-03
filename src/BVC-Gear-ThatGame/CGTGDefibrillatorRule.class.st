"
Controls Shocker Punch stun mitigation and Shield and rifle melee bonuses.
"
Class {
	#name : 'CGTGDefibrillatorRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'meleeDamage',
		'group',
		'rifle'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'testing' }
CGTGDefibrillatorRule >> canShockOn: anEvent readyAt: aTime in: aBuild [
	^ anEvent kind == #weaponMeleeHit
		and: [ anEvent target notNil
				and: [ (self usesRifle: anEvent source in: aBuild)
						and: [ aTime isNil or: [ anEvent time >= aTime ] ] ] ]
]

{ #category : 'publishing' }
CGTGDefibrillatorRule >> catalogDependencies [
	^ {meleeDamage.
		group.
		rifle}
]

{ #category : 'gameplay' }
CGTGDefibrillatorRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| enemies additional |
	(anEvent kind == #incomingStatus and: [ (anEvent factAt: #status) == #shock ])
		ifTrue: [ ^ {CGGameplayEffect
					kind: #replaceStatusDuration
					target: anEvent target
					value: (anEvent factAt: #statusDuration) / 2} ].
	(self
		canShockOn: anEvent
		readyAt: (aBuild ruleStateFor: self origin: anItem)
		in: aBuild) ifFalse: [ ^ #() ].
	enemies := {anEvent target}.
	(self usesShieldIn: aBuild)
		ifTrue: [ additional := (anEvent factAt: #nearbyEnemies) ifNil: [ #() ].
			enemies := enemies
					, ((additional
							select: [ :entry | entry key ~~ anEvent target and: [ entry value <= 5 ] ])
							collect: #key) ].
	^ enemies
		collect: [ :enemy | 
			CGGameplayEffect
				kind: #applyStatus
				target: enemy
				value: #shock
				confirms: #statusApplied ]
]

{ #category : 'configuring' }
CGTGDefibrillatorRule >> meleeDamage: anAttribute group: aGroup [
	self requireCatalogDraft.
	meleeDamage := anAttribute.
	group := aGroup
]

{ #category : 'encounter state' }
CGTGDefibrillatorRule >> nextStateAfter: anEvent state: prior in: aBuild origin: anItem [
	^ (self
		canShockOn: anEvent
		readyAt: prior
		in: aBuild) ifTrue: [ anEvent time + 15 ] ifFalse: [ prior ]
]

{ #category : 'configuring' }
CGTGDefibrillatorRule >> rifle: aRifle [
	self requireCatalogDraft.
	rifle := aRifle
]

{ #category : 'stat calculation' }
CGTGDefibrillatorRule >> statContributionsFor: aContext in: aBuild origin: anItem [
	| bonus |
	bonus := (self usesShieldIn: aBuild) ifTrue: [ 1 ] ifFalse: [ 0 ].
	(self usesRifle: aContext sourceItem in: aBuild) ifTrue: [ bonus := bonus + 1 ].
	bonus = 0 ifTrue: [ ^ #() ].
	^ {CGStatContribution
			groupBonus: bonus
			to: meleeDamage
			group: group
			scope: CGStatScope unrestricted}
]

{ #category : 'testing' }
CGTGDefibrillatorRule >> usesRifle: anItem in: aBuild [
	^ anItem notNil
		and: [ anItem item == rifle and: [ aBuild includesEquippedWeapon: anItem ] ]
]

{ #category : 'testing' }
CGTGDefibrillatorRule >> usesShieldIn: aBuild [
	^ aBuild equippedItems
		anySatisfy: [ :item | 
			item item isGadget
				and: [ item type isShield and: [ aBuild isGadgetDeployed: item ] ] ]
]
