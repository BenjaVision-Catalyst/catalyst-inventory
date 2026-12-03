"
Declares Smart Cover and Hive gadget variants.
"
Class {
	#name : 'CGTGSupportGadgets',
	#superclass : 'CGTGGadgetVariants',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'gadget variants' }
CGTGSupportGadgets >> hiveArtificer [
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
					unit: nil
					base: nil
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
					tiers: {'+33% Stim Efficiency'.
							'+66% Stim Efficiency'.
							'+100% Stim Efficiency'.
							'+133% Stim Efficiency'.
							'+166% Stim Efficiency'.
							'+200% Stim Efficiency'.
							'+400% Stim Efficiency'}.
				self
					track: 'Buff Duration'
					unit: #seconds
					base: 5
					tiers: (self relativeTiers: #(0.2 0.3 0.4 0.6 0.8 1 1.1)).
				self
					track: 'Drone Speed'
					unit: nil
					base: nil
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
					unit: nil
					base: nil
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
					tiers: {'+10% Reviver Armor Repair'.
							'+20% Reviver Armor Repair'.
							'+30% Reviver Armor Repair'.
							'+40% Reviver Armor Repair'.
							'+50% Reviver Armor Repair'.
							'+60% Reviver Armor Repair'.
							'+75% Reviver Armor Repair'}.
				self
					track: 'Drone Speed'
					unit: nil
					base: nil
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
					unit: nil
					base: nil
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
					tiers: {'+10% Bonus Armor'.
							'+20% Bonus Armor'.
							'+30% Bonus Armor'.
							'+40% Bonus Armor'.
							'+50% Bonus Armor'.
							'+60% Bonus Armor'.
							'+100% Bonus Armor'}.
				self
					track: 'Explosive Resistance'
					unit: nil
					base: 0.05
					tiers: {'+10% Explosive Resistance'.
							'+15% Explosive Resistance'.
							'+20% Explosive Resistance'.
							'+25% Explosive Resistance'.
							'+35% Explosive Resistance'.
							'+40% Explosive Resistance'.
							'+60% Explosive Resistance'}.
				self
					track: 'Pulse Resistance'
					unit: nil
					base: 0.05
					tiers: {'+5% Pulse Resistance'.
							'+10% Pulse Resistance'.
							'+15% Pulse Resistance'.
							'+25% Pulse Resistance'.
							'+35% Pulse Resistance'.
							'+45% Pulse Resistance'.
							'+45% Pulse Resistance'}.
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
					tiers: {'+25% Weapon Handling'.
							'+35% Weapon Handling'.
							'+45% Weapon Handling'.
							'+55% Weapon Handling'.
							'+65% Weapon Handling'.
							'+75% Weapon Handling'.
							'+100% Weapon Handling'}.
				self
					track: 'Damage to targets out of cover'
					unit: nil
					base: 0.1
					tiers: {'+7% Damage to targets out of cover'.
							'+9% Damage to targets out of cover'.
							'+12% Damage to targets out of cover'.
							'+16% Damage to targets out of cover'.
							'+21% Damage to targets out of cover'.
							'+27% Damage to targets out of cover'.
							'+35% Damage to targets out of cover'}.
				self
					track: 'Health'
					unit: nil
					base: 663623
					tiers: (self relativeTiers: #(0.7 1.4 2.1 2.8 3.5 4.2 4.2))})
		comment: 'Creates a support area for the wearer and nearby allies.';
		expertiseBonus: 0.01 on: 'Duration';
		yourself
]
