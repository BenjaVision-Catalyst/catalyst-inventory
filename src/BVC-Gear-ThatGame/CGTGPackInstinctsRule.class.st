Class {
	#name : 'CGTGPackInstinctsRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'criticalChance',
		'criticalDamage'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'private' }
CGTGPackInstinctsRule >> bandAt: distance [
	distance < 15 ifTrue: [ ^ #packInstinctsNear ].
	distance < 25 ifTrue: [ ^ #packInstinctsMiddle ].
	^ #packInstinctsFar
]

{ #category : 'private' }
CGTGPackInstinctsRule >> bonusesFor: band [
	| scope |
	scope := CGStatScope unrestricted.
	band == #packInstinctsNear
		ifTrue: [ ^ {CGStatContribution
					flat: 0.25
					to: criticalDamage
					scope: scope} ].
	band == #packInstinctsFar
		ifTrue: [ ^ {CGStatContribution
					flat: 0.25
					to: criticalChance
					scope: scope} ].
	^ {CGStatContribution
			flat: 0.10
			to: criticalChance
			scope: scope.
		CGStatContribution
			flat: 0.10
			to: criticalDamage
			scope: scope}
]

{ #category : 'validation' }
CGTGPackInstinctsRule >> catalogDependencies [
	^ {criticalChance.
		criticalDamage}
]

{ #category : 'initialization' }
CGTGPackInstinctsRule >> criticalChance: chance damage: damage [
	criticalChance := chance.
	criticalDamage := damage
]

{ #category : 'gameplay' }
CGTGPackInstinctsRule >> effectsFor: anEvent in: aBuild origin: aMask [
	| wearer distance band bonuses recipients |
	(anEvent hitEnemy and: [ aBuild includesEquippedWeapon: anEvent source ])
		ifFalse: [ ^ #() ].
	distance := (anEvent factAt: #distanceMetres) ifNil: [ ^ #() ].
	wearer := (anEvent factAt: #attacker)
			ifNil: [ (anEvent factAt: #wearerArmor) ifNotNil: #wearer ].
	wearer ifNil: [ ^ #() ].
	band := self bandAt: distance.
	bonuses := self bonusesFor: band.
	recipients := OrderedCollection with: wearer.
	((anEvent factAt: #allyDistances) ifNil: [ #() ])
		do: [ :entry | (recipients identityIncludes: entry key) ifFalse: [ recipients add: entry key ] ].
	^ recipients
		collect: [ :recipient | 
			CGTGPackInstinctsEffect
				grant: bonuses
				to: recipient
				from: aMask
				forBand: band ]
]
