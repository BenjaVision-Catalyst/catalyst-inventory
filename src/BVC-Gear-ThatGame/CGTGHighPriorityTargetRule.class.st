Class {
	#name : 'CGTGHighPriorityTargetRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'private' }
CGTGHighPriorityTargetRule >> amplifierOn: anEvent [
	| roster targetRole targetTier |
	roster := (anEvent factAt: #hostilesInCombat)
			ifNil: [ self error: 'High Priority Target needs the confirmed combat roster' ].
	targetRole := (roster roleOf: anEvent target) ifNil: [ ^ 1 ].
	targetTier := self priorityTierFor: targetRole.
	^ (roster roles
		anySatisfy: [ :role | (self priorityTierFor: role) < targetTier ])
		ifTrue: [ 1 ]
		ifFalse: [ 9 / 4 ]
]

{ #category : 'catalog' }
CGTGHighPriorityTargetRule >> catalogDependencies [
	^ {weaponDamage}
]

{ #category : 'gameplay' }
CGTGHighPriorityTargetRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| factor effects bonus |
	(anEvent source == aWeapon and: [ anEvent shotHitEnemy ]) ifFalse: [ ^ #() ].
	factor := self amplifierOn: anEvent.
	bonus := (anEvent factAt: #headhunterBonus) ifNil: [ 0 ].
	effects := OrderedCollection new.
	factor = 1
		ifFalse: [ effects
				add: (CGGameplayEffect
						modifyShotDamageOf: aWeapon
						with: (CGStatContribution
								amplifier: factor
								to: weaponDamage
								scope: CGStatScope equippedItem)) ].
	bonus > 0
		ifTrue: [ effects
				add: (CGHeadhunterDamageEffect
						addResolvedShotDamage: bonus * factor
						to: aWeapon
						attribute: weaponDamage) ].
	^ effects
]

{ #category : 'private' }
CGTGHighPriorityTargetRule >> priorityTierFor: aRole [
	(#(hunter rogue leader tank shield heavyWeapons rpg medic controller warhound marauder)
		includes: aRole) ifTrue: [ ^ 1 ].
	(#(support engineer bodyguard immobilizer bomber miniTank droneOperator)
		includes: aRole) ifTrue: [ ^ 2 ].
	^ 3
]

{ #category : 'catalog' }
CGTGHighPriorityTargetRule >> weaponDamage: anAttribute [
	self requireCatalogDraft.
	weaponDamage := anAttribute
]
