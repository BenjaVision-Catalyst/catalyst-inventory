Class {
	#name : 'CGTGFirewallEquipment',
	#superclass : 'CGTGGadgetVariants',
	#category : 'BVC-Gear-ThatGame-Specialization-Firewall',
	#package : 'BVC-Gear-ThatGame-Specialization-Firewall'
}

{ #category : 'catalog definitions' }
CGTGFirewallEquipment >> clusterGrenade [
	<itemDefinition>
	^ (CGTGSpecializationGrenades new
		grenadeNamed: 'Cluster Grenade'
		comment: 'Produces a cluster of secondary detonations.'
		requires: #firewall)
		configure: [ :grenade | 
			grenade
				statuses: #()
				delivery: #secondaryDetonations
				targetKind: #anyTarget
				duration: nil
				damages: nil ];
		yourself
]

{ #category : 'weapons' }
CGTGFirewallEquipment >> firestarter [
	<itemDefinition>
	^ (CGTGNamedWeapons new namedWeaponOfType: #auxiliaryShotgun)
		label: 'Firestarter';
		comment: 'An Auxiliary shotgun that helps the Firewall specialization ignite targets.';
		addFixed: #weaponDamage magnitude: 635712;
		addFixed: #rateOfFire magnitude: 200;
		addFixed: #magazineCapacity magnitude: 2;
		addFixed: #reloadTime magnitude: 2.51;
		addFixed: #optimalRange magnitude: 7;
		requiredSpecialization: #firewall;
		addTalent: #primerRounds;
		lootFrom: #(lootFirewallSpecializationRewards);
		yourself
]

{ #category : 'specializations' }
CGTGFirewallEquipment >> firewall [
	<specializationDefinition>
	^ CGSpecialization new
		label: 'Firewall';
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallEquipment >> k8JetStreamFlamethrower [
	<itemDefinition>
	^ CGTGSignatureWeapons new
		signatureWeaponNamed: 'K8-JetStream Flamethrower'
		requires: #firewall
		profile: (CGSignatureWeaponProfile new
				ammoUnit: #fuel;
				directDamage: 60000;
				rateOfFire: 600;
				reloadTime: 3;
				magazineCapacity: 100;
				reserveCapacity: 100;
				ammoPerGrant: 50;
				yourself)
		modelAsset: CGTGWeaponModels shotgun
]

{ #category : 'catalog loot' }
CGTGFirewallEquipment >> lootFirewallSpecializationRewards [
	<lootPoolDefinition>
	^ CGTGLootSources new
		sourceNamed: 'Firewall Specialization Rewards'
		kind: #specialization
]

{ #category : 'catalog definitions' }
CGTGFirewallEquipment >> macromolecularCoverings [
	<modDefinition>
	^ (CGTGSpecializationGadgetMods new
		gadgetModNamed: 'Macromolecular Coverings'
		comment: 'Increases Striker Shield regeneration while active by 8%.'
		requires: #firewall)
		addFixed: #gadgetActiveRegenerationBonus magnitude: 0.08;
		addGameplayRule: #macromolecularCoveringsEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallEquipment >> macromolecularCoveringsEffect [
	<gameplayRuleSpec>
	^ CGTGSpecializationGadgetMods new
		modifies: 'Active / Regeneration'
		in: #shieldStriker
		attribute: #gadgetActiveRegenerationBonus
		operation: #relative
]

{ #category : 'talents' }
CGTGFirewallEquipment >> primerRounds [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Primer Rounds';
		comment: 'Targets damaged by this weapon lose 50% of their Burn Resistance for 5 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #primerRoundsRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGFirewallEquipment >> primerRoundsRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(burnResistance)
		build: [ :resistance | 
			CGTGPrimerRoundsRule
				contributions: {CGStatContribution
							amplifier: 0.50
							to: resistance
							scope: CGStatScope unrestricted} ]
]

{ #category : 'gadget variants' }
CGTGFirewallEquipment >> shieldStriker [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Striker Shield'
		variant: 'Striker'
		type: #shield
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Damage bonus / (per enemy)'
					unit: nil
					base: 0.05
					tiers: (self
							relativeTiers: (#(1 1.2 1.4 1.6 1.8 2 2.5) collect: [ :multiplier | multiplier - 1 ])).
				self
					track: 'Buff Angle'
					unit: nil
					base: 45
					tiers: self unchangedTiers.
				self
					track: 'Buff Range'
					unit: #metres
					base: 10
					tiers: self unchangedTiers.
				self
					track: 'Cooldown'
					unit: #seconds
					base: 20
					tiers: self unchangedTiers.
				self
					track: 'Health'
					unit: nil
					base: 1327245
					tiers: (self relativeTiers: #(0.4 0.66 1 1.5 2 2.5 4)).
				self
					track: 'Holstered / Regeneration'
					unit: nil
					base: 66362
					tiers: (self relativeTiers: #(0.05 0.1 0.15 0.2 0.25 0.4 1)).
				self
					track: 'Active / Regeneration'
					unit: nil
					base: 39817
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.6)).
				self
					track: 'PvP Damage / Taken Modifier'
					unit: #multiplier
					base: 8
					tiers: self unchangedTiers})
		comment: 'Deploys a carried shield to protect the wearer.';
		requiredSpecialization: #firewall;
		addSocket: (self
				gadgetModSocketNamed: 'Health'
				accepting: #shockHardenedFrame
				attribute: #gadgetHealthBonus
				maximum: 0.08);
		addSocket: (self
				gadgetModSocketNamed: 'Active Regeneration'
				accepting: #macromolecularCoverings
				attribute: #gadgetActiveRegenerationBonus
				maximum: 0.08);
		expertiseBonus: 0.01 on: 'Active / Regeneration';
		overchargeRule: CGTGShieldWallRule new;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallEquipment >> shockHardenedFrame [
	<modDefinition>
	^ (CGTGSpecializationGadgetMods new
		gadgetModNamed: 'Shock Hardened Frame'
		comment: 'Increases Striker Shield health by 8%.'
		requires: #firewall)
		addFixed: #gadgetHealthBonus magnitude: 0.08;
		addGameplayRule: #shockHardenedFrameEffect;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallEquipment >> shockHardenedFrameEffect [
	<gameplayRuleSpec>
	^ CGTGSpecializationGadgetMods new
		modifies: 'Health'
		in: #shieldStriker
		attribute: #gadgetHealthBonus
		operation: #relative
]

{ #category : 'weapon mods' }
CGTGFirewallEquipment >> tacticalShortGrip [
	<modDefinition>
	^ CGTGWeaponMods new weaponMod
		type: #longUnderbarrelRailMod;
		label: 'Tactical Short Grip';
		requiredSpecialization: #firewall;
		addFixed: #criticalHitDamage magnitude: 0.15;
		addGameplayRule: #attachmentCriticalHitDamageRule;
		lootFrom: #(lootFirewallSpecializationRewards);
		yourself
]
