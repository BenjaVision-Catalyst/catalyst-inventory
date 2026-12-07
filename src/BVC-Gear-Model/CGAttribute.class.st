"
Defines the meaning and unit of a Gear statistic.
"
Class {
	#name : 'CGAttribute',
	#superclass : 'CGLabelledCatalogDefinition',
	#instVars : [
		'unit'
	],
	#classVars : [
		'LegacyCatalogKeys'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'private' }
CGAttribute class >> legacyCatalogKeys [
	"Historical labels and units for snapshots written before attributes had catalog keys."

	^ LegacyCatalogKeys
		ifNil: [ LegacyCatalogKeys := Dictionary
					newFromPairs: {'Accuracy'.
							#(fraction accuracy).
							'Ammunition Capacity'.
							#(rounds ammoCapacity).
							'Armour'.
							#(points armour).
							'Armour Kit Capacity'.
							#(count armourKitCapacity).
							'Armour on Kill'.
							#(fraction armourOnKill).
							'Armour on Kill Amount'.
							#(points armourOnKillAmount).
							'Armour Regeneration'.
							#(pointsPerSecond armourRegeneration).
							'Armour Regeneration Rate'.
							#(fraction armourRegenerationRate).
							'Bleed Damage'.
							#(points bleedDamage).
							'Bleed Duration'.
							#(seconds bleedDuration).
							'Bleed Resistance'.
							#(fraction bleedResistance).
							'Blind Resistance'.
							#(fraction blindResistance).
							'Bonus Armour'.
							#(points bonusArmour).
							'Burn Damage'.
							#(points burnDamage).
							'Burn Duration'.
							#(seconds burnDuration).
							'Burn Resistance'.
							#(fraction burnResistance).
							'Critical Hit Chance'.
							#(fraction criticalHitChance).
							'Critical Hit Damage'.
							#(fraction criticalHitDamage).
							'Damage Dealt'.
							#(points damageDealt).
							'Damage Taken'.
							#(points damageTaken).
							'Damage to Armour'.
							#(fraction damageToArmour).
							'Damage to Targets Out of Cover'.
							#(fraction damageToTargetsOutOfCover).
							'Deaf Resistance'.
							#(fraction deafResistance).
							'Disorient Resistance'.
							#(fraction disorientResistance).
							'Disrupt Resistance'.
							#(fraction disruptResistance).
							'Ensnare Resistance'.
							#(fraction ensnareResistance).
							'Explosive Damage'.
							#(points explosiveDamage).
							'Explosive Resistance'.
							#(fraction explosiveResistance).
							'Explosive Stagger Resistance'.
							#(fraction explosiveStaggerResistance).
							'Gadget Active Regeneration Bonus'.
							#(fraction gadgetActiveRegenerationBonus).
							'Gadget Ammo Bonus'.
							#(count gadgetAmmoBonus).
							'Gadget Damage'.
							#(points gadgetDamage).
							'Gadget Damage Bonus'.
							#(fraction gadgetDamageBonus).
							'Gadget Duration'.
							#(seconds gadgetDuration).
							'Gadget Duration Bonus'.
							#(fraction gadgetDurationBonus).
							'Gadget Efficiency'.
							#(fraction gadgetEfficiency).
							'Gadget Haste'.
							#(fraction gadgetHaste).
							'Gadget Health'.
							#(points gadgetHealth).
							'Gadget Health Bonus'.
							#(fraction gadgetHealthBonus).
							'Gadget Range'.
							#(metres gadgetRange).
							'Gadget Range Bonus'.
							#(fraction gadgetRangeBonus).
							'Gadget Repair'.
							#(points gadgetRepair).
							'Gadget Repair Bonus'.
							#(fraction gadgetRepairBonus).
							'Gadget Tier'.
							#(points gadgetTier).
							'Grenade Capacity'.
							#(count grenadeCapacity).
							'Grenade Damage'.
							#(points grenadeDamage).
							'Grenade Radius'.
							#(metres grenadeRadius).
							'Hazard Protection'.
							#(fraction hazardProtection).
							'Headshot Damage'.
							#(fraction headshotDamage).
							'Health'.
							#(points health).
							'Health Damage'.
							#(fraction healthDamage).
							'Health on Kill'.
							#(fraction healthOnKill).
							'Incoming Repair'.
							#(fraction incomingRepair).
							'Incoming Repairs'.
							#(fraction incomingRepairs).
							'Intrinsic Accuracy Bonus'.
							#(fraction intrinsicAccuracyBonus).
							'Intrinsic Weapon Damage Bonus'.
							#(fraction intrinsicWeaponDamageBonus).
							'Magazine Capacity'.
							#(rounds magazineCapacity).
							'Magazine Size Bonus'.
							#(fraction magazineSizeBonus).
							'Manual Revive Speed'.
							#(fraction manualReviveSpeed).
							'Melee Damage'.
							#(points meleeDamage).
							'Melee Damage Bonus'.
							#(fraction meleeDamageBonus).
							'Movement Debuff Immunity'.
							#(fraction movementDebuffImmunity).
							'Movement Speed'.
							#(metresPerSecond movementSpeed).
							'Optimal Range'.
							#(metres optimalRange).
							'Optimal Range Bonus'.
							#(fraction optimalRangeBonus).
							'Outgoing Healing'.
							#(fraction outgoingHealing).
							'Protection from Elites'.
							#(fraction protectionFromElites).
							'Pulse Resistance'.
							#(fraction pulseResistance).
							'Rate of Fire'.
							#(roundsPerMinute rateOfFire).
							'Rate of Fire Bonus'.
							#(fraction rateOfFireBonus).
							'Recoil Penalty'.
							#(fraction recoilPenalty).
							'Reduced Threat'.
							#(fraction reducedThreat).
							'Reload Speed'.
							#(fraction reloadSpeed).
							'Reload Time'.
							#(seconds reloadTime).
							'Scanner Pulse Haste'.
							#(fraction scannerPulseHaste).
							'Scope Magnification'.
							#(multiplier scopeMagnification).
							'Shock Resistance'.
							#(fraction shockResistance).
							'Situational Bonus Armor'.
							#(fraction situationalBonusArmor).
							'Stability'.
							#(fraction stability).
							'Status Effects'.
							#(fraction statusEffects).
							'Status Movement Impairment'.
							#(fraction statusMovementImpairment).
							'Swap Speed'.
							#(fraction swapSpeed).
							'Threat'.
							#(points threat).
							'Utility'.
							#(count utility).
							'Weakened Duration'.
							#(seconds weakenedDuration).
							'Weapon Damage'.
							#(points weaponDamage).
							'Weapon Damage Bonus'.
							#(fraction weaponDamageBonus).
							'Weapon Handling'.
							#(fraction weaponHandling)} ]
]

{ #category : 'catalog validation' }
CGAttribute >> catalogValidationErrors [
	^ self unit
		ifNil: [ {'Specify the unit for attribute ' , self label asString} ]
		ifNotNil: [ #() ]
]

{ #category : 'private' }
CGAttribute >> legacyStatIdentityKey [
	| entry |
	entry := self class legacyCatalogKeys at: self label ifAbsent: [ ^ nil ].
	^ self unit = entry first ifTrue: [ entry second ]
]

{ #category : 'catalog authoring' }
CGAttribute >> registerInCatalog: aCatalog [
	^ aCatalog registerAttribute: self
]

{ #category : 'accessing' }
CGAttribute >> unit [
	^ unit
]

{ #category : 'accessing' }
CGAttribute >> unit: aUnit [
	self requireCatalogDraft.
	(aUnit isNil or: [ aUnit isSymbol ])
		ifFalse: [ self error: 'An attribute unit must be a symbol' ].
	unit := aUnit
]

{ #category : 'descriptions' }
CGAttribute >> unitDescription [
	<magritteDescription>
	^ MASymbolDescription new
		accessor: #unit;
		label: 'Unit';
		priority: 30;
		yourself
]
