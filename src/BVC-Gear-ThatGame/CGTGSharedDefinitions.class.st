"
Authors the shared ThatGame equipment types, interfaces, calculations and specializations.
"
Class {
	#name : 'CGTGSharedDefinitions',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'socket interfaces' }
CGTGSharedDefinitions >> ammunitionBelt [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Ammunition Belt';
		yourself
]

{ #category : 'item types' }
CGTGSharedDefinitions >> backpack [
	<itemTypeDefinition>
	^ (self wearableTypeNamed: 'Backpack')
		addTalentPool: #backpackTalents;
		yourself
]

{ #category : 'stat calculation' }
CGTGSharedDefinitions >> burnResistanceStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #burnResistance
		groups: #()
		caps: {CGStatCap
					at: #final
					minimum: 0
					maximum: 1}
]

{ #category : 'item types' }
CGTGSharedDefinitions >> chemLauncher [
	<itemTypeDefinition>
	^ self gadgetTypeNamed: 'Chem Launcher'
]

{ #category : 'item types' }
CGTGSharedDefinitions >> chest [
	<itemTypeDefinition>
	^ (self wearableTypeNamed: 'Chest')
		addTalentPool: #chestTalents;
		yourself
]

{ #category : 'definitions' }
CGTGSharedDefinitions >> damageTakenStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #damageTaken
		groups: #()
		caps: #()
]

{ #category : 'item types' }
CGTGSharedDefinitions >> decoy [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGDecoyType;
		label: 'Decoy';
		configure: [ :type | type proficiencyTarget: 10 ];
		yourself
]

{ #category : 'specializations' }
CGTGSharedDefinitions >> demolitionist [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Demolitionist';
		yourself
]

{ #category : 'item types' }
CGTGSharedDefinitions >> drone [
	<itemTypeDefinition>
	^ self gadgetTypeNamed: 'Drone'
]

{ #category : 'item types' }
CGTGSharedDefinitions >> firefly [
	<itemTypeDefinition>
	^ self gadgetTypeNamed: 'Firefly'
]

{ #category : 'specializations' }
CGTGSharedDefinitions >> firewall [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Firewall';
		yourself
]

{ #category : 'socket interfaces' }
CGTGSharedDefinitions >> fixedMagazine [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Fixed Magazine';
		yourself
]

{ #category : 'modification types' }
CGTGSharedDefinitions >> fixedMagazineType [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Fixed Magazine Modification';
		addSocketInterface: #fixedMagazine;
		yourself
]

{ #category : 'socket interfaces' }
CGTGSharedDefinitions >> fixedUnderbarrel [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Fixed Underbarrel';
		yourself
]

{ #category : 'modification types' }
CGTGSharedDefinitions >> fixedUnderbarrelType [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Fixed Underbarrel Modification';
		addSocketInterface: #fixedUnderbarrel;
		yourself
]

{ #category : 'stat calculation' }
CGTGSharedDefinitions >> gadgetBonusGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Gadget Bonus';
		yourself
]

{ #category : 'stat calculation' }
CGTGSharedDefinitions >> gadgetDamageStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #gadgetDamage
		groups: #(gadgetBonusGroup totalGadgetDamageGroup)
		caps: #()
]

{ #category : 'stat calculation' }
CGTGSharedDefinitions >> gadgetRepairStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #gadgetRepair
		groups: #(gadgetBonusGroup totalGadgetRepairGroup)
		caps: #()
]

{ #category : 'stat calculation' }
CGTGSharedDefinitions >> gadgetTierStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #gadgetTier
		groups: #()
		caps: {CGStatCap
					at: #final
					minimum: 0
					maximum: 6}
]

{ #category : 'catalog building' }
CGTGSharedDefinitions >> gadgetTypeNamed: aLabel [
	^ CGItemTypeSpec new
		typeClass: CGGadgetType;
		label: aLabel;
		configure: [ :type | type proficiencyTarget: 10 ];
		yourself
]

{ #category : 'item types' }
CGTGSharedDefinitions >> gloves [
	<itemTypeDefinition>
	^ self wearableTypeNamed: 'Gloves'
]

{ #category : 'specializations' }
CGTGSharedDefinitions >> gunner [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Gunner';
		yourself
]

{ #category : 'stat calculation' }
CGTGSharedDefinitions >> hazardProtectionStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #hazardProtection
		groups: #()
		caps: {CGStatCap
					at: #final
					minimum: 0
					maximum: 1}
]

{ #category : 'socket interfaces' }
CGTGSharedDefinitions >> highMagnificationOpticMount [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'High-Magnification Optic Mount';
		yourself
]

{ #category : 'item types' }
CGTGSharedDefinitions >> hive [
	<itemTypeDefinition>
	^ self gadgetTypeNamed: 'Hive'
]

{ #category : 'socket interfaces' }
CGTGSharedDefinitions >> integratedMagazine [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Integrated Magazine';
		yourself
]

{ #category : 'socket interfaces' }
CGTGSharedDefinitions >> ironSights [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Iron Sights';
		yourself
]

{ #category : 'item types' }
CGTGSharedDefinitions >> kneepads [
	<itemTypeDefinition>
	^ self wearableTypeNamed: 'Kneepads'
]

{ #category : 'socket interfaces' }
CGTGSharedDefinitions >> longOpticsRail [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Long Optics Rail';
		yourself
]

{ #category : 'socket interfaces' }
CGTGSharedDefinitions >> longUnderbarrelRail [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Long Underbarrel Rail';
		yourself
]

{ #category : 'socket interfaces' }
CGTGSharedDefinitions >> magazine556 [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '5.56 Magazine';
		yourself
]

{ #category : 'socket interfaces' }
CGTGSharedDefinitions >> magazine762 [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '7.62 Magazine';
		yourself
]

{ #category : 'stat calculation' }
CGTGSharedDefinitions >> magazineCapacityStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #magazineCapacity
		groups: #(magazineSizeGroup weaponTalentGroup)
		caps: #()
]

{ #category : 'socket interfaces' }
CGTGSharedDefinitions >> marksman762Magazine [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Marksman 7.62 Magazine';
		yourself
]

{ #category : 'item types' }
CGTGSharedDefinitions >> mask [
	<itemTypeDefinition>
	^ self wearableTypeNamed: 'Mask'
]

{ #category : 'socket interfaces' }
CGTGSharedDefinitions >> microOpticsRail [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Micro Optics Rail';
		yourself
]

{ #category : 'stat calculation' }
CGTGSharedDefinitions >> movementSpeedGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Movement Speed Bonuses';
		yourself
]

{ #category : 'stat calculation' }
CGTGSharedDefinitions >> movementSpeedStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #movementSpeed
		groups: #(movementSpeedGroup)
		caps: #()
]

{ #category : 'item types' }
CGTGSharedDefinitions >> pulse [
	<itemTypeDefinition>
	^ self gadgetTypeNamed: 'Pulse'
]

{ #category : 'item types' }
CGTGSharedDefinitions >> seeker [
	<itemTypeDefinition>
	^ self gadgetTypeNamed: 'Seeker'
]

{ #category : 'specializations' }
CGTGSharedDefinitions >> sharpshooter [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Sharpshooter';
		yourself
]

{ #category : 'item types' }
CGTGSharedDefinitions >> shield [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGShieldType;
		label: 'Shield';
		configure: [ :type | type proficiencyTarget: 10 ];
		yourself
]

{ #category : 'socket interfaces' }
CGTGSharedDefinitions >> shortOpticsRail [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Short Optics Rail';
		yourself
]

{ #category : 'socket interfaces' }
CGTGSharedDefinitions >> shortUnderbarrelRail [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Short Underbarrel Rail';
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharedDefinitions >> situationalBonusArmor [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Situational Bonus Armor';
		unit: #fraction;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharedDefinitions >> situationalBonusArmorStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #situationalBonusArmor
		groups: #()
		caps: #()
]

{ #category : 'item types' }
CGTGSharedDefinitions >> smartCover [
	<itemTypeDefinition>
	^ self gadgetTypeNamed: 'Smart Cover'
]

{ #category : 'item types' }
CGTGSharedDefinitions >> stickyBomb [
	<itemTypeDefinition>
	^ self gadgetTypeNamed: 'Sticky Bomb'
]

{ #category : 'specializations' }
CGTGSharedDefinitions >> survivalist [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Survivalist';
		yourself
]

{ #category : 'specializations' }
CGTGSharedDefinitions >> technician [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Technician';
		yourself
]

{ #category : 'stat calculation' }
CGTGSharedDefinitions >> threatStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #threat
		groups: #(threatGroup)
		caps: #()
]

{ #category : 'stat calculation' }
CGTGSharedDefinitions >> totalWeaponDamageGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Total Weapon Damage';
		yourself
]

{ #category : 'item types' }
CGTGSharedDefinitions >> trap [
	<itemTypeDefinition>
	^ self gadgetTypeNamed: 'Trap'
]

{ #category : 'socket interfaces' }
CGTGSharedDefinitions >> tubularMagazine [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Tubular Magazine';
		yourself
]

{ #category : 'item types' }
CGTGSharedDefinitions >> turret [
	<itemTypeDefinition>
	^ self gadgetTypeNamed: 'Turret'
]

{ #category : 'stat calculation' }
CGTGSharedDefinitions >> weaponDamageBonusRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #weaponDamageBonus
		to: #weaponDamage
		operation: #groupBonus
		group: #weaponDamageGroup
		scope: CGStatScope equippedItem
]

{ #category : 'stat calculation' }
CGTGSharedDefinitions >> weaponDamageGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Weapon Damage';
		yourself
]

{ #category : 'stat calculation' }
CGTGSharedDefinitions >> weaponDamageStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #weaponDamage
		groups: #(weaponDamageGroup totalWeaponDamageGroup)
		caps: #()
]

{ #category : 'catalog definitions' }
CGTGSharedDefinitions >> weaponExpertiseRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			CGTGWeaponExpertiseRule new
				weaponDamage: damage group: group;
				yourself ]
]

{ #category : 'catalog building' }
CGTGSharedDefinitions >> wearableTypeNamed: aLabel [
	^ CGItemTypeSpec new
		typeClass: CGGearType;
		label: aLabel;
		expertisePerLevel: 0.01
			cap: 30
			requiringUse: 10;
		yourself
]
