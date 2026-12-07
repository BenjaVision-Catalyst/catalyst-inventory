Class {
	#name : 'CGTGGunnerEquipment',
	#superclass : 'CGTGGadgetVariants',
	#category : 'BVC-Gear-ThatGame-Specialization-Gunner',
	#package : 'BVC-Gear-ThatGame-Specialization-Gunner'
}

{ #category : 'catalog definitions' }
CGTGGunnerEquipment >> directionalTransmitter [
	<modDefinition>
	^ (CGTGSpecializationGadgetMods new
		gadgetModNamed: 'Directional Transmitter'
		comment: 'Increases Banshee Pulse effect radius by 15%.'
		requires: #gunner)
		addFixed: #gadgetRangeBonus magnitude: 0.15;
		addGameplayRule: #directionalTransmitterEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerEquipment >> directionalTransmitterEffect [
	<gameplayRuleSpec>
	^ CGTGSpecializationGadgetMods new
		modifies: 'Radius'
		in: #pulseBanshee
		attribute: #gadgetRangeBonus
		operation: #relative
]

{ #category : 'specializations' }
CGTGGunnerEquipment >> gunner [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Gunner';
		yourself
]

{ #category : 'weapon mods' }
CGTGGunnerEquipment >> largePouchGunnerMag [
	<modDefinition>
	^ CGTGWeaponMods new weaponMod
		type: #ammunitionBeltMod;
		label: 'Large Pouch (Gunner mag)';
		requiredSpecialization: #gunner;
		addFixed: #magazineCapacity magnitude: 50;
		addGameplayRule: #attachmentMagazineCapacityRule;
		lootFrom: #(lootGunnerSpecializationRewards);
		yourself
]

{ #category : 'catalog loot' }
CGTGGunnerEquipment >> lootGunnerSpecializationRewards [
	<lootPoolDefinition>
	^ CGTGLootSources new
		sourceNamed: 'Gunner Specialization Rewards'
		kind: #specialization
]

{ #category : 'catalog definitions' }
CGTGGunnerEquipment >> microwaveAmplifier [
	<modDefinition>
	^ (CGTGSpecializationGadgetMods new
		gadgetModNamed: 'Microwave Amplifier'
		comment: 'Increases Banshee Pulse disorient duration by 15%.'
		requires: #gunner)
		addFixed: #gadgetDurationBonus magnitude: 0.15;
		addGameplayRule: #microwaveAmplifierEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerEquipment >> microwaveAmplifierEffect [
	<gameplayRuleSpec>
	^ CGTGSpecializationGadgetMods new
		modifies: 'Disorient Duration'
		in: #pulseBanshee
		attribute: #gadgetDurationBonus
		operation: #relative
]

{ #category : 'catalog definitions' }
CGTGGunnerEquipment >> minigun [
	<itemDefinition>
	^ CGTGSignatureWeapons new
		signatureWeaponNamed: 'Minigun'
		requires: #gunner
		profile: (CGSignatureWeaponProfile new
				ammoUnit: #round;
				directDamage: 75000;
				rateOfFire: 1200;
				reloadTime: 3.5;
				magazineCapacity: 80;
				reserveCapacity: 80;
				ammoPerGrant: 40;
				yourself)
		modelAsset: CGTGWeaponModels rifle
]

{ #category : 'talents' }
CGTGGunnerEquipment >> p320PerfectPreservation [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Preservation (P320 XCompact)';
		comment: 'Defeating an enemy repairs 12% of your maximum Armor over 5 seconds. A headshot defeat adds another 12% Armor repair.';
		scope: 'Equipped weapon';
		addGameplayRule: #p320PerfectPreservationRule;
		relatedTo: #preservation;
		yourself
]

{ #category : 'gameplay rules' }
CGTGGunnerEquipment >> p320PerfectPreservationRule [
	<gameplayRuleDefinition>
	^ CGTGWeaponDefeatTalents new preservationRuleWithRepair: 0.12
]

{ #category : 'weapons' }
CGTGGunnerEquipment >> p320XCompact [
	<itemDefinition>
	^ (CGTGNamedWeapons new namedWeaponOfType: #pistol)
		label: 'P320 XCompact';
		comment: 'An Auxiliary pistol that repairs armour after a defeat.';
		addFixed: #weaponDamage magnitude: 87522;
		addFixed: #rateOfFire magnitude: 380;
		addFixed: #magazineCapacity magnitude: 17;
		addFixed: #reloadTime magnitude: 1.77;
		addFixed: #optimalRange magnitude: 12;
		requiredSpecialization: #gunner;
		addTalent: #p320PerfectPreservation;
		lootFrom: #(lootGunnerSpecializationRewards);
		yourself
]

{ #category : 'gadget variants' }
CGTGGunnerEquipment >> pulseBanshee [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Banshee Pulse'
		variant: 'Banshee'
		type: #pulse
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 30
					tiers: self unchangedTiers.
				self
					track: 'Charge Speed'
					unit: #multiplier
					base: 1
					tiers: (self relativeTiers: #(0 0 0 0 0 0 1)).
				self
					track: 'Duration'
					unit: #seconds
					base: 10
					tiers: self unchangedTiers.
				self
					track: 'Disorient Duration'
					unit: #seconds
					base: 4
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'Radius'
					unit: #metres
					base: 30
					tiers: self unchangedTiers.
				self
					track: 'Cone Angle'
					unit: nil
					base: 20
					tiers: (self relativeTiers: #(0.1 0.2 0.2 0.4 0.5 0.6 1.5))})
		comment: 'Scans or disrupts targets using the selected Pulse variant.';
		requiredSpecialization: #gunner;
		addSocket: (self
				gadgetModSocketNamed: 'Disorient Duration'
				accepting: #microwaveAmplifier
				attribute: #gadgetDurationBonus
				maximum: 0.15);
		addSocket: (self
				gadgetModSocketNamed: 'Radius'
				accepting: #directionalTransmitter
				attribute: #gadgetRangeBonus
				maximum: 0.15);
		expertiseBonus: 0.01 on: 'Disorient Duration';
		overchargeRule: CGTGWeaknessExploitRule new;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerEquipment >> riotFoamGrenade [
	<itemDefinition>
	^ (CGTGSpecializationGrenades new
		grenadeNamed: 'Riot Foam Grenade'
		comment: 'Ensnares affected enemies for three seconds.'
		requires: #gunner)
		configure: [ :grenade | 
			grenade
				statuses: #(ensnare)
				delivery: #area
				targetKind: #enemy
				duration: 3
				damages: nil ];
		yourself
]
