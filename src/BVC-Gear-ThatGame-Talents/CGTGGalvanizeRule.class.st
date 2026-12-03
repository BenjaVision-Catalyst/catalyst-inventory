"
Grants armor after the wearer applies an eligible hostile status.
"
Class {
	#name : 'CGTGGalvanizeRule',
	#superclass : 'CGTGTriggeredArmorGrantRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGGalvanizeRule >> armorFor: anEvent in: aBuild [
	(anEvent kind == #statusApplied
		and: [ anEvent target notNil
				and: [ (anEvent factAt: #targetIsEnemy) == true
						and: [ #(blind ensnare confuse shock) includes: (anEvent factAt: #status) ] ] ])
		ifFalse: [ ^ nil ].
	^ anEvent factAt: #wearerArmor
]

{ #category : 'gameplay' }
CGTGGalvanizeRule >> grantsOn: anEvent armor: anArmorSnapshot profile: aProfile [
	| nearby points wearer |
	wearer := anArmorSnapshot wearer.
	points := aProfile first * anArmorSnapshot maximum.
	nearby := (anEvent factAt: #alliedDistances)
			select: [ :entry | entry key ~~ wearer and: [ entry value <= aProfile fourth ] ].
	^ {self
			grantTo: wearer
			points: points
			forSeconds: aProfile second}
		, (nearby
				collect: [ :entry | 
					self
						grantTo: entry key
						points: points
						forSeconds: aProfile second ])
]
