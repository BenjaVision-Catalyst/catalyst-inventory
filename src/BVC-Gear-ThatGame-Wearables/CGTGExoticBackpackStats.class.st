Class {
	#name : 'CGTGExoticBackpackStats',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'catalog building' }
CGTGExoticBackpackStats >> acostaBagPassives [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(armourKitCapacity grenadeCapacity ammoCapacity ammoCapacityGroup gadgetRepair gadgetBonusGroup statusEffects)
		build: [ :kits :grenades :ammo :ammoGroup :repair :gadgetGroup :status | 
			| pve pvp common |
			pve := CGStatScope sourceType: nil combatMode: #pve.
			pvp := CGStatScope sourceType: nil combatMode: #pvp.
			common := CGStatScope unrestricted.
			CGTGPassiveStatRule new
				bonuses: {CGStatContribution
							flat: 1
							to: kits
							scope: pve.
						CGStatContribution
							flat: 2
							to: kits
							scope: pvp.
						CGStatContribution
							flat: 3
							to: grenades
							scope: common.
						CGStatContribution
							groupBonus: 0.25
							to: ammo
							group: ammoGroup
							scope: pve.
						CGStatContribution
							groupBonus: 0.20
							to: ammo
							group: ammoGroup
							scope: pvp.
						CGStatContribution
							groupBonus: 0.10
							to: repair
							group: gadgetGroup
							scope: common.
						CGStatContribution
							flat: 0.10
							to: status
							scope: pve.
						CGStatContribution
							flat: 0.06
							to: status
							scope: pvp};
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticBackpackStats >> armourKitCapacity [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Armour Kit Capacity';
		unit: #count;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticBackpackStats >> armourKitCapacityStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #armourKitCapacity
		groups: #()
		caps: #()
]

{ #category : 'catalog building' }
CGTGExoticBackpackStats >> combatMedicPassives [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(manualReviveSpeed weakenedDuration)
		build: [ :revive :weakened | 
			| pve pvp |
			pve := CGStatScope sourceType: nil combatMode: #pve.
			pvp := CGStatScope sourceType: nil combatMode: #pvp.
			CGTGPassiveStatRule new
				bonuses: {CGStatContribution
							flat: 0.80
							to: revive
							scope: pve.
						CGStatContribution
							flat: 0.75
							to: revive
							scope: pvp.
						CGStatContribution
							amplifier: 0.50
							to: weakened
							scope: pve.
						CGStatContribution
							amplifier: 0.70
							to: weakened
							scope: pvp};
				yourself ])
		linking: #(hive gadgetEfficiency gadgetHaste statusEffects gadgetDamage gadgetRepair gadgetDuration gadgetHealth gadgetBonusGroup gadgetDurabilityGroup)
			configure: [ :rule :hive :efficiency :haste :status :damage :repair :duration :health :gadgetBonus :durability | 
				| flat grouped hivePve hivePvp |
				flat := {efficiency.
						haste.
						status}.
				grouped := {damage -> gadgetBonus.
						repair -> gadgetBonus.
						duration -> durability.
						health -> durability}.
				hivePve := CGTGStatBonusProfile
						flat: flat
						grouped: grouped
						scope: (CGStatScope sourceType: hive combatMode: #pve).
				hivePvp := CGTGStatBonusProfile
						flat: flat
						grouped: grouped
						scope: (CGStatScope sourceType: hive combatMode: #pvp).
				rule
					addBonuses: (hivePve contributionsFor: 0.45) , (hivePvp contributionsFor: 0.30) ];
		yourself
]

{ #category : 'catalog building' }
CGTGExoticBackpackStats >> grenadeCapacity [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Grenade Capacity';
		unit: #count;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticBackpackStats >> grenadeCapacityStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #grenadeCapacity
		groups: #()
		caps: #()
]

{ #category : 'catalog building' }
CGTGExoticBackpackStats >> manualReviveSpeed [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Manual Revive Speed';
		unit: #fraction;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticBackpackStats >> manualReviveSpeedStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #manualReviveSpeed
		groups: #()
		caps: #()
]

{ #category : 'catalog building' }
CGTGExoticBackpackStats >> weakenedDuration [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Weakened Duration';
		unit: #seconds;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticBackpackStats >> weakenedDurationStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #weakenedDuration
		groups: #()
		caps: #()
]
