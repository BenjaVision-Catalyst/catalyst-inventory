Class {
	#name : 'CGTGRegicideRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'gameplay' }
CGTGRegicideRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| defeated neighbours eligible |
	(anEvent source == aWeapon and: [ anEvent wasHeadshot ]) ifFalse: [ ^ #() ].
	defeated := anEvent defeatedEnemy ifNil: [ ^ #() ].
	neighbours := (anEvent nearbyEnemiesOf: defeated)
			ifNil: [ self error: 'Regicide needs the confirmed distances from the defeated enemy' ].
	eligible := neighbours
			select: [ :entry | entry key ~~ defeated and: [ entry value <= 5 ] ]
			thenCollect: #key.
	^ {CGTGRegicideExplosion centeredOn: defeated eligibleEnemies: eligible}
]
