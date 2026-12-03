Class {
	#name : 'CGTGHealingNanitesRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'healingGadgets',
		'gadgetDuration',
		'gadgetRange',
		'gadgetRepair',
		'hazardProtection',
		'overchargedNanites',
		'improvedDampeners'
	],
	#category : 'BVC-Gear-ThatGame-Classified-OrtizReficere',
	#package : 'BVC-Gear-ThatGame-Classified-OrtizReficere'
}

{ #category : 'testing' }
CGTGHealingNanitesRule >> canProtectAfter: anEvent in: aBuild blockedUntil: cooldowns [
	| expires |
	(anEvent kind == #armorRepaired
		and: [ (anEvent factAt: #allied) == true
				and: [ anEvent target notNil
						and: [ (self isHealingGadget: anEvent source in: aBuild)
								and: [ ((anEvent factAt: #repairAmount) ifNil: [ 0 ]) > 0 ] ] ] ])
		ifFalse: [ ^ false ].
	expires := cooldowns
			ifNotNil: [ cooldowns at: anEvent target ifAbsent: [ nil ] ].
	^ expires isNil or: [ anEvent time >= expires ]
]

{ #category : 'catalog' }
CGTGHealingNanitesRule >> catalogDependencies [
	^ {gadgetDuration.
		gadgetRange.
		gadgetRepair.
		hazardProtection.
		overchargedNanites.
		improvedDampeners} , healingGadgets
]

{ #category : 'balance' }
CGTGHealingNanitesRule >> coverageFactorIn: aMode origin: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: improvedDampeners.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 0.60 ] ifFalse: [ 0.40 ] ]
		ifFalse: [ upgraded ifTrue: [ 0.75 ] ifFalse: [ 0.25 ] ]
]

{ #category : 'gameplay' }
CGTGHealingNanitesRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| cooldowns mode bonus expires effect |
	cooldowns := aBuild ruleStateFor: self origin: anActivation.
	(self
		canProtectAfter: anEvent
		in: aBuild
		blockedUntil: cooldowns) ifFalse: [ ^ #() ].
	mode := aBuild combatModeForEvent: anEvent.
	bonus := CGStatContribution
			flat: (self protectionFractionIn: mode)
			to: hazardProtection
			scope: (CGStatScope recipient: anEvent target).
	expires := anEvent time + (self protectionSecondsIn: mode).
	effect := CGTimedStatEffect
			grant: {bonus}
			to: anEvent target
			expiresAt: expires.
	effect combatMode: mode.
	^ {effect}
]

{ #category : 'initialization' }
CGTGHealingNanitesRule >> gadgetDuration: duration gadgetRange: range gadgetRepair: repair hazardProtection: protection [
	self requireCatalogDraft.
	gadgetDuration := duration.
	gadgetRange := range.
	gadgetRepair := repair.
	hazardProtection := protection
]

{ #category : 'initialization' }
CGTGHealingNanitesRule >> healingGadgets: gadgets overchargedNanites: chestTalent improvedDampeners: backpackTalent [
	self requireCatalogDraft.
	healingGadgets := gadgets asArray copy.
	overchargedNanites := chestTalent.
	improvedDampeners := backpackTalent
]

{ #category : 'testing' }
CGTGHealingNanitesRule >> isHealingGadget: anItem in: aBuild [
	^ (aBuild equippedItems identityIncludes: anItem)
		and: [ healingGadgets identityIncludes: anItem item ]
]

{ #category : 'gameplay' }
CGTGHealingNanitesRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anActivation [
	| cooldowns |
	cooldowns := previous
			ifNil: [ IdentityDictionary new ]
			ifNotNil: [ previous select: [ :expiry | anEvent time < expiry ] ].
	(self
		canProtectAfter: anEvent
		in: aBuild
		blockedUntil: cooldowns)
		ifTrue: [ cooldowns
				at: anEvent target
				put: anEvent time + (self protectionSecondsIn: (aBuild combatModeForEvent: anEvent)) ].
	^ cooldowns isEmpty ifFalse: [ cooldowns ]
]

{ #category : 'balance' }
CGTGHealingNanitesRule >> protectionFractionIn: aMode [
	^ aMode == #pvp ifTrue: [ 0.20 ] ifFalse: [ 0.30 ]
]

{ #category : 'balance' }
CGTGHealingNanitesRule >> protectionSecondsIn: aMode [
	^ aMode == #pvp ifTrue: [ 18 ] ifFalse: [ 10 ]
]

{ #category : 'balance' }
CGTGHealingNanitesRule >> repairFactorIn: aMode origin: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: overchargedNanites.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 2.20 ] ifFalse: [ 1.80 ] ]
		ifFalse: [ upgraded ifTrue: [ 2.50 ] ifFalse: [ 2.00 ] ]
]

{ #category : 'calculating' }
CGTGHealingNanitesRule >> statContributionsFor: aContext in: aBuild origin: anActivation [
	| mode coverage repair |
	(self isHealingGadget: aContext sourceItem in: aBuild) ifFalse: [ ^ #() ].
	mode := aContext effectiveCombatMode.
	coverage := self coverageFactorIn: mode origin: anActivation.
	repair := self repairFactorIn: mode origin: anActivation.
	^ {CGStatContribution
			amplifier: coverage
			to: gadgetDuration
			scope: CGStatScope unrestricted.
		CGStatContribution
			amplifier: coverage
			to: gadgetRange
			scope: CGStatScope unrestricted.
		CGStatContribution
			amplifier: repair
			to: gadgetRepair
			scope: CGStatScope unrestricted}
]
