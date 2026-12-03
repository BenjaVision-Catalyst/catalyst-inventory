"
Declares Sticky Bomb and Chem Launcher gadget variants.
"
Class {
	#name : 'CGTGLauncherGadgets',
	#superclass : 'CGTGGadgetVariants',
	#category : 'BVC-Gear-ThatGame-Gadgets',
	#package : 'BVC-Gear-ThatGame-Gadgets'
}

{ #category : 'gadget variants' }
CGTGLauncherGadgets >> chemLauncherFirestarter [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Firestarter Chem Launcher'
		variant: 'Firestarter'
		type: #chemLauncher
		cooldown: 'Ammo Cooldown'
		tracks: {self
					track: 'Ammo'
					unit: nil
					base: 1
					tiers: (self flatTiers: #(1 2 3 4 5 6 6)).
				self
					track: 'Ammo Cooldown'
					unit: #seconds
					base: 30
					tiers: self unchangedTiers.
				self
					track: 'Cloud Radius'
					unit: #metres
					base: 3
					tiers: (self relativeTiers: #(0.05 0.1 0.15 0.2 0.25 0.3 1.35)).
				self
					track: 'Cloud Duration'
					unit: #seconds
					base: 20
					tiers: self unchangedTiers.
				self
					track: 'Damage'
					unit: nil
					base: 265449
					tiers: self unchangedTiers.
				self
					track: 'Burn Damage'
					unit: nil
					base: 79635
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.6)).
				self
					track: 'Burn Duration'
					unit: #seconds
					base: 4
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'PVP Damage'
					unit: nil
					base: 106179
					tiers: self unchangedTiers.
				self
					track: 'PVP Burn Damage'
					unit: nil
					base: 12741
					tiers: self unchangedTiers})
		comment: 'Launches charges with a variant-specific field effect.';
		expertiseBonus: 0.01 on: 'Damage';
		damageAttributes: #(damageToArmour);
		yourself
]

