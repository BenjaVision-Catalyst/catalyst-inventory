"
Authors the shared ThatGame equipment types, interfaces, calculations and specializations.
"
Class {
	#name : 'CGThatGameSharedDefinitions',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'socket interfaces' }
CGThatGameSharedDefinitions >> ammunitionBelt [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Ammunition Belt';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> backpack [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGearType;
		label: 'Backpack';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> chemLauncher [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGadgetType;
		label: 'Chem Launcher';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> chest [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGearType;
		label: 'Chest';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> decoy [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGadgetType;
		label: 'Decoy';
		yourself
]

{ #category : 'specializations' }
CGThatGameSharedDefinitions >> demolitionist [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Demolitionist';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> drone [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGadgetType;
		label: 'Drone';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> firefly [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGadgetType;
		label: 'Firefly';
		yourself
]

{ #category : 'specializations' }
CGThatGameSharedDefinitions >> firewall [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Firewall';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> gloves [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGearType;
		label: 'Gloves';
		yourself
]

{ #category : 'specializations' }
CGThatGameSharedDefinitions >> gunner [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Gunner';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> hive [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGadgetType;
		label: 'Hive';
		yourself
]

{ #category : 'socket interfaces' }
CGThatGameSharedDefinitions >> integratedMagazine [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Integrated Magazine';
		yourself
]

{ #category : 'socket interfaces' }
CGThatGameSharedDefinitions >> ironSights [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Iron Sights';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> kneepads [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGearType;
		label: 'Kneepads';
		yourself
]

{ #category : 'socket interfaces' }
CGThatGameSharedDefinitions >> longOpticsRail [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Long Optics Rail';
		yourself
]

{ #category : 'socket interfaces' }
CGThatGameSharedDefinitions >> longUnderbarrelRail [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Long Underbarrel Rail';
		yourself
]

{ #category : 'socket interfaces' }
CGThatGameSharedDefinitions >> magazine556 [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '5.56 Magazine';
		yourself
]

{ #category : 'socket interfaces' }
CGThatGameSharedDefinitions >> magazine762 [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: '7.62 Magazine';
		yourself
]

{ #category : 'stat calculation' }
CGThatGameSharedDefinitions >> magazineCapacityStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #magazineCapacity
		groups: #(weaponTalentGroup)
		caps: #()
]

{ #category : 'socket interfaces' }
CGThatGameSharedDefinitions >> marksman762Magazine [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Marksman 7.62 Magazine';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> mask [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGearType;
		label: 'Mask';
		yourself
]

{ #category : 'socket interfaces' }
CGThatGameSharedDefinitions >> microOpticsRail [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Micro Optics Rail';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> pulse [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGadgetType;
		label: 'Pulse';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> seeker [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGadgetType;
		label: 'Seeker';
		yourself
]

{ #category : 'specializations' }
CGThatGameSharedDefinitions >> sharpshooter [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Sharpshooter';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> shield [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGadgetType;
		label: 'Shield';
		yourself
]

{ #category : 'socket interfaces' }
CGThatGameSharedDefinitions >> shortOpticsRail [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Short Optics Rail';
		yourself
]

{ #category : 'socket interfaces' }
CGThatGameSharedDefinitions >> shortUnderbarrelRail [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Short Underbarrel Rail';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> smartCover [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGadgetType;
		label: 'Smart Cover';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> stickyBomb [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGadgetType;
		label: 'Sticky Bomb';
		yourself
]

{ #category : 'specializations' }
CGThatGameSharedDefinitions >> survivalist [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Survivalist';
		yourself
]

{ #category : 'specializations' }
CGThatGameSharedDefinitions >> technician [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Technician';
		yourself
]

{ #category : 'stat calculation' }
CGThatGameSharedDefinitions >> totalWeaponDamageGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Total Weapon Damage';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> trap [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGadgetType;
		label: 'Trap';
		yourself
]

{ #category : 'socket interfaces' }
CGThatGameSharedDefinitions >> tubularMagazine [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Tubular Magazine';
		yourself
]

{ #category : 'item types' }
CGThatGameSharedDefinitions >> turret [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGadgetType;
		label: 'Turret';
		yourself
]

{ #category : 'stat calculation' }
CGThatGameSharedDefinitions >> weaponDamageBonusRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #weaponDamageBonus
		to: #weaponDamage
		operation: #groupBonus
		group: #weaponDamageGroup
		scope: CGStatScope equippedItem
]

{ #category : 'stat calculation' }
CGThatGameSharedDefinitions >> weaponDamageGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Weapon Damage';
		yourself
]

{ #category : 'stat calculation' }
CGThatGameSharedDefinitions >> weaponDamageStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #weaponDamage
		groups: #(weaponDamageGroup totalWeaponDamageGroup)
		caps: #()
]
