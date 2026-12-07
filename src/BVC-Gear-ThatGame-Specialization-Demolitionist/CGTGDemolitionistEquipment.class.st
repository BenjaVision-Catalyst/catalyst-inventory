Class {
	#name : 'CGTGDemolitionistEquipment',
	#superclass : 'CGTGGadgetVariants',
	#category : 'BVC-Gear-ThatGame-Specialization-Demolitionist',
	#package : 'BVC-Gear-ThatGame-Specialization-Demolitionist'
}

{ #category : 'catalog definitions' }
CGTGDemolitionistEquipment >> cycloneMagazine [
	<modDefinition>
	^ (CGTGSpecializationGadgetMods new
		gadgetModNamed: 'Cyclone Magazine'
		comment: 'Adds one mortar round to the Artillery Turret.'
		requires: #demolitionist)
		addFixed: #gadgetAmmoBonus magnitude: 1;
		addGameplayRule: #cycloneMagazineEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistEquipment >> cycloneMagazineEffect [
	<gameplayRuleSpec>
	^ CGTGSpecializationGadgetMods new
		modifies: 'Ammo'
		in: #turretArtillery
		attribute: #gadgetAmmoBonus
		operation: #flat
]

{ #category : 'specializations' }
CGTGDemolitionistEquipment >> demolitionist [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Demolitionist';
		yourself
]

{ #category : 'talents' }
CGTGDemolitionistEquipment >> dicerosPerfectOptimist [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Optimist (Diceros Special)';
		comment: 'Increases Weapon Damage by 4% for each complete 10% of the magazine missing.';
		scope: 'Equipped weapon';
		addGameplayRule: #dicerosPerfectOptimistRule;
		relatedTo: #optimist;
		yourself
]

{ #category : 'gameplay rules' }
CGTGDemolitionistEquipment >> dicerosPerfectOptimistRule [
	<gameplayRuleSpec>
	^ CGTGBallisticTalents new optimistRuleWithBonus: 0.04
]

{ #category : 'weapons' }
CGTGDemolitionistEquipment >> dicerosSpecial [
	<itemDefinition>
	^ (CGTGNamedWeapons new namedWeaponOfType: #pistol)
		label: 'Diceros Special';
		comment: 'An Auxiliary revolver that gains damage as its magazine empties.';
		addFixed: #weaponDamage magnitude: 198305.5;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 6;
		addFixed: #reloadTime magnitude: 1.93;
		addFixed: #optimalRange magnitude: 18;
		requiredSpecialization: #demolitionist;
		addTalent: #dicerosPerfectOptimist;
		lootFrom: #(lootDemolitionistSpecializationRewards);
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistEquipment >> fragmentationGrenade [
	<itemDefinition>
	^ (CGTGSpecializationGrenades new
		grenadeNamed: 'Fragmentation Grenade'
		comment: 'Damages and bleeds affected targets in its area.'
		requires: #demolitionist)
		configure: [ :grenade | 
			grenade
				statuses: #(bleed)
				delivery: #area
				targetKind: #anyTarget
				duration: nil
				damages: true ];
		yourself
]

{ #category : 'catalog loot' }
CGTGDemolitionistEquipment >> lootDemolitionistSpecializationRewards [
	<lootPoolDefinition>
	^ CGTGLootSources new
		sourceNamed: 'Demolitionist Specialization Rewards'
		kind: #specialization
]

{ #category : 'catalog definitions' }
CGTGDemolitionistEquipment >> m32a1GrenadeLauncher [
	<itemDefinition>
	^ CGTGSignatureWeapons new
		signatureWeaponNamed: 'M32A1 Multi-shot Grenade Launcher'
		requires: #demolitionist
		profile: (CGSignatureWeaponProfile new
				ammoUnit: #grenade;
				detonationDamage: 1000000;
				rateOfFire: 90;
				reloadTime: 3.2;
				magazineCapacity: 6;
				reserveCapacity: 6;
				ammoPerGrant: 3;
				yourself)
		modelAsset: CGTGWeaponModels shotgun
]

{ #category : 'catalog definitions' }
CGTGDemolitionistEquipment >> shdCpuV2 [
	<modDefinition>
	^ (CGTGSpecializationGadgetMods new
		gadgetModNamed: 'SHD CPU V.2'
		comment: 'Increases Artillery Turret damage by 10%.'
		requires: #demolitionist)
		addFixed: #gadgetDamageBonus magnitude: 0.10;
		addGameplayRule: #shdCpuV2Effect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistEquipment >> shdCpuV2Effect [
	<gameplayRuleSpec>
	^ CGTGSpecializationGadgetMods new
		modifies: 'Damage'
		in: #turretArtillery
		attribute: #gadgetDamageBonus
		operation: #relative
]

{ #category : 'weapon mods' }
CGTGDemolitionistEquipment >> smallLaserPointer [
	<modDefinition>
	^ CGTGWeaponMods new weaponMod
		type: #longOrShortUnderbarrelMod;
		label: 'Small Laser Pointer';
		requiredSpecialization: #demolitionist;
		addFixed: #criticalHitChance magnitude: 0.07;
		addGameplayRule: #attachmentCriticalHitChanceRule;
		lootFrom: #(lootDemolitionistSpecializationRewards);
		yourself
]

{ #category : 'gadget variants' }
CGTGDemolitionistEquipment >> turretArtillery [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Artillery Turret'
		variant: 'Artillery'
		type: #turret
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 20
					tiers: self unchangedTiers.
				self
					track: 'Duration'
					unit: nil
					base: 300
					tiers: self unchangedTiers.
				self
					track: 'Health'
					unit: nil
					base: 1061796
					tiers: (self relativeTiers: #(0.7 1.4 2.1 2.8 3.5 4.2 5.6)).
				self
					track: 'Damage'
					unit: nil
					base: 729985
					tiers: (self relativeTiers: #(0.15 0.3 0.45 0.6 0.75 0.9 1.375)).
				self
					track: 'Ammo'
					unit: nil
					base: 3
					tiers: (self flatTiers: #(1 2 3 4 5 6 10)).
				self
					track: 'Blast Radius'
					unit: #metres
					base: 4.5
					tiers: (self relativeTiers: #(0.08 0.16 0.24 0.32 0.4 0.5 0.75)).
				self
					track: 'Bleed Damage'
					unit: nil
					base: 29863
					tiers: self unchangedTiers.
				self
					track: 'Bleed Duration'
					unit: nil
					base: 7
					tiers: self unchangedTiers.
				self
					track: 'PvP Damage'
					unit: nil
					base: 182496
					tiers: self unchangedTiers.
				self
					track: 'PvP Bleed Damage'
					unit: nil
					base: 7465
					tiers: self unchangedTiers})
		comment: 'Deploys a turret with a variant-specific firing behavior.';
		requiredSpecialization: #demolitionist;
		addSocket: (self
				gadgetModSocketNamed: 'Ammunition'
				accepting: #cycloneMagazine
				attribute: #gadgetAmmoBonus
				maximum: 1);
		addSocket: (self
				gadgetModSocketNamed: 'Damage'
				accepting: #shdCpuV2
				attribute: #gadgetDamageBonus
				maximum: 0.10);
		expertiseBonus: 0.01 on: 'Damage';
		damageAttributes: #(explosiveDamage damageToArmour);
		yourself
]