{ #category : 'gadget variants' }
CGTGLauncherGadgets >> chemLauncherOxidizer [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Oxidizer Chem Launcher'
		variant: 'Oxidizer'
		type: #chemLauncher
		cooldown: 'Ammo Cooldown'
		tracks: {self
					track: 'Ammo'
					unit: nil
					base: 1
					tiers: (self flatTiers: #(1 2 3 4 5 6 6)).
				self
					track: 'Ammo Cooldown'
					unit: #seconds
					base: 25
					tiers: self unchangedTiers.
				self
					track: 'Cloud Radius'
					unit: #metres
					base: 3.5
					tiers: (self relativeTiers: #(0.02 0.04 0.06 0.08 0.1 0.12 1)).
				self
					track: 'Cloud Duration'
					unit: #seconds
					base: 5
					tiers: (self relativeTiers: #(0.2 0.4 0.6 0.8 1 1.2 1.5)).
				self
					track: 'Cloud Damage'
					unit: nil
					base: 53090
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.8)).
				self
					track: 'PvP Damage'
					unit: nil
					base: 18581
					tiers: self unchangedTiers})
		comment: 'Launches charges with a variant-specific field effect.';
		expertiseBonus: 0.01 on: 'Cloud Damage';
		damageAttributes: #(damageToArmour damageToTargetsOutOfCover);
		yourself
]

{ #category : 'gadget variants' }
CGTGLauncherGadgets >> chemLauncherReinforcer [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Reinforcer Chem Launcher'
		variant: 'Reinforcer'
		type: #chemLauncher
		cooldown: 'Ammo Cooldown'
		tracks: {self
					track: 'Ammo'
					unit: nil
					base: 2
					tiers: (self flatTiers: #(1 2 3 4 5 6 6)).
				self
					track: 'Ammo Cooldown'
					unit: #seconds
					base: 30
					tiers: self unchangedTiers.
				self
					track: 'Cloud Radius'
					unit: #metres
					base: 3
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1.5)).
				self
					track: 'Cloud Duration'
					unit: #seconds
					base: 5
					tiers: {#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#(relative 1)}.
				self
					track: 'Ally Repair'
					unit: nil
					base: 199087
					tiers: (self relativeTiers: #(0.2 0.4 0.6 0.8 1 1.2 1.4)).
				self
					track: 'Repair Over Time'
					unit: nil
					base: 39817
					tiers: self unspecifiedTiers.
				self
					track: 'PvP Ally Repair'
					unit: nil
					base: 99543
					tiers: self unspecifiedTiers.
				self
					track: 'PvP Repair Over Time'
					unit: nil
					base: 19908
					tiers: self unspecifiedTiers})
		comment: 'Launches charges with a variant-specific field effect.';
		expertiseBonus: 0.01 on: 'Cloud Duration';
		yourself
]

{ #category : 'gadget variants' }
CGTGLauncherGadgets >> chemLauncherRiotFoam [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Riot Foam Chem Launcher'
		variant: 'Riot Foam'
		type: #chemLauncher
		cooldown: 'Ammo Cooldown'
		tracks: {self
					track: 'Ammo'
					unit: nil
					base: 1
					tiers: (self flatTiers: #(1 2 3 4 5 6 6)).
				self
					track: 'Ammo Cooldown'
					unit: #seconds
					base: 30
					tiers: self unchangedTiers.
				self
					track: 'Cloud Radius'
					unit: #metres
					base: 3
					tiers: (self relativeTiers: #(0.05 0.1 0.15 0.2 0.25 0.3 1.35)).
				self
					track: 'Ensnare Duration'
					unit: #seconds
					base: 6
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'Foam Health'
					unit: nil
					base: 452470
					tiers: (self relativeTiers: #(0.5 1 1.5 2 2.5 3 5)).
				self
					track: 'PvP Ensnare Duration'
					unit: nil
					base: 2
					tiers: self unchangedTiers})
		comment: 'Launches charges with a variant-specific field effect.';
		expertiseBonus: 0.01 on: 'Foam Health';
		yourself
]

{ #category : 'gadget variants' }
CGTGLauncherGadgets >> stickyBombBurn [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Burn Sticky Bomb'
		variant: 'Burn'
		type: #stickyBomb
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 60
					tiers: {#(haste 0.15).
							#(haste 0.3).
							#(haste 0.45).
							#(haste 0.6).
							#(haste 0.75).
							#(haste 0.9).
							#(haste 5)}.
				self
					track: 'Damage'
					unit: nil
					base: 995434
					tiers: self unchangedTiers.
				self
					track: 'Duration (flare)'
					unit: #seconds
					base: 10
					tiers: self unchangedTiers.
				self
					track: 'Burn damage'
					unit: nil
					base: 79794
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'Burn duration'
					unit: #seconds
					base: 4.5
					tiers: (self relativeTiers: #(0.35 0.4 0.6 0.8 1 1.2 2)).
				self
					track: 'PvP Damage'
					unit: nil
					base: 218995
					tiers: self unchangedTiers})
		comment: 'Launches a sticky device with a variant-specific effect.';
		expertiseBonus: 0.01 on: 'Burn damage';
		damageAttributes: #(damageToArmour);
		yourself
]

{ #category : 'gadget variants' }
CGTGLauncherGadgets >> stickyBombEmp [
	<itemDefinition>
	^ (self
		gadgetNamed: 'EMP Sticky Bomb'
		variant: 'EMP'
		type: #stickyBomb
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 30
					tiers: self unchangedTiers.
				self
					track: 'Duration (Flare)'
					unit: #seconds
					base: 8
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'Disrupt Duration'
					unit: nil
					base: nil
					tiers: self unchangedTiers.
				self
					track: 'EMP / Blast Radius'
					unit: #metres
					base: 4
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1.5))})
		comment: 'Launches a sticky device with a variant-specific effect.';
		expertiseBonus: 0.01 on: 'EMP / Blast Radius';
		yourself
]

{ #category : 'gadget variants' }
CGTGLauncherGadgets >> stickyBombExplosive [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Explosive Sticky Bomb'
		variant: 'Explosive'
		type: #stickyBomb
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 60
					tiers: {#(haste 0.15).
							#(haste 0.3).
							#(haste 0.45).
							#(haste 0.6).
							#(haste 0.75).
							#(haste 0.9).
							#(haste 5)}.
				self
					track: 'Damage'
					unit: nil
					base: 1327245
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 0.8)).
				self
					track: 'Blast Radius'
					unit: #metres
					base: 3
					tiers: (self relativeTiers: #(0.2 0.3 0.4 0.5 0.6 0.7 2)).
				self
					track: 'Duration'
					unit: #seconds
					base: 10
					tiers: self unchangedTiers.
				self
					track: 'PvP Damage'
					unit: nil
					base: 291993
					tiers: self unchangedTiers})
		comment: 'Launches a sticky device with a variant-specific effect.';
		expertiseBonus: 0.01 on: 'Damage';
		damageAttributes: #(explosiveDamage damageToArmour);
		yourself
]
