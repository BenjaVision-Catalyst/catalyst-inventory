Class {
	#name : 'CGTGPatriotRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'damageAttributes',
		'wavingTheFlag',
		'patrioticBoost'
	],
	#category : 'BVC-Gear-ThatGame-Classified-TruePatriot',
	#package : 'BVC-Gear-ThatGame-Classified-TruePatriot'
}

{ #category : 'catalog' }
CGTGPatriotRule >> catalogDependencies [
	^ {wavingTheFlag.
		patrioticBoost} , damageAttributes
]

{ #category : 'initialization' }
CGTGPatriotRule >> damageAttributes: attributes [
	self requireCatalogDraft.
	damageAttributes := attributes asArray copy
]

{ #category : 'gameplay' }
CGTGPatriotRule >> damageModifiersFor: aFlag fractions: fractions [
	| factor |
	aFlag == #white ifTrue: [ ^ #() ].
	factor := aFlag == #red
			ifTrue: [ 1 + fractions first ]
			ifFalse: [ 1 - fractions third ].
	^ damageAttributes
		collect: [ :attribute | 
			CGStatContribution
				amplifier: factor
				to: attribute
				scope: CGStatScope unrestricted ]
]

{ #category : 'gameplay' }
CGTGPatriotRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| mode previous after effects fractions explosion |
	mode := aBuild combatModeForEvent: anEvent.
	previous := aBuild ruleStateFor: self origin: anActivation.
	after := self
			flagsAfter: anEvent
			before: previous
			mode: mode
			in: aBuild
			origin: anActivation.
	fractions := self fractionsIn: mode origin: anActivation.
	effects := self
			flagEffectsFrom: previous
			to: after
			event: anEvent
			mode: mode
			fractions: fractions.
	(self
		whiteRecipientsAfter: anEvent
		markedIn: after
		build: aBuild)
		do: [ :actor | 
			effects
				add: (CGGameplayEffect
						kind: #restoreArmor
						target: actor
						value: fractions second
						confirms: #armorRestored) ].
	explosion := self
			explosionAfter: anEvent
			from: previous
			mode: mode
			origin: anActivation.
	explosion ifNotNil: [ effects add: explosion ].
	^ effects
]

{ #category : 'gameplay' }
CGTGPatriotRule >> explosionAfter: anEvent from: previous mode: aMode origin: anActivation [
	| flags damage |
	(anActivation pieceCount >= 4
		and: [ anEvent kind == #enemyDefeated
				and: [ previous notNil and: [ previous combatMode == aMode ] ] ])
		ifFalse: [ ^ nil ].
	flags := previous flagsOn: anEvent target.
	flags size = 3 ifFalse: [ ^ nil ].
	damage := (anEvent factAt: #wearerTotalHealthAndArmor) ifNil: [ ^ nil ].
	(anEvent factAt: #targetIsNamed) == true ifTrue: [ damage := damage * 0.5 ].
	^ CGTGFullFlagExplosion
		on: anEvent target
		damage: damage
		radius: (aMode == #pvp ifTrue: [ 6 ] ifFalse: [ 5 ])
]

{ #category : 'gameplay' }
CGTGPatriotRule >> flagEffectsFrom: previous to: after event: anEvent mode: aMode fractions: fractions [
	| effects |
	effects := OrderedCollection new.
	previous
		ifNotNil: [ previous
				flagsDo: [ :enemy :flag :token | 
					(after isNil
						or: [ ((after flagsOn: enemy) at: flag ifAbsent: [ nil ]) ~~ token ])
						ifTrue: [ effects
								add: (CGTGPatriotFlagEffect
										removeFlag: flag
										on: enemy
										token: token) ] ] ].
	after
		ifNotNil: [ after
				flagsDo: [ :enemy :flag :token | 
					token == anEvent
						ifTrue: [ effects
								add: ((CGTGPatriotFlagEffect
										flag: flag
										on: enemy
										contributions: (self damageModifiersFor: flag fractions: fractions)
										token: token)
										combatMode: aMode;
										yourself) ] ] ].
	^ effects
]

{ #category : 'gameplay' }
CGTGPatriotRule >> flagsAfter: anEvent before: previous mode: aMode in: aBuild origin: anActivation [
	| state flag |
	(anActivation pieceCount < 4 or: [ anEvent kind == #combatEnded ])
		ifTrue: [ ^ nil ].
	state := (previous notNil and: [ previous combatMode == aMode ])
			ifTrue: [ previous copy ]
			ifFalse: [ CGTGPatriotState mode: aMode startsAt: anEvent time ].
	anEvent kind == #enemyDefeated
		ifTrue: [ state removeFlagsFrom: anEvent target ].
	(anEvent hitEnemy
		and: [ anEvent defeatedEnemy isNil
				and: [ aBuild includesEquippedWeapon: anEvent source ] ])
		ifTrue: [ flag := state
					currentFlagAt: anEvent time
					interval: (self phaseSecondsIn: aMode origin: anActivation).
			state
				addFlag: flag
				to: anEvent target
				token: anEvent ].
	^ state
]

{ #category : 'balance' }
CGTGPatriotRule >> fractionsIn: aMode origin: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: patrioticBoost.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ #(0.10 0.02 0.10) ] ifFalse: [ #(0.06 0.01 0.06) ] ]
		ifFalse: [ upgraded ifTrue: [ #(0.30 0.05 0.20) ] ifFalse: [ #(0.15 0.02 0.10) ] ]
]

{ #category : 'gameplay' }
CGTGPatriotRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| after |
	after := self
			flagsAfter: anEvent
			before: previous
			mode: (aBuild combatModeForEvent: anEvent)
			in: aBuild
			origin: anActivation.
	(self
		whiteRecipientsAfter: anEvent
		markedIn: after
		build: aBuild) ifNotEmpty: [ after recordWhiteRepairAt: anEvent time ].
	^ after
]

{ #category : 'balance' }
CGTGPatriotRule >> phaseSecondsIn: aMode origin: anActivation [
	(anActivation activeTalents identityIncludes: wavingTheFlag) ifFalse: [ ^ 2 ].
	^ aMode == #pvp ifTrue: [ 1.4 ] ifFalse: [ 1 ]
]

{ #category : 'testing' }
CGTGPatriotRule >> receivesEventsWhileUnequipped [
	^ true
]

{ #category : 'initialization' }
CGTGPatriotRule >> wavingTheFlag: chestTalent patrioticBoost: backpackTalent [
	self requireCatalogDraft.
	wavingTheFlag := chestTalent.
	patrioticBoost := backpackTalent
]

{ #category : 'gameplay' }
CGTGPatriotRule >> whiteRecipientsAfter: anEvent markedIn: aState build: aBuild [
	| observations allies attacker wearer |
	(aState notNil
		and: [ anEvent hitEnemy
				and: [ ((aState flagsOn: anEvent target) includesKey: #white)
						and: [ aState lastWhiteRepairAt isNil
								or: [ anEvent time - aState lastWhiteRepairAt >= 1 ] ] ] ])
		ifFalse: [ ^ #() ].
	observations := aBuild proximityObservation.
	allies := observations
			ifNil: [ #() ]
			ifNotNil: [ (observations factAt: #alliedDistances) collect: #key ].
	attacker := anEvent factAt: #attacker.
	((aBuild includesEquippedWeapon: anEvent source)
		or: [ allies identityIncludes: attacker ]) ifFalse: [ ^ #() ].
	wearer := observations ifNotNil: [ :presentValue | presentValue source ].
	wearer
		ifNil: [ wearer := (anEvent factAt: #wearerArmor)
					ifNil: [ attacker ]
					ifNotNil: [ :presentValue | presentValue wearer ] ].
	^ wearer ifNil: [ allies ] ifNotNil: [ {wearer} , allies ]
]
