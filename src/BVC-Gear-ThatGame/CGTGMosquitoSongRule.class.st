Class {
	#name : 'CGTGMosquitoSongRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'damageTaken'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'catalog' }
CGTGMosquitoSongRule >> catalogDependencies [
	^ {damageTaken}
]

{ #category : 'catalog' }
CGTGMosquitoSongRule >> damageTaken: anAttribute [
	self requireCatalogDraft.
	damageTaken := anAttribute
]

{ #category : 'gameplay' }
CGTGMosquitoSongRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| enemy agent stacks |
	(anEvent source == aWeapon and: [ anEvent hitEnemy ]) ifFalse: [ ^ #() ].
	enemy := anEvent target.
	agent := (anEvent factAt: #mosquitoAgent)
			ifNil: [ self error: 'Mosquito Song needs the confirmed shared encounter state' ].
	stacks := anEvent factAt: #mosquitoPendingStacks.
	stacks < 4
		ifTrue: [ ^ {CGGameplayEffect
					kind: #addMosquitoStack
					target: enemy
					value: anEvent time + 5} ].
	^ {(CGGameplayEffect
			kind: #forceEnemyTarget
			target: enemy
			value: agent
			confirms: #enemyTargetForced) initializeDurationSeconds: 5.
		CGReplacingTimedStatEffect
			grant: {CGStatContribution
						amplifier: 5 / 4
						to: damageTaken
						scope: CGArmorDamageStatScope unrestricted}
			to: enemy
			expiresAt: anEvent time + 5
			replacing: self class}
]
