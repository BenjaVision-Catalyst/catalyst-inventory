"
Grants armor to the wearer and allies upon completing a cover-to-cover move.
"
Class {
	#name : 'CGTGLeadershipRule',
	#superclass : 'CGTGTriggeredArmorGrantRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGLeadershipRule >> armorFor: anEvent in: aBuild [
	^ (anEvent factAt: #completedCoverMove) == true
		ifTrue: [ anEvent factAt: #wearerArmor ]
]

{ #category : 'gameplay' }
CGTGLeadershipRule >> grantsOn: anEvent armor: anArmorSnapshot profile: aProfile [
	| distance fraction points |
	distance := anEvent factAt: #nearestEnemyMetres.
	fraction := aProfile first.
	(distance notNil and: [ distance <= 10 ])
		ifTrue: [ fraction := fraction * aProfile fourth ].
	points := fraction * anArmorSnapshot maximum.
	^ (anEvent factAt: #coverRecipients)
		collect: [ :actor | 
			self
				grantTo: actor
				points: points
				forSeconds: aProfile second ]
]
