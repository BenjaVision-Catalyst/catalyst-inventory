"
The specialization unlocks that fit the named specialist gadget variants.
"
Class {
	#name : 'CGTGSpecializationGadgetMods',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Catalog',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Catalog'
}

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> carbonFiberFrame [
	<modDefinition>
	^ (self
		gadgetModNamed: 'Carbon Fiber Frame'
		comment: 'Increases Tactician Drone scan range by 20%.'
		requires: #sharpshooter)
		addFixed: #gadgetRangeBonus magnitude: 0.20;
		addGameplayRule: #carbonFiberFrameEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> carbonFiberFrameEffect [
	<gameplayRuleSpec>
	^ self
		modifies: 'Scan Range'
		in: #droneTactician
		attribute: #gadgetRangeBonus
		operation: #relative
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> cycloneMagazine [
	<modDefinition>
	^ (self
		gadgetModNamed: 'Cyclone Magazine'
		comment: 'Adds one mortar round to the Artillery Turret.'
		requires: #demolitionist)
		addFixed: #gadgetAmmoBonus magnitude: 1;
		addGameplayRule: #cycloneMagazineEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> cycloneMagazineEffect [
	<gameplayRuleSpec>
	^ self
		modifies: 'Ammo'
		in: #turretArtillery
		attribute: #gadgetAmmoBonus
		operation: #flat
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> directionalTransmitter [
	<modDefinition>
	^ (self
		gadgetModNamed: 'Directional Transmitter'
		comment: 'Increases Banshee Pulse effect radius by 15%.'
		requires: #gunner)
		addFixed: #gadgetRangeBonus magnitude: 0.15;
		addGameplayRule: #directionalTransmitterEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> directionalTransmitterEffect [
	<gameplayRuleSpec>
	^ self
		modifies: 'Radius'
		in: #pulseBanshee
		attribute: #gadgetRangeBonus
		operation: #relative
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> gadgetActiveRegenerationBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Active Regeneration Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> gadgetAmmoBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Ammo Bonus';
		unit: #count;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> gadgetModInterface [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Gadget Mod';
		yourself
]

{ #category : 'catalog building' }
CGTGSpecializationGadgetMods >> gadgetModNamed: aLabel comment: aComment requires: aSpecializationName [
	^ CGItemSpec new
		itemClass: CGMod;
		label: aLabel;
		comment: aComment;
		type: #gadgetModification;
		requiredSpecialization: aSpecializationName;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> gadgetModification [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Gadget Modification';
		addSocketInterface: #gadgetModInterface;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> gadgetRangeBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Range Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> grapheneBattery [
	<modDefinition>
	^ (self
		gadgetModNamed: 'Graphene Battery'
		comment: 'Increases Tactician Drone duration by 15%.'
		requires: #sharpshooter)
		addFixed: #gadgetDurationBonus magnitude: 0.15;
		addGameplayRule: #grapheneBatteryEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> grapheneBatteryEffect [
	<gameplayRuleSpec>
	^ self
		modifies: 'Duration'
		in: #droneTactician
		attribute: #gadgetDurationBonus
		operation: #relative
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> larreaTridentataInfusion [
	<modDefinition>
	^ (self
		gadgetModNamed: 'Larrea tridentata Infusion'
		comment: 'Increases Mender Seeker healing by 15%.'
		requires: #survivalist)
		addFixed: #gadgetRepairBonus magnitude: 0.15;
		addGameplayRule: #larreaTridentataInfusionEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> larreaTridentataInfusionEffect [
	<gameplayRuleSpec>
	^ self
		modifies: 'Healing'
		in: #seekerMender
		attribute: #gadgetRepairBonus
		operation: #relative
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> liquidCooling [
	<modDefinition>
	^ (self
		gadgetModNamed: 'Liquid Cooling'
		comment: 'Increases Artificer Hive duration by 10%.'
		requires: #technician)
		addFixed: #gadgetDurationBonus magnitude: 0.10;
		addGameplayRule: #liquidCoolingEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> liquidCoolingEffect [
	<gameplayRuleSpec>
	^ self
		modifies: 'Duration'
		in: #hiveArtificer
		attribute: #gadgetDurationBonus
		operation: #relative
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> macromolecularCoverings [
	<modDefinition>
	^ (self
		gadgetModNamed: 'Macromolecular Coverings'
		comment: 'Increases Striker Shield regeneration while active by 8%.'
		requires: #firewall)
		addFixed: #gadgetActiveRegenerationBonus magnitude: 0.08;
		addGameplayRule: #macromolecularCoveringsEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> macromolecularCoveringsEffect [
	<gameplayRuleSpec>
	^ self
		modifies: 'Active / Regeneration'
		in: #shieldStriker
		attribute: #gadgetActiveRegenerationBonus
		operation: #relative
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> magneticDisc [
	<modDefinition>
	^ (self
		gadgetModNamed: 'Magnetic Disc'
		comment: 'Increases Mender Seeker health by 15%.'
		requires: #survivalist)
		addFixed: #gadgetHealthBonus magnitude: 0.15;
		addGameplayRule: #magneticDiscEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> magneticDiscEffect [
	<gameplayRuleSpec>
	^ self
		modifies: 'Health'
		in: #seekerMender
		attribute: #gadgetHealthBonus
		operation: #relative
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> microwaveAmplifier [
	<modDefinition>
	^ (self
		gadgetModNamed: 'Microwave Amplifier'
		comment: 'Increases Banshee Pulse disorient duration by 15%.'
		requires: #gunner)
		addFixed: #gadgetDurationBonus magnitude: 0.15;
		addGameplayRule: #microwaveAmplifierEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> microwaveAmplifierEffect [
	<gameplayRuleSpec>
	^ self
		modifies: 'Disorient Duration'
		in: #pulseBanshee
		attribute: #gadgetDurationBonus
		operation: #relative
]

{ #category : 'catalog building' }
CGTGSpecializationGadgetMods >> modifies: aTrackLabel in: aGadgetName attribute: anAttributeName operation: anOperation [
	^ (CGGameplayRuleSpec
		references: {anAttributeName}
		build: [ :attribute | 
			CGGadgetTrackModifier new
				attribute: attribute operation: anOperation;
				yourself ])
		linking: {aGadgetName}
			configure: [ :modifier :gadget | modifier track: (gadget statTrackNamed: aTrackLabel) ];
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> shdCpuV2 [
	<modDefinition>
	^ (self
		gadgetModNamed: 'SHD CPU V.2'
		comment: 'Increases Artillery Turret damage by 10%.'
		requires: #demolitionist)
		addFixed: #gadgetDamageBonus magnitude: 0.10;
		addGameplayRule: #shdCpuV2Effect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> shdCpuV2Effect [
	<gameplayRuleSpec>
	^ self
		modifies: 'Damage'
		in: #turretArtillery
		attribute: #gadgetDamageBonus
		operation: #relative
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> shockHardenedFrame [
	<modDefinition>
	^ (self
		gadgetModNamed: 'Shock Hardened Frame'
		comment: 'Increases Striker Shield health by 8%.'
		requires: #firewall)
		addFixed: #gadgetHealthBonus magnitude: 0.08;
		addGameplayRule: #shockHardenedFrameEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> shockHardenedFrameEffect [
	<gameplayRuleSpec>
	^ self
		modifies: 'Health'
		in: #shieldStriker
		attribute: #gadgetHealthBonus
		operation: #relative
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> upgradedSensorPackage [
	<modDefinition>
	^ (self
		gadgetModNamed: 'Upgraded Sensor Package'
		comment: 'Increases Artificer Hive range by 10%.'
		requires: #technician)
		addFixed: #gadgetRangeBonus magnitude: 0.10;
		addGameplayRule: #upgradedSensorPackageEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> upgradedSensorPackageEffect [
	<gameplayRuleSpec>
	^ self
		modifies: 'Range'
		in: #hiveArtificer
		attribute: #gadgetRangeBonus
		operation: #relative
]
