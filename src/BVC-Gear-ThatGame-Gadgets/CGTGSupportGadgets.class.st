"
Declares Smart Cover and Hive gadget variants.
"
Class {
	#name : 'CGTGSupportGadgets',
	#superclass : 'CGTGGadgetVariants',
	#category : 'BVC-Gear-ThatGame-Gadgets',
	#package : 'BVC-Gear-ThatGame-Gadgets'
}

{ #category : 'gadget variants' }
CGTGSupportGadgets >> hiveBooster [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Booster Hive'
		variant: 'Booster'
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
					tiers: (self relativeTiers: #(0.05 0.1 0.15 0.2 0.25 0.3 1)).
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
					unit: nil
					base: 0.2
					tiers: (self relativeTiers: #(0.33 0.66 1 1.33 1.66 2 4)).
				self
					track: 'Buff Duration'
					unit: #seconds
					base: 5
					tiers: (self relativeTiers: #(0.2 0.3 0.4 0.6 0.8 1 1.1)).
				self
					track: 'Drone Speed'
					unit: #multiplier
					base: 1
					tiers: (self relativeTiers: #(0.05 0.1 0.15 0.2 0.25 0.3 0.8))})
		comment: 'Deploys a recharge-based set of small devices.';
		expertiseBonus: 0.01 on: 'Buff Amount';
		yourself
]

{ #category : 'gadget variants' }
CGTGSupportGadgets >> hiveRestorer [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Restorer Hive'
		variant: 'Restorer'
		type: #hive
		cooldown: 'Refill Speed'
		tracks: {self
					track: 'Refill Speed'
					unit: #seconds
					base: 11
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
					track: 'Healing'
					unit: nil
					base: 59726
					tiers: (self relativeTiers: #(0.2 0.4 0.6 0.8 1 1.2 1.4)).
				self
					track: 'PvP Healing'
					unit: nil
					base: 36432
					tiers: self unchangedTiers.
				self
					track: 'Drone Speed'
					unit: #multiplier
					base: 1
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.8))})
		comment: 'Deploys a recharge-based set of small devices.';
		expertiseBonus: 0.01 on: 'Duration';
		yourself
]

{ #category : 'gadget variants' }
CGTGSupportGadgets >> hiveReviver [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Reviver Hive'
		variant: 'Reviver'
		type: #hive
		cooldown: 'Refill Speed'
		tracks: {self
					track: 'Refill Speed'
					unit: #seconds
					base: 180
					tiers: {#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#(haste 10)}.
				self
					track: 'Charges'
					unit: nil
					base: 1
					tiers: (self flatTiers: #(1 2 3 4 5 6 6)).
				self
					track: 'Range'
					unit: #metres
					base: 8
					tiers: (self relativeTiers: #(0.05 0.1 0.15 0.2 0.25 0.3 1)).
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
					track: 'Revive Armor'
					unit: nil
					base: 0.25
					tiers: (self flatTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.75)).
				self
					track: 'Drone Speed'
					unit: #multiplier
					base: 1
					tiers: (self relativeTiers: #(0.05 0.1 0.15 0.2 0.25 0.3 0.8))})
		comment: 'Deploys a recharge-based set of small devices.';
		expertiseBonus: 0.01 on: 'Range';
		yourself
]

{ #category : 'gadget variants' }
CGTGSupportGadgets >> hiveStinger [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Stinger Hive'
		variant: 'Stinger'
		type: #hive
		cooldown: 'Refill Speed'
		tracks: {self
					track: 'Refill Speed'
					unit: #seconds
					base: 10
					tiers: {#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#(haste 3)}.
				self
					track: 'Charges'
					unit: nil
					base: 8
					tiers: (self flatTiers: #(1 2 3 4 5 6 6)).
				self
					track: 'Range'
					unit: #metres
					base: 8
					tiers: (self relativeTiers: #(0.05 0.1 0.15 0.2 0.25 0.3 1)).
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
					track: 'Damage'
					unit: nil
					base: 265449
					tiers: (self relativeTiers: #(0.2 0.4 0.6 0.8 1 1.2 2)).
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
					base: 63707
					tiers: self unchangedTiers.
				self
					track: 'PvP Bleed Damage'
					unit: nil
					base: 7465
					tiers: self unchangedTiers.
				self
					track: 'Drone Speed'
					unit: #multiplier
					base: 1
					tiers: (self relativeTiers: #(0.05 0.1 0.15 0.2 0.25 0.3 0.8))})
		comment: 'Deploys a recharge-based set of small devices.';
		expertiseBonus: 0.01 on: 'Damage';
		damageAttributes: #(damageToArmour);
		yourself
]

{ #category : 'gadget variants' }
CGTGSupportGadgets >> smartCoverFortified [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Fortified Smart Cover'
		variant: 'Fortified'
		type: #smartCover
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Radius'
					unit: #metres
					base: 6
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'Cooldown'
					unit: #seconds
					base: 45
					tiers: self unchangedTiers.
				self
					track: 'Duration'
					unit: #seconds
					base: 36
					tiers: self unchangedTiers.
				self
					track: 'Bonus Armor'
					unit: nil
					base: 0.5
					tiers: (self flatTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'Explosive Resistance'
					unit: nil
					base: 0.05
					tiers: (self flatTiers: #(0.1 0.15 0.2 0.25 0.35 0.4 0.6)).
				self
					track: 'Pulse Resistance'
					unit: nil
					base: 0.05
					tiers: (self flatTiers: #(0.05 0.1 0.15 0.25 0.35 0.45 0.45)).
				self
					track: 'Health'
					unit: nil
					base: 663623
					tiers: (self relativeTiers: #(0.7 1.4 2.1 2.8 3.5 4.2 4.2))})
		comment: 'Creates a support area for the wearer and nearby allies.';
		expertiseBonus: 0.01 on: 'Bonus Armor';
		yourself
]

{ #category : 'gadget variants' }
CGTGSupportGadgets >> smartCoverPrecision [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Precision Smart Cover'
		variant: 'Precision'
		type: #smartCover
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Radius'
					unit: #metres
					base: 6
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'Cooldown'
					unit: #seconds
					base: 45
					tiers: self unchangedTiers.
				self
					track: 'Duration'
					unit: #seconds
					base: 24
					tiers: self unchangedTiers.
				self
					track: 'Weapon Handling'
					unit: nil
					base: 0.15
					tiers: (self flatTiers: #(0.25 0.35 0.45 0.55 0.65 0.75 1)).
				self
					track: 'Damage to targets out of cover'
					unit: nil
					base: 0.1
					tiers: (self flatTiers: #(0.07 0.09 0.12 0.16 0.21 0.27 0.35)).
				self
					track: 'Health'
					unit: nil
					base: 663623
					tiers: (self relativeTiers: #(0.7 1.4 2.1 2.8 3.5 4.2 4.2))})
		comment: 'Creates a support area for the wearer and nearby allies.';
		expertiseBonus: 0.01 on: 'Duration';
		yourself
]
