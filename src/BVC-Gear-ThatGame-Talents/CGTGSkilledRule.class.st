"
Resets active gadget cooldowns on a successful defeat roll or banks one reset.
"
Class {
	#name : 'CGTGSkilledRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'pveChance',
		'pvpChance'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'testing' }
CGTGSkilledRule >> consumesBankOn: anEvent state: banked [
	^ banked == true
		and: [ anEvent kind == #gadgetCooldownStarted
				and: [ anEvent source item cooldownDuration > 0 ] ]
]

{ #category : 'gameplay' }
CGTGSkilledRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| banked |
	banked := aBuild ruleStateFor: self origin: aVest.
	(self consumesBankOn: anEvent state: banked)
		ifTrue: [ ^ {CGGameplayEffect resetGadgetCooldownOf: anEvent source token: anEvent} ].
	(self successfulDefeat: anEvent in: aBuild) ifFalse: [ ^ #() ].
	^ (aBuild coolingGadgetsAt: anEvent time)
		collect: [ :gadget | 
			CGGameplayEffect
				resetGadgetCooldownOf: gadget
				token: (aBuild currentGadgetCooldownFor: gadget) resetToken ]
]

{ #category : 'encounter state' }
CGTGSkilledRule >> nextStateAfter: anEvent state: banked in: aBuild origin: aVest [
	(self consumesBankOn: anEvent state: banked) ifTrue: [ ^ nil ].
	((self successfulDefeat: anEvent in: aBuild)
		and: [ (aBuild coolingGadgetsAt: anEvent time) isEmpty ]) ifTrue: [ ^ true ].
	^ banked
]

{ #category : 'configuring' }
CGTGSkilledRule >> pveChance: aPvEChance pvpChance: aPvPChance [
	self requireCatalogDraft.
	pveChance := aPvEChance.
	pvpChance := aPvPChance
]

{ #category : 'testing' }
CGTGSkilledRule >> successfulDefeat: anEvent in: aBuild [
	| sample chance |
	(anEvent kind == #gadgetDamagedEnemy
		and: [ anEvent defeatedEnemy notNil
				and: [ aBuild includesEquippedGadget: anEvent source ] ])
		ifFalse: [ ^ false ].
	sample := (anEvent factAt: #chanceSample) ifNil: [ ^ false ].
	chance := anEvent combatMode == #pvp
			ifTrue: [ pvpChance ]
			ifFalse: [ pveChance ].
	^ sample < chance
]
