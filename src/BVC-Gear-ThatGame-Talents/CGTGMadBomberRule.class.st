"
Applies the gameplay radius, aim armor, input cues and defeat refund for grenades.
"
Class {
	#name : 'CGTGMadBomberRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'grenadeRadius',
		'bonusArmour',
		'radiusBonus'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGMadBomberRule >> catalogDependencies [
	^ {grenadeRadius.
		bonusArmour}
]

{ #category : 'gameplay' }
CGTGMadBomberRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| previous current effects armor contribution |
	previous := aBuild ruleStateFor: self origin: aVest.
	current := self
			nextStateAfter: anEvent
			state: previous
			in: aBuild
			origin: aVest.
	effects := OrderedCollection new.
	(previous notNil and: [ current isNil or: [ previous value ~~ current value ] ])
		ifTrue: [ effects
				add: (CGSustainedStatEffect revokeFor: previous value replacing: aVest).
			effects
				add: (CGGameplayEffect
						kind: #grenadeCookingEnabled
						target: previous value
						value: false) ].
	(current notNil and: [ anEvent kind == #grenadeAimChanged ])
		ifTrue: [ armor := anEvent factAt: #wearerArmor.
			contribution := CGStatContribution
					flat: armor maximum * 0.15
					to: bonusArmour
					scope: CGStatScope unrestricted.
			effects
				add: (CGSustainedStatEffect
						grant: {contribution}
						to: current value
						replacing: aVest).
			effects
				add: (CGGameplayEffect
						kind: #grenadeCookingEnabled
						target: current value
						value: (anEvent factAt: #grenadeInput) == #holdFire) ].
	((aBuild equipmentPeriodFor: aVest) notNil
		and: [ self isFirstLethalResolution: anEvent in: aBuild ])
		ifTrue: [ effects
				add: (CGGameplayEffect
						kind: #refundGrenade
						target: anEvent target
						value: 1
						confirms: #grenadeRefunded) ].
	^ effects
]

{ #category : 'configuring' }
CGTGMadBomberRule >> grenadeRadius: aRadiusAttribute bonusArmour: anArmorAttribute radiusBonus: aFraction [
	self requireCatalogDraft.
	grenadeRadius := aRadiusAttribute.
	bonusArmour := anArmorAttribute.
	radiusBonus := aFraction
]

{ #category : 'testing' }
CGTGMadBomberRule >> isFirstLethalResolution: anEvent in: aBuild [
	| defeats |
	anEvent kind == #grenadeResolved ifFalse: [ ^ false ].
	defeats := (anEvent factAt: #grenadeDefeats) ifNil: [ ^ false ].
	defeats <= 0 ifTrue: [ ^ false ].
	^ (aBuild gameplayOutcomes
		anySatisfy: [ :outcome | 
			outcome event kind == #grenadeResolved
				and: [ outcome event source == anEvent source ] ]) not
]

{ #category : 'encounter state' }
CGTGMadBomberRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aVest [
	| period |
	period := (aBuild equipmentPeriodFor: aVest) ifNil: [ ^ nil ].
	anEvent kind == #grenadeAimChanged
		ifTrue: [ ^ (anEvent factAt: #aimingGrenade) == true
				ifTrue: [ period -> anEvent source ] ].
	^ (previous notNil and: [ previous key == period ]) ifTrue: [ previous ]
]

{ #category : 'testing' }
CGTGMadBomberRule >> receivesEventsWhileUnequipped [
	^ true
]

{ #category : 'stat calculation' }
CGTGMadBomberRule >> statContributionsFor: aContext in: aBuild origin: aVest [
	(aBuild equipmentPeriodFor: aVest) ifNil: [ ^ #() ].
	^ {CGStatContribution
			amplifier: 1 + radiusBonus
			to: grenadeRadius
			scope: CGStatScope unrestricted}
]
