Class {
	#name : 'CGTGPackInstinctsRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'criticalChance',
		'criticalDamage'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'private' }
CGTGPackInstinctsRule >> bandAt: distance [
	distance < 15 ifTrue: [ ^ #packInstinctsNear ].
	distance < 25 ifTrue: [ ^ #packInstinctsMiddle ].
	^ #packInstinctsFar
]

{ #category : 'private' }
CGTGPackInstinctsRule >> bonusesFor: band inCombatMode: aMode [
	| scope outer middle |
	scope := CGStatScope unrestricted.
	outer := aMode == #pvp ifTrue: [ 0.18 ] ifFalse: [ 0.25 ].
	middle := aMode == #pvp ifTrue: [ 0.08 ] ifFalse: [ 0.10 ].
	band == #packInstinctsNear
		ifTrue: [ ^ {CGStatContribution
					flat: outer
					to: criticalDamage
					scope: scope} ].
	band == #packInstinctsFar
		ifTrue: [ ^ {CGStatContribution
					flat: outer
					to: criticalChance
					scope: scope} ].
	^ {CGStatContribution
			flat: middle
			to: criticalChance
			scope: scope.
		CGStatContribution
			flat: middle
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
	| wearer distance band bonuses recipients mode |
	(anEvent hitEnemy and: [ aBuild includesEquippedWeapon: anEvent source ])
		ifFalse: [ ^ #() ].
	distance := (anEvent factAt: #distanceMetres) ifNil: [ ^ #() ].
	wearer := (anEvent factAt: #attacker)
			ifNil: [ (anEvent factAt: #wearerArmor)
					ifNotNil: [ :presentValue | presentValue wearer ] ].
	wearer ifNil: [ ^ #() ].
	band := self bandAt: distance.
	mode := aBuild combatModeForEvent: anEvent.
	bonuses := self bonusesFor: band inCombatMode: mode.
	recipients := OrderedCollection with: wearer.
	((anEvent factAt: #allyDistances) ifNil: [ #() ])
		do: [ :entry | (recipients identityIncludes: entry key) ifFalse: [ recipients add: entry key ] ].
	^ recipients
		collect: [ :recipient | 
			(CGTGPackInstinctsEffect
				grant: bonuses
				to: recipient
				from: aMask
				forBand: band)
				combatMode: mode;
				yourself ]
]
