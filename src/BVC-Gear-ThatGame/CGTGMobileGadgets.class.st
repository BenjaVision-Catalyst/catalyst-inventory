"
Declares Drone, Firefly and Seeker gadget variants.
"
Class {
	#name : 'CGTGMobileGadgets',
	#superclass : 'CGTGGadgetVariants',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'gadget variants' }
CGTGMobileGadgets >> droneBombardier [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Bombardier Drone'
		variant: 'Bombardier'
		type: #drone
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 25
					tiers: self unchangedTiers.
				self
					track: 'Health'
					unit: nil
					base: 1061796
					tiers: (self relativeTiers: #(0.7 1.4 2.1 2.8 3.5 4.2 4.2)).
				self
					track: 'Explosion Damage'
					unit: nil
					base: 564079
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.6)).
				self
					track: 'Number of Bombs'
					unit: nil
					base: 3
					tiers: (self flatTiers: #(1 2 3 4 5 6 6)).
				self
					track: 'Blast Radius'
					unit: #metres
					base: 4.5
					tiers: {#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							'+5 Blast Radius'}.
				self
					track: 'PvP Damage'
					unit: nil
					base: 152301
					tiers: self unchangedTiers})
		comment: 'Deploys an airborne gadget with a variant-specific role.';
		expertiseBonus: 0.01 on: 'Explosion Damage';
		damageAttributes: #(explosiveDamage damageToArmour);
		yourself
]

{ #category : 'gadget variants' }
CGTGMobileGadgets >> droneDefender [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Defender Drone'
		variant: 'Defender'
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
					unit: nil
					base: 20
					tiers: self unchangedTiers.
				self
					track: 'Damage Reduction'
					unit: nil
					base: 0.2
					tiers: {'+5% Damage Reduction'.
							'+10% Damage Reduction'.
							'+15% Damage Reduction'.
							'+20% Damage Reduction'.
							'+25% Damage Reduction'.
							'+30% Damage / Reduction'.
							'+60% Damage / Reduction'}.
				self
					track: 'PvP Damge Reduction'
					unit: nil
					base: 0.1
					tiers: self unchangedTiers})
		comment: 'Deploys an airborne gadget with a variant-specific role.';
		expertiseBonus: 0.01 on: 'Damage Reduction';
		yourself
]

