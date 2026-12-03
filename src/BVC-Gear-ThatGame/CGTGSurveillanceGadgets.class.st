"
Declares Pulse and Decoy gadget variants.
"
Class {
	#name : 'CGTGSurveillanceGadgets',
	#superclass : 'CGTGGadgetVariants',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'gadget variants' }
CGTGSurveillanceGadgets >> decoyHolographicDistraction [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Holographic Distraction Decoy'
		variant: 'Holographic Distraction'
		type: #decoy
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 25
					tiers: {#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#(haste 2)}.
				self
					track: 'Duration'
					unit: #seconds
					base: 15
					tiers: (self relativeTiers: #(0.15 0.3 0.45 0.6 0.75 0.9 0.9)).
				self
					track: 'Health'
					unit: nil
					base: 929072
					tiers: (self relativeTiers: #(0.5 1 1.5 2 2.5 3 6)).
				self
					track: 'Threat'
					unit: nil
					base: 1
					tiers: (self relativeTiers: #(0.15 0.3 0.45 0.6 0.75 0.9 2.5))})
		comment: 'Draws enemy attention to a projected distraction.';
		expertiseBonus: 0.01 on: 'Threat';
		yourself
]

{ #category : 'gadget variants' }
CGTGSurveillanceGadgets >> pulseAchilles [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Achilles Pulse'
		variant: 'Achilles'
		type: #pulse
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Number of Zones'
					unit: nil
					base: 1
					tiers: {#unchanged.
							#unchanged.
							#(flat 1).
							#(flat 1).
							#(flat 1).
							#(flat 2).
							#(flat 5)}.
				self
					track: 'Zone Health'
					unit: nil
					base: 398174
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'Zone Duration'
					unit: #seconds
					base: 10
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'Cooldown'
					unit: #seconds
					base: 40
					tiers: {#(haste 0.1).
							#(haste 0.2).
							#(haste 0.3).
							#(haste 0.4).
							#(haste 0.5).
							#(haste 0.6).
							#(haste 1)}})
		comment: 'Scans or disrupts targets using the selected Pulse variant.';
		markedHitExpertiseBonus: 0.01;
		yourself
]

{ #category : 'gadget variants' }
CGTGSurveillanceGadgets >> pulseBanshee [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Banshee Pulse'
		variant: 'Banshee'
		type: #pulse
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 30
					tiers: {#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							#unchanged.
							'+100% Charge Speed'}.
				self
					track: 'Duration'
					unit: #seconds
					base: 10
					tiers: self unchangedTiers.
				self
					track: 'Disorient Duration'
					unit: #seconds
					base: 4
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'Radius'
					unit: #metres
					base: 30
					tiers: self unchangedTiers.
				self
					track: 'Cone Angle'
					unit: nil
					base: 20
					tiers: {'+10% Cone Size'.
							'+20% Cone Size'.
							'+20% Cone Size'.
							'+40% Cone Size'.
							'+50% Cone Size'.
							'+60% Cone Size'.
							'+150% Cone Size'}})
		comment: 'Scans or disrupts targets using the selected Pulse variant.';
		requiredSpecialization: #gunner;
		addSocket: (self
				gadgetModSocketNamed: 'Disorient Duration'
				accepting: #microwaveAmplifier
				attribute: #gadgetDurationBonus
				maximum: 0.15);
		addSocket: (self
				gadgetModSocketNamed: 'Radius'
				accepting: #directionalTransmitter
				attribute: #gadgetRangeBonus
				maximum: 0.15);
		expertiseBonus: 0.01 on: 'Disorient Duration';
		overchargeRule: CGTGWeaknessExploitRule new;
		yourself
]

{ #category : 'gadget variants' }
CGTGSurveillanceGadgets >> pulseJammerEmp [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Jammer (EMP) Pulse'
		variant: 'Jammer (EMP)'
		type: #pulse
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 30
					tiers: self unchangedTiers.
				self
					track: 'EMP Effect Duration'
					unit: #seconds
					base: 3
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1)).
				self
					track: 'Radius'
					unit: #metres
					base: 20
					tiers: (self relativeTiers: #(0.1 0.2 0.3 0.4 0.5 0.6 1.5)).
				self
					track: 'Charging Time'
					unit: #seconds
					base: 2
					tiers: self unchangedTiers})
		comment: 'Scans or disrupts targets using the selected Pulse variant.';
		expertiseBonus: 0.01 on: 'Radius';
		yourself
]

{ #category : 'gadget variants' }
CGTGSurveillanceGadgets >> pulseRemote [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Remote Pulse'
		variant: 'Remote'
		type: #pulse
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 20
					tiers: self unchangedTiers.
				self
					track: 'Duration'
					unit: #seconds
					base: 45
					tiers: (self relativeTiers: #(0.15 0.3 0.45 0.6 0.75 0.9 1.2)).
				self
					track: 'Effect Radius'
					unit: #metres
					base: 15
					tiers: (self relativeTiers: #(0.15 0.3 0.45 0.6 0.75 0.9 1.2))})
		comment: 'Scans or disrupts targets using the selected Pulse variant.';
		expertiseBonus: 0.01 on: 'Effect Radius';
		overchargeRule: CGTGWeaknessExploitRule new;
		yourself
]

{ #category : 'gadget variants' }
CGTGSurveillanceGadgets >> pulseScanner [
	<itemDefinition>
	^ (self
		gadgetNamed: 'Scanner Pulse'
		variant: 'Scanner'
		type: #pulse
		cooldown: 'Cooldown'
		tracks: {self
					track: 'Cooldown'
					unit: #seconds
					base: 20
					tiers: self unchangedTiers.
				self
					track: 'Duration'
					unit: #seconds
					base: 8
					tiers: (self relativeTiers: #(0.15 0.3 0.45 0.6 0.75 0.9 2)).
				self
					track: 'Effect Radius'
					unit: #metres
					base: 100
					tiers: self unchangedTiers.
				self
					track: 'Conflict Cooldown'
					unit: #seconds
					base: 120
					tiers: self unchangedTiers})
		comment: 'Scans or disrupts targets using the selected Pulse variant.';
		expertiseBonus: 0.01 on: 'Duration';
		overchargeRule: CGTGWeaknessExploitRule new;
		yourself
]
