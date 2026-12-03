Class {
	#name : 'CGTGAgonizingBiteRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'catalog' }
CGTGAgonizingBiteRule >> catalogDependencies [
	^ {weaponDamage}
]

{ #category : 'gameplay' }
CGTGAgonizingBiteRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| state effects hits expired needsMark |
	state := (aBuild ruleStateFor: self origin: aWeapon)
			ifNil: [ CGTGAgonizingBiteState empty ].
	(self
		selectsMarkOn: anEvent
		state: state
		origin: aWeapon)
		ifTrue: [ ^ self markEffectsFrom: state markedEnemy to: (self selectedEnemyOn: anEvent) ].
	effects := OrderedCollection new.
	expired := anEvent kind == #encounterTick
			and: [ state windowExpiredAt: anEvent time ].
	needsMark := expired and: [ state markedEnemy isNil ].
	(state markedEnemy notNil and: [ anEvent defeatedEnemy == state markedEnemy ])
		ifTrue: [ effects addAll: (self markEffectsFrom: state markedEnemy to: nil).
			needsMark := (state hasCriticalWindowAt: anEvent time) not ].
	needsMark
		ifTrue: [ effects
				add: (CGGameplayEffect
						kind: #requestTargetScan
						target: aWeapon
						value: nil) ].
	(anEvent source == aWeapon and: [ anEvent kind == #weaponShot ])
		ifFalse: [ ^ effects ].
	hits := self
			hitsMarkOn: anEvent
			state: state
			origin: aWeapon.
	(hits or: [ state hasCriticalWindowAt: anEvent time ])
		ifTrue: [ effects
				add: (CGGameplayEffect
						kind: #guaranteeCriticalHit
						target: aWeapon
						value: nil) ].
	hits
		ifTrue: [ effects addAll: (self markEffectsFrom: state markedEnemy to: nil).
			effects
				add: (CGGameplayEffect
						modifyShotDamageOf: aWeapon
						with: (CGStatContribution
								amplifier: 6 / 5
								to: weaponDamage
								scope: CGStatScope equippedItem)) ].
	^ effects
]

{ #category : 'private' }
CGTGAgonizingBiteRule >> hitsMarkOn: anEvent state: state origin: aWeapon [
	^ anEvent source == aWeapon
		and: [ anEvent shotHitEnemy and: [ anEvent target == state markedEnemy ] ]
]

{ #category : 'private' }
CGTGAgonizingBiteRule >> markEffectsFrom: previous to: selected [
	| effects |
	effects := OrderedCollection new.
	previous == selected ifTrue: [ ^ effects ].
	previous
		ifNotNil: [ effects
				add: (CGGameplayEffect
						kind: #clearDiamondbackMark
						target: previous
						value: nil) ].
	selected
		ifNotNil: [ effects
				add: (CGGameplayEffect
						kind: #markDiamondbackTarget
						target: selected
						value: nil) ].
	^ effects
]

{ #category : 'gameplay' }
CGTGAgonizingBiteRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	| state |
	state := previous ifNil: [ CGTGAgonizingBiteState empty ].
	(self
		selectsMarkOn: anEvent
		state: state
		origin: aWeapon) ifTrue: [ ^ state marking: (self selectedEnemyOn: anEvent) ].
	(self
		hitsMarkOn: anEvent
		state: state
		origin: aWeapon) ifTrue: [ ^ state openingWindowAt: anEvent time ].
	(state markedEnemy notNil and: [ anEvent defeatedEnemy == state markedEnemy ])
		ifTrue: [ ^ state marking: nil ].
	(anEvent kind == #encounterTick and: [ state windowExpiredAt: anEvent time ])
		ifTrue: [ ^ state endingWindow ].
	^ previous
]

{ #category : 'private' }
CGTGAgonizingBiteRule >> selectedEnemyOn: anEvent [
	| enemies nearby sample |
	enemies := (anEvent factAt: #nearbyEnemies)
			ifNil: [ self error: 'Agonizing Bite mark selection needs observed enemy distances' ].
	enemies ifEmpty: [ ^ nil ].
	nearby := enemies select: [ :entry | entry value <= 20 ].
	nearby ifEmpty: [ ^ (enemies detectMin: #value) key ].
	nearby size = 1 ifTrue: [ ^ nearby first key ].
	sample := (anEvent factAt: #targetSample)
			ifNil: [ self
					error: 'Agonizing Bite needs the confirmed random sample when multiple enemies are in range' ].
	^ (nearby at: ((sample * nearby size) floor + 1 min: nearby size)) key
]

{ #category : 'private' }
CGTGAgonizingBiteRule >> selectsMarkOn: anEvent state: state origin: aWeapon [
	anEvent source == aWeapon ifFalse: [ ^ false ].
	anEvent kind == #weaponReloaded ifTrue: [ ^ true ].
	^ anEvent kind == #weaponTargetScan
		and: [ state markedEnemy isNil and: [ (state hasCriticalWindowAt: anEvent time) not ] ]
]

{ #category : 'catalog' }
CGTGAgonizingBiteRule >> weaponDamage: anAttribute [
	self requireCatalogDraft.
	weaponDamage := anAttribute
]