{ #category : 'gadget variants' }
CGTGMobileGadgets >> droneFixer [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Fixer Drone'
		variant: 'Fixer'
		type: #drone
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 25
					tiers: self unchangedTiers.
				self
					track: 'Health'
					unit: nil
					base: 1061796
					tiers: (self relativeTiers: #(0.7 1.4 2.1 2.8 3.5 4.2 5)).
				self
					track: 'Duration'
					unit: #seconds
					base: 180
					tiers: self unchangedTiers.
				self
					track: 'Healing'
					unit: nil
					base: 17918
					tiers: (self relativeTiers: #(0.2 0.4 0.6 0.8 1 1.2 1.75)).
				self
					track: 'PvP Healing'
					unit: nil
					base: 8958
					tiers: self unchangedTiers})
		comment: 'Deploys an airborne gadget with a variant-specific role.';
		expertiseBonus: 0.01 on: 'Duration';
		yourself
]

{ #category : 'gadget variants' }
CGTGMobileGadgets >> droneStriker [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Striker Drone'
		variant: 'Striker'
		type: #drone
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 25
					tiers: self unchangedTiers.
				self
					track: 'Health'
					unit: nil
					base: 530898
					tiers: (self relativeTiers: #(0.7 1.4 2.1 2.8 3.5 4.2 4.2)).
				self
					track: 'Duration'
					unit: #seconds
					base: 180
					tiers: self unchangedTiers.
				self
					track: 'Damage'
					unit: nil
					base: 16591
					tiers: (self relativeTiers: #(0.2 0.4 0.6 0.8 1 1.2 1.75)).
				self
					track: 'PvP Damage'
					unit: nil
					base: 3318
					tiers: self unchangedTiers})
		comment: 'Deploys an airborne gadget with a variant-specific role.';
		expertiseBonus: 0.01 on: 'Damage';
		damageAttributes: #();
		yourself
]

{ #category : 'gadget variants' }
CGTGMobileGadgets >> droneTactician [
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

{ #category : 'gadget variants' }
CGTGMobileGadgets >> fireflyBlinder [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Blinder Firefly'
		variant: 'Blinder'
		type: #firefly
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 50
					tiers: self unchangedTiers.
				self
					track: 'Max Targets'
					unit: nil
					base: 3
					tiers: (self flatTiers: #(1 2 3 4 5 6 10)).
				self
					track: 'Health'
					unit: nil
					base: 663623
					tiers: self unchangedTiers.
				self
					track: 'Speed'
					unit: nil
					base: 1
					tiers: (self relativeTiers: #(0.35 0.7 1.05 1.4 1.75 2.1 2.5)).
				self
					track: 'Blind Duration'
					unit: #seconds
					base: 5
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'PvP Blind Duration'
					unit: #seconds
					base: 2
					tiers: self unchangedTiers})
		comment: 'Sends a compact device toward marked targets.';
		expertiseBonus: 0.01 on: 'Blind Duration';
		yourself
]

{ #category : 'gadget variants' }
CGTGMobileGadgets >> fireflyBurster [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Burster Firefly'
		variant: 'Burster'
		type: #firefly
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 30
					tiers: self unchangedTiers.
				self
					track: 'Max Targets'
					unit: nil
					base: 3
					tiers: (self flatTiers: #(1 2 3 4 5 6 10)).
				self
					track: 'Health'
					unit: nil
					base: 663623
					tiers: self unchangedTiers.
				self
					track: 'Speed'
					unit: nil
					base: 1
					tiers: (self relativeTiers: #(0.35 0.7 1.05 1.4 1.75 2.1 2.5)).
				self
					track: 'Damage'
					unit: nil
					base: 663623
					tiers: (self relativeTiers: #(0.15 0.3 0.45 0.6 0.75 0.9 1.375))})
		comment: 'Sends a compact device toward marked targets.';
		expertiseBonus: 0.01 on: 'Damage';
		damageAttributes: #(explosiveDamage damageToArmour);
		yourself
]

{ #category : 'gadget variants' }
CGTGMobileGadgets >> fireflyDemolisher [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Demolisher Firefly'
		variant: 'Demolisher'
		type: #firefly
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 50
					tiers: self unspecifiedTiers.
				self
					track: 'Max Targets'
					unit: nil
					base: 3
					tiers: (self flatTiers: #(1 2 3 4 5 6 10)).
				self
					track: 'Health'
					unit: nil
					base: 663623
					tiers: self unchangedTiers.
				self
					track: 'Speed'
					unit: nil
					base: 1
					tiers: (self relativeTiers: #(0.35 0.7 1.05 1.4 1.75 2.1 2.5)).
				self
					track: 'Damage'
					unit: nil
					base: 1659056
					tiers: (self relativeTiers: #(0.35 0.7 1.05 1.4 1.75 2.1 3)).
				self
					track: 'PvP Damage'
					unit: nil
					base: 3318112
					tiers: self unchangedTiers})
		comment: 'Sends a compact device toward marked targets.';
		expertiseBonus: 0.01 on: 'Damage';
		damageAttributes: #(damageToArmour damageToTargetsOutOfCover);
		yourself
]

{ #category : 'gadget variants' }
CGTGMobileGadgets >> seekerAirburst [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Airburst Seeker'
		variant: 'Airburst'
		type: #seeker
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 30
					tiers: self unchangedTiers.
				self
					track: 'Health'
					unit: nil
					base: 199087
					tiers: self unchangedTiers.
				self
					track: 'Damage'
					unit: nil
					base: 331811
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.6)).
				self
					track: 'Burn Damage'
					unit: nil
					base: 79635
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.6)).
				self
					track: 'Burn Duration'
					unit: #seconds
					base: 4
					tiers: (self relativeTiers: #(0.5 1 1.5 2 2.5 3 4)).
				self
					track: 'PvP Damage'
					unit: nil
					base: 132724
					tiers: self unchangedTiers.
				self
					track: 'PvP Burn Damage'
					unit: nil
					base: 11945
					tiers: self unchangedTiers.
				self
					track: 'Radius'
					unit: #metres
					base: 6
					tiers: self unchangedTiers})
		comment: 'Deploys a mobile device that searches for eligible targets.';
		expertiseBonus: 0.01 on: 'Damage';
		damageAttributes: #(damageToArmour);
		yourself
]

{ #category : 'gadget variants' }
CGTGMobileGadgets >> seekerCluster [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Cluster Seeker'
		variant: 'Cluster'
		type: #seeker
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 50
					tiers: self unchangedTiers.
				self
					track: 'Health'
					unit: nil
					base: 199087
					tiers: self unchangedTiers.
				self
					track: 'Damage'
					unit: nil
					base: 729985
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.8)).
				self
					track: 'Number of Mines'
					unit: nil
					base: 3
					tiers: (self flatTiers: #(1 2 3 4 5 6 8)).
				self
					track: 'Blast Radius'
					unit: #metres
					base: 2
					tiers: self unchangedTiers.
				self
					track: 'PvP Damage'
					unit: nil
					base: 131397
					tiers: self unchangedTiers})
		comment: 'Deploys a mobile device that searches for eligible targets.';
		expertiseBonus: 0.01 on: 'Damage';
		damageAttributes: #(explosiveDamage damageToArmour);
		yourself
]

{ #category : 'gadget variants' }
CGTGMobileGadgets >> seekerExplosive [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Explosive Seeker'
		variant: 'Explosive'
		type: #seeker
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 35
					tiers: self unchangedTiers.
				self
					track: 'Health'
					unit: nil
					base: 199087
					tiers: self unchangedTiers.
				self
					track: 'Damage'
					unit: nil
					base: 1061796
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.8)).
				self
					track: 'Blast Radius'
					unit: #metres
					base: 4
					tiers: (self relativeTiers: #(0.05 0.1 0.15 0.2 0.25 0.3 2)).
				self
					track: 'Bleed Damage'
					unit: nil
					base: 29863
					tiers: self unchangedTiers.
				self
					track: 'Bleed Duration'
					unit: #seconds
					base: 7
					tiers: self unchangedTiers.
				self
					track: 'PvP Damage'
					unit: nil
					base: 191123
					tiers: self unchangedTiers.
				self
					track: 'PvP Bleed Damage'
					unit: nil
					base: 7465
					tiers: self unchangedTiers})
		comment: 'Deploys a mobile device that searches for eligible targets.';
		expertiseBonus: 0.01 on: 'Damage';
		damageAttributes: #(explosiveDamage damageToArmour);
		yourself
]

{ #category : 'gadget variants' }
CGTGMobileGadgets >> seekerMender [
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
