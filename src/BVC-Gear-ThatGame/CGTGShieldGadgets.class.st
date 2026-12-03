"
Declares Shield gadget variants.
"
Class {
	#name : 'CGTGShieldGadgets',
	#superclass : 'CGTGGadgetVariants',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'gadget variants' }
CGTGShieldGadgets >> shieldBulwark [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Bulwark Shield'
		variant: 'Bulwark'
		type: #shield
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 20
					tiers: self unchangedTiers.
				self
					track: 'Health'
					unit: nil
					base: 2654490
					tiers: (self relativeTiers: #(0.67 1.33 2 2.66 3.33 4 4)).
				self
					track: 'Active / Regeneration'
					unit: #hitPointsPerSecond
					base: 79635
					tiers: (self relativeTiers: #(0.2 0.4 0.6 0.8 1 1.2 5)).
				self
					track: 'Holstered / Regeneration'
					unit: #hitPointsPerSecond
					base: 132725
					tiers: (self relativeTiers: #(0.05 0.1 0.15 0.2 0.25 0.4 0.4)).
				self
					track: 'PvP Damage  / Taken Modifier'
					unit: #multiplier
					base: 8
					tiers: self unchangedTiers})
		comment: 'Deploys a carried shield to protect the wearer.';
		expertiseBonus: 0.01 on: 'Active / Regeneration';
		overchargeRule: CGTGShieldWallRule new;
		yourself
]

{ #category : 'gadget variants' }
CGTGShieldGadgets >> shieldCrusader [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Crusader Shield'
		variant: 'Crusader'
		type: #shield
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 20
					tiers: self unchangedTiers.
				self
					track: 'Health'
					unit: nil
					base: 1327245
					tiers: (self relativeTiers: #(0.4 0.66 1 1.5 2 2.5 2.5)).
				self
					track: 'Active  / Regeneration'
					unit: nil
					base: 39817
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 5)).
				self
					track: 'Holstered  / Regeneration'
					unit: nil
					base: 66362
					tiers: (self relativeTiers: #(0.05 0.1 0.15 0.2 0.25 0.4 0.4)).
				self
					track: 'PvP Damge  / Taken Modifier'
					unit: #multiplier
					base: 8
					tiers: self unchangedTiers})
		comment: 'Deploys a carried shield to protect the wearer.';
		expertiseBonus: 0.01 on: 'Active  / Regeneration';
		overchargeRule: CGTGShieldWallRule new;
		yourself
]

{ #category : 'gadget variants' }
CGTGShieldGadgets >> shieldDeflector [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Deflector Shield'
		variant: 'Deflector'
		type: #shield
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 20
					tiers: self unchangedTiers.
				self
					track: 'Health'
					unit: nil
					base: 2123592
					tiers: (self relativeTiers: #(0.4 0.66 1 1.5 2 2.5 2.5)).
				self
					track: 'Active / Regeneration'
					unit: nil
					base: 63708
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.6)).
				self
					track: 'Holstered / Regeneration'
					unit: nil
					base: 106180
					tiers: (self relativeTiers: #(0.05 0.1 0.15 0.2 0.25 0.4 0.4)).
				self
					track: 'Average Damage'
					unit: nil
					base: 80465
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'PvP Damage  / Taken Modifier'
					unit: #multiplier
					base: 8
					tiers: self unchangedTiers})
		comment: 'Deploys a carried shield to protect the wearer.';
		expertiseBonus: 0.01 on: 'Active / Regeneration';
		overchargeRule: CGTGShieldWallRule new;
		yourself
]

{ #category : 'gadget variants' }
CGTGShieldGadgets >> shieldStriker [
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
					tiers: {'+1.0 Buff strength'.
							'+1.2 Buff strength'.
							'+1.4 Buff strength'.
							'+1.6 Buff strength'.
							'+1.8 Buff strength'.
							'+2.0 Buff strength'.
							'+2.5 Buff strength'}.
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
