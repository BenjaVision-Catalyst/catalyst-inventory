Class {
	#name : 'CGTGSharpshooterEquipment',
	#superclass : 'CGTGGadgetVariants',
	#category : 'BVC-Gear-ThatGame-Specialization-Sharpshooter',
	#package : 'BVC-Gear-ThatGame-Specialization-Sharpshooter'
}

{ #category : 'catalog definitions' }
CGTGSharpshooterEquipment >> carbonFiberFrame [
	<modDefinition>
	^ (CGTGSpecializationGadgetMods new
		gadgetModNamed: 'Carbon Fiber Frame'
		comment: 'Increases Tactician Drone scan range by 20%.'
		requires: #sharpshooter)
		addFixed: #gadgetRangeBonus magnitude: 0.20;
		addGameplayRule: #carbonFiberFrameEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterEquipment >> carbonFiberFrameEffect [
	<gameplayRuleSpec>
	^ CGTGSpecializationGadgetMods new
		modifies: 'Scan Range'
		in: #droneTactician
		attribute: #gadgetRangeBonus
		operation: #relative
]

{ #category : 'weapon mods' }
CGTGSharpshooterEquipment >> digitalScope [
	<modDefinition>
	^ CGTGWeaponMods new weaponMod
		type: #longOpticsRailMod;
		label: 'Digital Scope';
		requiredSpecialization: #sharpshooter;
		addFixed: #headshotDamage magnitude: 0.45;
		addGameplayRule: #attachmentHeadshotDamageRule;
		addFixed: #criticalHitDamage magnitude: -0.05;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		lootFrom: #(lootSharpshooterSpecializationRewards);
		yourself
]

{ #category : 'gadget variants' }
CGTGSharpshooterEquipment >> droneTactician [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Tactician Drone'
		variant: 'Tactician'
		type: #drone
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 20
					tiers: self unchangedTiers.
				self
					track: 'Health'
					unit: nil
					base: 1061796
					tiers: (self relativeTiers: #(0.7 1.4 2.1 2.8 3.5 4.2 5.6)).
				self
					track: 'Duration'
					unit: #seconds
					base: 300
					tiers: self unchangedTiers.
				self
					track: 'Scan Range'
					unit: #metres
					base: 50
					tiers: (self flatTiers: #(5 10 15 20 25 30 40))})
		comment: 'Deploys an airborne gadget with a variant-specific role.';
		requiredSpecialization: #sharpshooter;
		addSocket: (self
				gadgetModSocketNamed: 'Duration'
				accepting: #grapheneBattery
				attribute: #gadgetDurationBonus
				maximum: 0.15);
		addSocket: (self
				gadgetModSocketNamed: 'Scan Range'
				accepting: #carbonFiberFrame
				attribute: #gadgetRangeBonus
				maximum: 0.20);
		expertiseBonus: 0.01 on: 'Scan Range';
		overchargeRule: CGTGWeaknessExploitRule new;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterEquipment >> flashbangGrenade [
	<itemDefinition>
	^ (CGTGSpecializationGrenades new
		grenadeNamed: 'Flashbang Grenade'
		comment: 'Blinds affected targets over a large area.'
		requires: #sharpshooter)
		configure: [ :grenade | 
			grenade
				statuses: #(blind)
				delivery: #largeArea
				targetKind: #anyTarget
				duration: nil
				damages: nil ];
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterEquipment >> grapheneBattery [
	<modDefinition>
	^ (CGTGSpecializationGadgetMods new
		gadgetModNamed: 'Graphene Battery'
		comment: 'Increases Tactician Drone duration by 15%.'
		requires: #sharpshooter)
		addFixed: #gadgetDurationBonus magnitude: 0.15;
		addGameplayRule: #grapheneBatteryEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterEquipment >> grapheneBatteryEffect [
	<gameplayRuleSpec>
	^ CGTGSpecializationGadgetMods new
		modifies: 'Duration'
		in: #droneTactician
		attribute: #gadgetDurationBonus
		operation: #relative
]

{ #category : 'catalog loot' }
CGTGSharpshooterEquipment >> lootSharpshooterSpecializationRewards [
	<lootPoolDefinition>
	^ CGTGLootSources new
		sourceNamed: 'Sharpshooter Specialization Rewards'
		kind: #specialization
]

{ #category : 'specializations' }
CGTGSharpshooterEquipment >> sharpshooter [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Sharpshooter';
		yourself
]

{ #category : 'weapons' }
CGTGSharpshooterEquipment >> sharpshooters93r [
	<itemDefinition>
	^ (CGTGNamedWeapons new namedWeaponOfType: #pistol)
		label: 'Sharpshooter''s 93R';
		comment: 'An Auxiliary pistol that boosts handling when drawn.';
		addFixed: #weaponDamage magnitude: 52977.5;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 1.56;
		addFixed: #optimalRange magnitude: 12;
		requiredSpecialization: #sharpshooter;
		addTalent: #perfectUnwavering;
		lootFrom: #(lootSharpshooterSpecializationRewards);
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterEquipment >> tac50Rifle [
	<itemDefinition>
	^ CGTGSignatureWeapons new
		signatureWeaponNamed: 'TAC-50 C Rifle'
		requires: #sharpshooter
		profile: (CGSignatureWeaponProfile new
				ammoUnit: #round;
				directDamage: 1500000;
				rateOfFire: 30;
				reloadTime: 3;
				magazineCapacity: 4;
				reserveCapacity: 4;
				ammoPerGrant: 2;
				yourself)
		modelAsset: CGTGWeaponModels rifle
]
