Class {
	#name : 'CGTGGeriAndFrekiRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'private' }
CGTGGeriAndFrekiRule >> barrelHitsFrom: anEvent [
	| targets ordered |
	targets := (anEvent factAt: #barrelTargets)
			ifNil: [ self error: 'The Ravenous needs both confirmed barrel outcomes' ].
	ordered := OrderedCollection new.
	targets
		do: [ :enemy | 
			(enemy notNil and: [ (ordered identityIncludes: enemy) not ])
				ifTrue: [ ordered add: enemy ] ].
	^ ordered
		collect: [ :enemy | enemy -> (targets count: [ :target | target == enemy ]) ]
]

{ #category : 'catalog' }
CGTGGeriAndFrekiRule >> catalogDependencies [
	^ {weaponDamage}
]

{ #category : 'gameplay' }
CGTGGeriAndFrekiRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| hits previous shoulder |
	(self firedFrom: anEvent origin: aWeapon) ifFalse: [ ^ #() ].
	hits := self barrelHitsFrom: anEvent.
	previous := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	shoulder := anEvent factAt: #shoulder.
	^ hits
		flatCollect: [ :entry | 
			| charge |
			charge := previous at: entry key ifAbsent: [ nil ].
			(charge notNil and: [ charge shoulder ~~ shoulder ])
				ifTrue: [ self
						effectsForDetonation: charge
						enemy: entry key
						on: anEvent ]
				ifFalse: [ #() ] ]
]

{ #category : 'private' }
CGTGGeriAndFrekiRule >> effectsForDetonation: aCharge enemy: anEnemy on: anEvent [
	| count wearer |
	count := aCharge effectiveness.
	aCharge shoulder == #right
		ifTrue: [ ^ {CGGameplayEffect
					kind: #dealPrimerDamage
					target: anEnemy
					value: count * (anEvent factAt: #weaponDamage)
					confirms: #primerDamageDealt} ].
	wearer := anEvent factAt: #wearer.
	^ {CGBonusArmorEffect
			on: wearer
			armorFraction: count / 25
			forSeconds: 5.
		CGReplacingTimedStatEffect
			grant: {CGStatContribution
						amplifier: 1 + (count / 10)
						to: weaponDamage
						scope: CGArmorPlateStatScope unrestricted}
			to: wearer
			expiresAt: anEvent time + 5
			replacing: self}
]

{ #category : 'private' }
CGTGGeriAndFrekiRule >> firedFrom: anEvent origin: aWeapon [
	^ anEvent kind == #weaponShot and: [ anEvent source == aWeapon ]
]

{ #category : 'gameplay' }
CGTGGeriAndFrekiRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	| defeated hits next shoulder |
	defeated := anEvent defeatedEnemy.
	(self firedFrom: anEvent origin: aWeapon)
		ifFalse: [ (defeated isNil
				or: [ previous isNil or: [ (previous includesKey: defeated) not ] ])
				ifTrue: [ ^ previous ].
			next := previous copy.
			next removeKey: defeated.
			^ next ifEmpty: [ nil ] ifNotEmpty: [ next ] ].
	hits := self barrelHitsFrom: anEvent.
	hits ifEmpty: [ ^ previous ].
	shoulder := anEvent factAt: #shoulder.
	next := previous ifNil: [ IdentityDictionary new ] ifNotNil: [ previous copy ].
	hits
		do: [ :entry | 
			| charge sameSideCount |
			charge := next at: entry key ifAbsent: [ nil ].
			sameSideCount := (charge notNil and: [ charge shoulder == shoulder ])
					ifTrue: [ charge count ]
					ifFalse: [ 0 ].
			next
				at: entry key
				put: (CGTGPrimerCharge shoulder: shoulder count: sameSideCount + entry value) ].
	^ next
]

{ #category : 'catalog' }
CGTGGeriAndFrekiRule >> weaponDamage: anAttribute [
	self requireCatalogDraft.
	weaponDamage := anAttribute
]
