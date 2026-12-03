Class {
	#name : 'CGTGSymbiosisRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'private' }
CGTGSymbiosisRule >> acceptsDeployment: anEvent in: aBuild origin: aWeapon [
	| shield deployedAt |
	anEvent target == aWeapon ifFalse: [ ^ false ].
	shield := anEvent source.
	((aBuild includesEquippedGadget: shield)
		and: [ aBuild isGadgetDeployed: shield ]) ifFalse: [ ^ false ].
	deployedAt := aBuild confirmedGadgetDeploymentStartedAt: shield.
	(deployedAt notNil and: [ anEvent startsAt < deployedAt ])
		ifTrue: [ self error: 'The interval starts before confirmed Shield deployment' ].
	^ true
]

{ #category : 'private' }
CGTGSymbiosisRule >> deployedShieldFor: anEvent in: aBuild [
	| specified shields |
	specified := anEvent factAt: #deployedShield.
	specified
		ifNotNil: [ ^ ((aBuild includesEquippedGadget: specified)
				and: [ aBuild isGadgetDeployed: specified ]) ifTrue: [ specified ] ].
	shields := aBuild equippedItems
			select: [ :item | 
				item item isGadget
					and: [ item type isShield and: [ aBuild isGadgetDeployed: item ] ] ].
	shields size > 1
		ifTrue: [ self error: 'A confirmed repair needs the deployed Shield it affects' ].
	^ shields size = 1 ifTrue: [ shields first ]
]

{ #category : 'gameplay' }
CGTGSymbiosisRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| amount shield |
	anEvent kind == #shieldDeploymentInterval
		ifTrue: [ (self
				acceptsDeployment: anEvent
				in: aBuild
				origin: aWeapon) ifFalse: [ ^ #() ].
			amount := anEvent duration / 10.
			^ amount > 0
				ifTrue: [ {CGGameplayEffect
							kind: #drainShieldHealth
							target: anEvent source
							value: amount
							confirms: #shieldHealthDrained} ]
				ifFalse: [ #() ] ].
	(anEvent source == aWeapon and: [ anEvent hitEnemy ]) ifFalse: [ ^ #() ].
	amount := (anEvent factAt: #damage) ifNil: [ ^ #() ].
	amount = 0 ifTrue: [ ^ #() ].
	shield := (self deployedShieldFor: anEvent in: aBuild) ifNil: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #repairShieldHealth
			target: shield
			value: amount / 4
			confirms: #shieldHealthRepaired}
]

{ #category : 'gameplay' }
CGTGSymbiosisRule >> encounterStateOwnerIn: aBuild origin: aWeapon [
	^ aBuild
]

{ #category : 'gameplay' }
CGTGSymbiosisRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aWeapon [
	| shield last updated |
	(anEvent kind == #shieldDeploymentInterval
		and: [ self
				acceptsDeployment: anEvent
				in: aBuild
				origin: aWeapon ]) ifFalse: [ ^ previous ].
	shield := anEvent source.
	last := previous ifNotNil: [ previous at: shield ifAbsent: [ nil ] ].
	(last notNil and: [ anEvent startsAt < last ])
		ifTrue: [ self error: 'Shield deployment intervals cannot overlap' ].
	updated := previous
			ifNil: [ IdentityDictionary new ]
			ifNotNil: [ previous copy ].
	updated at: shield put: anEvent time.
	^ updated
]
