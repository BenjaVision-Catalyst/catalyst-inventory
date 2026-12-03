"
Declares Shield gadget variants.
"
Class {
	#name : 'CGTGShieldGadgets',
	#superclass : 'CGTGGadgetVariants',
	#category : 'BVC-Gear-ThatGame-Gadgets',
	#package : 'BVC-Gear-ThatGame-Gadgets'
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
