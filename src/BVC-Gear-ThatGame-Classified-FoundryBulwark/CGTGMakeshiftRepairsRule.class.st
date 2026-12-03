Class {
	#name : 'CGTGMakeshiftRepairsRule',
	#superclass : 'CGClassifiedSetRule',
	#instVars : [
		'processRefinery',
		'improvedMaterials'
	],
	#category : 'BVC-Gear-ThatGame-Classified-FoundryBulwark',
	#package : 'BVC-Gear-ThatGame-Classified-FoundryBulwark'
}

{ #category : 'private' }
CGTGMakeshiftRepairsRule >> activeShieldOn: anEvent in: aBuild [
	| deployed specified |
	specified := anEvent factAt: #activeShield.
	deployed := aBuild equippedItems
			select: [ :item | 
				item item isGadget
					and: [ item type isShield and: [ aBuild isGadgetDeployed: item ] ] ].
	specified
		ifNotNil: [ ^ (deployed identityIncludes: specified) ifTrue: [ specified ] ].
	^ deployed size = 1 ifTrue: [ deployed first ]
]

{ #category : 'catalog support' }
CGTGMakeshiftRepairsRule >> catalogDependencies [
	^ {processRefinery.
		improvedMaterials}
]

{ #category : 'initialization' }
CGTGMakeshiftRepairsRule >> chestTalent: aChestTalent backpackTalent: aBackpackTalent [
	processRefinery := aChestTalent.
	improvedMaterials := aBackpackTalent
]

{ #category : 'private' }
CGTGMakeshiftRepairsRule >> durationInMode: aMode in: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: processRefinery.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 8 ] ifFalse: [ 12 ] ]
		ifFalse: [ upgraded ifTrue: [ 5 ] ifFalse: [ 10 ] ]
]

{ #category : 'gameplay' }
CGTGMakeshiftRepairsRule >> effectsFor: anEvent in: aBuild origin: anActivation [
	| damage shield mode points seconds armorRepair |
	(#(wearerDamaged shieldDamaged) includes: anEvent kind) ifFalse: [ ^ #() ].
	anEvent kind == #shieldDamaged
		ifTrue: [ shield := anEvent source.
			((aBuild includesEquippedGadget: shield) and: [ shield type isShield ])
				ifFalse: [ ^ #() ].
			damage := anEvent factAt: #shieldDamage ]
		ifFalse: [ shield := self activeShieldOn: anEvent in: aBuild.
			damage := anEvent factAt: #damage ].
	(damage isNil or: [ damage <= 0 ]) ifTrue: [ ^ #() ].
	mode := aBuild combatModeForEvent: anEvent.
	points := damage * (self repairFractionInMode: mode in: anActivation).
	seconds := self durationInMode: mode in: anActivation.
	armorRepair := self
			repair: points
			over: seconds
			to: anEvent target
			kind: #repairArmorOverTime
			confirms: #armorRepairStarted
			mode: mode.
	^ shield
		ifNil: [ {armorRepair} ]
		ifNotNil: [ {armorRepair.
				self
					repair: points
					over: seconds
					to: shield
					kind: #repairGadgetOverTime
					confirms: #gadgetRepairStarted
					mode: mode} ]
]

{ #category : 'private' }
CGTGMakeshiftRepairsRule >> repair: points over: duration to: target kind: aKind confirms: confirmation mode: aMode [
	^ (CGGameplayEffect
		kind: aKind
		target: target
		value: points
		confirms: confirmation)
		initializeDurationSeconds: duration;
		combatMode: aMode;
		yourself
]

{ #category : 'private' }
CGTGMakeshiftRepairsRule >> repairFractionInMode: aMode in: anActivation [
	| upgraded |
	upgraded := anActivation activeTalents identityIncludes: improvedMaterials.
	^ aMode == #pvp
		ifTrue: [ upgraded ifTrue: [ 0.40 ] ifFalse: [ 0.30 ] ]
		ifFalse: [ upgraded ifTrue: [ 0.35 ] ifFalse: [ 0.25 ] ]
]
