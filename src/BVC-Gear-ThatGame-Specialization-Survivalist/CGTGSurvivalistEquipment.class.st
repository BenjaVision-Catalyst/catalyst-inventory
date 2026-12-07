Class {
	#name : 'CGTGSurvivalistEquipment',
	#superclass : 'CGTGGadgetVariants',
	#category : 'BVC-Gear-ThatGame-Specialization-Survivalist',
	#package : 'BVC-Gear-ThatGame-Specialization-Survivalist'
}

{ #category : 'catalog definitions' }
CGTGSurvivalistEquipment >> crossbow [
	<itemDefinition>
	^ CGTGSignatureWeapons new
		signatureWeaponNamed: 'Crossbow'
		requires: #survivalist
		profile: (CGSignatureWeaponProfile new
				ammoUnit: #bolt;
				directDamage: 500000;
				detonationDamage: 1000000;
				rateOfFire: 25;
				reloadTime: 2.4;
				magazineCapacity: 1;
				reserveCapacity: 4;
				ammoPerGrant: 2;
				yourself)
		modelAsset: CGTGWeaponModels recurveBow
]

{ #category : 'catalog definitions' }
CGTGSurvivalistEquipment >> incendiaryGrenade [
	<itemDefinition>
	^ (CGTGSpecializationGrenades new
		grenadeNamed: 'Incendiary Grenade'
		comment: 'Burns affected targets in its area.'
		requires: #survivalist)
		configure: [ :grenade | 
			grenade
				statuses: #(burn)
				delivery: #area
				targetKind: #anyTarget
				duration: nil
				damages: nil ];
		yourself
]

{ #category : 'weapon mods' }
CGTGSurvivalistEquipment >> infantry556Mag [
	<modDefinition>
	^ CGTGWeaponMods new weaponMod
		type: #magazine556Mod;
		label: 'Infantry 5.56 Mag';
		requiredSpecialization: #survivalist;
		addFixed: #optimalRangeBonus magnitude: 0.7;
		addGameplayRule: #attachmentRangeRule;
		lootFrom: #(lootSurvivalistSpecializationRewards);
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistEquipment >> larreaTridentataInfusion [
	<modDefinition>
	^ (CGTGSpecializationGadgetMods new
		gadgetModNamed: 'Larrea tridentata Infusion'
		comment: 'Increases Mender Seeker healing by 15%.'
		requires: #survivalist)
		addFixed: #gadgetRepairBonus magnitude: 0.15;
		addGameplayRule: #larreaTridentataInfusionEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistEquipment >> larreaTridentataInfusionEffect [
	<gameplayRuleSpec>
	^ CGTGSpecializationGadgetMods new
		modifies: 'Healing'
		in: #seekerMender
		attribute: #gadgetRepairBonus
		operation: #relative
]

{ #category : 'catalog loot' }
CGTGSurvivalistEquipment >> lootSurvivalistSpecializationRewards [
	<lootPoolDefinition>
	^ CGTGLootSources new
		sourceNamed: 'Survivalist Specialization Rewards'
		kind: #specialization
]

{ #category : 'catalog definitions' }
CGTGSurvivalistEquipment >> magneticDisc [
	<modDefinition>
	^ (CGTGSpecializationGadgetMods new
		gadgetModNamed: 'Magnetic Disc'
		comment: 'Increases Mender Seeker health by 15%.'
		requires: #survivalist)
		addFixed: #gadgetHealthBonus magnitude: 0.15;
		addGameplayRule: #magneticDiscEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistEquipment >> magneticDiscEffect [
	<gameplayRuleSpec>
	^ CGTGSpecializationGadgetMods new
		modifies: 'Health'
		in: #seekerMender
		attribute: #gadgetHealthBonus
		operation: #relative
]

{ #category : 'gadget variants' }
CGTGSurvivalistEquipment >> seekerMender [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Mender Seeker'
		variant: 'Mender'
		type: #seeker
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 25
					tiers: self unchangedTiers.
				self
					track: 'Duration'
					unit: #seconds
					base: 180
					tiers: self unchangedTiers.
				self
					track: 'Healing'
					unit: #hitPointsPerSecond
					base: 17918
					tiers: (self relativeTiers: #(0.2 0.4 0.6 0.8 1 1.2 1.6)).
				self
					track: 'Radius'
					unit: #metres
					base: 3
					tiers: (self relativeTiers: #(0.05 0.1 0.15 0.2 0.25 0.3 1.5)).
				self
					track: 'Cloud Duration'
					unit: #seconds
					base: 8
					tiers: self unchangedTiers.
				self
					track: 'Health'
					unit: nil
					base: 199087
					tiers: self unchangedTiers.
				self
					track: 'PvP Healing'
					unit: nil
					base: 8958
					tiers: self unchangedTiers})
		comment: 'Deploys a mobile device that searches for eligible targets.';
		requiredSpecialization: #survivalist;
		addSocket: (self
				gadgetModSocketNamed: 'Health'
				accepting: #magneticDisc
				attribute: #gadgetHealthBonus
				maximum: 0.15);
		addSocket: (self
				gadgetModSocketNamed: 'Healing'
				accepting: #larreaTridentataInfusion
				attribute: #gadgetRepairBonus
				maximum: 0.15);
		expertiseBonus: 0.01 on: 'Healing';
		yourself
]

{ #category : 'specializations' }
CGTGSurvivalistEquipment >> survivalist [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Survivalist';
		yourself
]

{ #category : 'weapons' }
CGTGSurvivalistEquipment >> survivalistD50 [
	<itemDefinition>
	^ (CGTGNamedWeapons new namedWeaponOfType: #pistol)
		label: 'Survivalist D50';
		comment: 'An Auxiliary pistol tuned for engagements with bleeding targets.';
		addFixed: #weaponDamage magnitude: 189171.5;
		addFixed: #rateOfFire magnitude: 200;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 2.24;
		addFixed: #optimalRange magnitude: 18;
		requiredSpecialization: #survivalist;
		addTalent: #survivalistPerfectSadist;
		lootFrom: #(lootSurvivalistSpecializationRewards);
		yourself
]

{ #category : 'talents' }
CGTGSurvivalistEquipment >> survivalistPerfectSadist [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Sadist (Survivalist D50)';
		comment: 'Increases Weapon Damage by 25% against bleeding enemies. After defeating 3 enemies with this weapon, the next hit applies Bleed.';
		scope: 'Equipped weapon';
		addGameplayRule: #survivalistPerfectSadistRule;
		relatedTo: #sadist;
		yourself
]

{ #category : 'gameplay rules' }
CGTGSurvivalistEquipment >> survivalistPerfectSadistRule [
	<gameplayRuleSpec>
	^ CGTGStatusWeaponTalents new sadistRuleWithBonus: 0.25 afterKills: 3
]
