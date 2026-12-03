"
Grants distinct wearer and ally armor when the equipped Shield takes damage.
"
Class {
	#name : 'CGTGProtectorRule',
	#superclass : 'CGTGTriggeredArmorGrantRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'gameplay' }
CGTGProtectorRule >> armorFor: anEvent in: aBuild [
	| shield |
	anEvent kind == #shieldDamaged ifFalse: [ ^ nil ].
	shield := anEvent source.
	((aBuild includesEquippedGadget: shield)
		and: [ aBuild isGadgetDeployed: shield ]) ifFalse: [ ^ nil ].
	((anEvent factAt: #shieldDamage) ifNil: [ 0 ]) <= 0 ifTrue: [ ^ nil ].
	^ anEvent factAt: #wearerArmor
]

{ #category : 'gameplay' }
CGTGProtectorRule >> grantsOn: anEvent armor: anArmorSnapshot profile: aProfile [
	| duration maximum |
	duration := aProfile second.
	maximum := anArmorSnapshot maximum.
	^ {self
			grantTo: anArmorSnapshot wearer
			points: aProfile first * maximum
			forSeconds: duration}
		, ((anEvent factAt: #alliedRecipients)
				collect: [ :ally | 
					self
						grantTo: ally
						points: aProfile fourth * maximum
						forSeconds: duration ])
]
