"
Declares Turret and Trap gadget variants.
"
Class {
	#name : 'CGTGTurretsAndTraps',
	#superclass : 'CGTGGadgetVariants',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'gadget variants' }
CGTGTurretsAndTraps >> trapHealing [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Healing Trap'
		variant: 'Healing'
		type: #trap
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 40
					tiers: self unchangedTiers.
				self
					track: 'Repair'
					unit: nil
					base: 165906
					tiers: (self relativeTiers: #(0.2 0.4 0.6 0.8 1 1.2 1.4)).
				self
					track: 'Traps'
					unit: nil
					base: 2
					tiers: (self flatTiers: #(1 2 3 4 5 6 6)).
				self
					track: 'Repair Radius'
					unit: #metres
					base: 0.75
					tiers: self unchangedTiers.
				self
					track: 'Duration'
					unit: #seconds
					base: 60
					tiers: self unchangedTiers.
				self
					track: 'PvP Repair'
					unit: nil
					base: 82952
					tiers: self unchangedTiers})
		comment: 'Deploys a field of devices that react when actors enter it.';
		expertiseBonus: 0.01 on: 'Repair';
		overchargeRule: CGTGImmunizingSerumRule new;
		yourself
]

{ #category : 'gadget variants' }
CGTGTurretsAndTraps >> trapShock [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Shock Trap'
		variant: 'Shock'
		type: #trap
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 60
					tiers: self unchangedTiers.
				self
					track: 'Traps'
					unit: nil
					base: 6
					tiers: (self flatTiers: #(2 2 4 6 8 10 12)).
				self
					track: 'Shock Radius'
					unit: #metres
					base: 2.5
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.7)).
				self
					track: 'Shock Duration'
					unit: #seconds
					base: 3
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 2)).
				self
					track: 'Duration'
					unit: #seconds
					base: 60
					tiers: self unchangedTiers.
				self
					track: 'PvP Shock Effect Duration'
					unit: #seconds
					base: 1.5
					tiers: self unchangedTiers})
		comment: 'Deploys a field of devices that react when actors enter it.';
		expertiseBonus: 0.01 on: 'Shock Duration';
		yourself
]

{ #category : 'gadget variants' }
CGTGTurretsAndTraps >> trapShrapnel [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Shrapnel Trap'
		variant: 'Shrapnel'
		type: #trap
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 60
					tiers: self unchangedTiers.
				self
					track: 'Damage'
					unit: nil
					base: 663623
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'Traps'
					unit: nil
					base: 9
					tiers: (self flatTiers: #(1 2 3 4 5 6 6)).
				self
					track: 'Explosion Radius'
					unit: #metres
					base: 2
					tiers: self unchangedTiers.
				self
					track: 'Duration'
					unit: #seconds
					base: 60
					tiers: self unchangedTiers.
				self
					track: 'Pvp Damage'
					unit: nil
					base: 6636
					tiers: self unchangedTiers})
		comment: 'Deploys a field of devices that react when actors enter it.';
		expertiseBonus: 0.01 on: 'Damage';
		damageAttributes: #(explosiveDamage damageToArmour);
		yourself
]

{ #category : 'gadget variants' }
CGTGTurretsAndTraps >> turretArtillery [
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

{ #category : 'gadget variants' }
CGTGTurretsAndTraps >> turretAssault [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Assault Turret'
		variant: 'Assault'
		type: #turret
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
					track: 'Health'
					unit: nil
					base: 1061796
					tiers: (self relativeTiers: #(0.7 1.4 2.1 2.8 3.5 4.2 5.6)).
				self
					track: 'Damage'
					unit: nil
					base: 26545
					tiers: (self relativeTiers: #(0.2 0.4 0.6 0.8 1 1.2 1.75)).
				self
					track: 'PvP Damage'
					unit: nil
					base: 6636
					tiers: self unchangedTiers})
		comment: 'Deploys a turret with a variant-specific firing behavior.';
		expertiseBonus: 0.01 on: 'Damage';
		damageAttributes: #();
		yourself
]

{ #category : 'gadget variants' }
CGTGTurretsAndTraps >> turretIncinerator [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Incinerator Turret'
		variant: 'Incinerator'
		type: #turret
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 30
					tiers: self unchangedTiers.
				self
					track: 'Duration'
					unit: #seconds
					base: 15
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'Health'
					unit: nil
					base: 1061796
					tiers: (self relativeTiers: #(0.7 1.4 2.1 2.8 3.5 4.2 5.6)).
				self
					track: 'Damage'
					unit: nil
					base: 13272
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.6)).
				self
					track: 'Range'
					unit: #metres
					base: 15
					tiers: self unchangedTiers.
				self
					track: 'Burn Damage'
					unit: nil
					base: 53090
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.6)).
				self
					track: 'Burn Duration'
					unit: #seconds
					base: 4
					tiers: self unspecifiedTiers.
				self
					track: 'PvP Damage'
					unit: nil
					base: 10617
					tiers: self unchangedTiers.
				self
					track: 'PvP Burn Damage'
					unit: nil
					base: 8494
					tiers: self unchangedTiers.
				self
					track: 'Cone Angle'
					unit: nil
					base: nil
					tiers: (self relativeTiers: #(0.05 0.1 0.15 0.2 0.25 0.3 2))})
		comment: 'Deploys a turret with a variant-specific firing behavior.';
		expertiseBonus: 0.01 on: 'Damage';
		damageAttributes: #(damageToArmour);
		yourself
]

{ #category : 'gadget variants' }
CGTGTurretsAndTraps >> turretSniper [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Sniper Turret'
		variant: 'Sniper'
		type: #turret
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 20
					tiers: self unspecifiedTiers.
				self
					track: 'Duration'
					unit: #seconds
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
					tiers: (self relativeTiers: #(0.15 0.3 0.45 0.6 0.75 0.9 0.9)).
				self
					track: 'Ammo'
					unit: nil
					base: 3
					tiers: (self flatTiers: #(2 4 6 8 10 12 15)).
				self
					track: 'PvP Damage'
					unit: nil
					base: 233595
					tiers: self unchangedTiers.
				self
					track: 'Rate of Fire'
					unit: nil
					base: nil
					tiers: {#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#(relative 1)}})
		comment: 'Deploys a turret with a variant-specific firing behavior.';
		expertiseBonus: 0.01 on: 'Damage';
		damageAttributes: #();
		yourself
]
