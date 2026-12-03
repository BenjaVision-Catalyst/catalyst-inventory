Class {
	#name : 'CGTGSandmanRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'testing' }
CGTGSandmanRule >> canDefeatWith: anEvent readyAt: readyTime origin: aWeapon [
	^ anEvent kind == #weaponMeleeHit
		and: [ anEvent source == aWeapon
				and: [ anEvent target notNil
						and: [ (anEvent factAt: #elite) == false
								and: [ readyTime isNil or: [ anEvent time >= readyTime ] ] ] ] ]
]

{ #category : 'gameplay' }
CGTGSandmanRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	(self
		canDefeatWith: anEvent
		readyAt: (aBuild ruleStateFor: self origin: aWeapon)
		origin: aWeapon) ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #defeatEnemy
			target: anEvent target
			value: nil
			confirms: #enemyDefeated}
]

{ #category : 'gameplay' }
CGTGSandmanRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	(self
		canDefeatWith: anEvent
		readyAt: previous
		origin: aWeapon) ifTrue: [ ^ anEvent time + 15 ].
	^ previous
]
