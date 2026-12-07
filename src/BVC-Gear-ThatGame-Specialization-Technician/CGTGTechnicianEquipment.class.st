Class {
	#name : 'CGTGTechnicianEquipment',
	#superclass : 'CGTGGadgetVariants',
	#category : 'BVC-Gear-ThatGame-Specialization-Technician',
	#package : 'BVC-Gear-ThatGame-Specialization-Technician'
}

{ #category : 'catalog definitions' }
CGTGTechnicianEquipment >> empGrenade [
	<itemDefinition>
	^ (CGTGSpecializationGrenades new
		grenadeNamed: 'EMP Grenade'
		comment: 'Disrupts affected electrical abilities in its area.'
		requires: #technician)
		configure: [ :grenade | 
			grenade
				statuses: #(disrupt)
				delivery: #area
				targetKind: #electricalAbility
				duration: nil
				damages: nil ];
		yourself
]

{ #category : 'gadget variants' }
CGTGTechnicianEquipment >> hiveArtificer [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Artificer Hive'
		variant: 'Artificer'
		type: #hive
		cooldown: 'Refill Speed'
		tracks: {self
					track: 'Refill Speed'
					unit: #seconds
					base: 11.3
					tiers: {#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#(haste 1.5)}.
				self
					track: 'Charges'
					unit: nil
					base: 8
					tiers: (self flatTiers: #(4 8 12 16 20 24 24)).
				self
					track: 'Range'
					unit: #metres
					base: 8
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 2)).
				self
					track: 'Duration'
					unit: #seconds
					base: 180
					tiers: self unchangedTiers.
				self
					track: 'Health'
					unit: nil
					base: 796347
					tiers: (self relativeTiers: #(0.7 1.4 2.1 2.8 3.5 4.2 4.2)).
				self
					track: 'Buff Amount'
					unit: #fraction
					base: 0.1
					tiers: (self relativeTiers: #(1 2 3 4 5 6 7)).
				self
					track: 'Buff Duration'
					unit: #seconds
					base: 10
					tiers: self unchangedTiers.
				self
					track: 'Skill Repair'
					unit: nil
					base: 0.1
					tiers: self unchangedTiers.
				self
					track: 'Skill Refresh'
					unit: #seconds
					base: 3
					tiers: (self flatTiers: #(2 4 6 8 10 12 22)).
				self
					track: 'Drone Speed'
					unit: #multiplier
					base: 1
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.8))})
		comment: 'Deploys a recharge-based set of small devices.';
		requiredSpecialization: #technician;
		addSocket: (self
				gadgetModSocketNamed: 'Range'
				accepting: #upgradedSensorPackage
				attribute: #gadgetRangeBonus
				maximum: 0.10);
		addSocket: (self
				gadgetModSocketNamed: 'Duration'
				accepting: #liquidCooling
				attribute: #gadgetDurationBonus
				maximum: 0.10);
		expertiseBonus: 0.01 on: 'Buff Amount';
		yourself
]

{ #category : 'weapon mods' }
CGTGTechnicianEquipment >> linkedLaserPointer [
	<modDefinition>
	^ CGTGWeaponMods new weaponMod
		type: #longUnderbarrelRailMod;
		label: 'Linked Laser Pointer';
		requiredSpecialization: #technician;
		addGameplayRule: #linkedLaserPulseRule;
		lootFrom: #(lootTechnicianSpecializationRewards);
		yourself
]

{ #category : 'weapon mods' }
CGTGTechnicianEquipment >> linkedLaserPulseRule [
	<gameplayRuleDefinition>
	^ CGTGPulseOnAim new
]

{ #category : 'catalog definitions' }
CGTGTechnicianEquipment >> liquidCooling [
	<modDefinition>
	^ (CGTGSpecializationGadgetMods new
		gadgetModNamed: 'Liquid Cooling'
		comment: 'Increases Artificer Hive duration by 10%.'
		requires: #technician)
		addFixed: #gadgetDurationBonus magnitude: 0.10;
		addGameplayRule: #liquidCoolingEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianEquipment >> liquidCoolingEffect [
	<gameplayRuleSpec>
	^ CGTGSpecializationGadgetMods new
		modifies: 'Duration'
		in: #hiveArtificer
		attribute: #gadgetDurationBonus
		operation: #relative
]

{ #category : 'catalog loot' }
CGTGTechnicianEquipment >> lootTechnicianSpecializationRewards [
	<lootPoolDefinition>
	^ CGTGLootSources new
		sourceNamed: 'Technician Specialization Rewards'
		kind: #specialization
]

{ #category : 'weapons' }
CGTGTechnicianEquipment >> maxim9 [
	<itemDefinition>
	^ (CGTGNamedWeapons new namedWeaponOfType: #pistol)
		label: 'Maxim 9';
		comment: 'An Auxiliary pistol that improves gadget damage after a headshot.';
		addFixed: #weaponDamage magnitude: 125385;
		addFixed: #rateOfFire magnitude: 280;
		addFixed: #magazineCapacity magnitude: 17;
		addFixed: #reloadTime magnitude: 1.39;
		addFixed: #optimalRange magnitude: 16;
		requiredSpecialization: #technician;
		addTalent: #perfectSpike;
		lootFrom: #(lootTechnicianSpecializationRewards);
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianEquipment >> p017Launcher [
	<itemDefinition>
	^ CGTGSignatureWeapons new
		signatureWeaponNamed: 'P-017 Launcher'
		requires: #technician
		profile: (CGSignatureWeaponProfile new
				ammoUnit: #missile;
				detonationDamage: 500000;
				rateOfFire: 240;
				reloadTime: 3;
				magazineCapacity: 6;
				reserveCapacity: 12;
				ammoPerGrant: 6;
				unitsPerSalvo: 6;
				yourself)
		modelAsset: CGTGWeaponModels shotgun
]

{ #category : 'specializations' }
CGTGTechnicianEquipment >> technician [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Technician';
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianEquipment >> upgradedSensorPackage [
	<modDefinition>
	^ (CGTGSpecializationGadgetMods new
		gadgetModNamed: 'Upgraded Sensor Package'
		comment: 'Increases Artificer Hive range by 10%.'
		requires: #technician)
		addFixed: #gadgetRangeBonus magnitude: 0.10;
		addGameplayRule: #upgradedSensorPackageEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianEquipment >> upgradedSensorPackageEffect [
	<gameplayRuleSpec>
	^ CGTGSpecializationGadgetMods new
		modifies: 'Range'
		in: #hiveArtificer
		attribute: #gadgetRangeBonus
		operation: #relative
]
