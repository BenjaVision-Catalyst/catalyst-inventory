"
Declares wearable gear modifications and their socket limits.
"
Class {
	#name : 'CGTGGearMods',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Modifications',
	#package : 'BVC-Gear-ThatGame-Modifications'
}

{ #category : 'attributes' }
CGTGGearMods class >> attributeMaximums [
	^ {#criticalHitChance -> 0.06.
		#criticalHitDamage -> 0.12.
		#headshotDamage -> 0.1.
		#protectionFromElites -> 0.13.
		#armourOnKillAmount -> 18935.
		#pulseResistance -> 0.1.
		#incomingRepairs -> 0.2.
		#gadgetHaste -> 0.12.
		#gadgetDurationBonus -> 0.1.
		#gadgetRepairBonus -> 0.2}
]

{ #category : 'sockets' }
CGTGGearMods class >> socket [
	| spec |
	spec := CGSocketSpec label: 'Gear Mod' interface: #gearModInterface.
	self attributeMaximums
		do: [ :entry | 
			spec
				limit: entry key
				minimum: 0
				maximum: entry value ].
	CGTGStatusResistance attributes
		do: [ :attribute | 
			spec
				limit: attribute
				minimum: 0
				maximum: self statusResistanceMaximum ].
	^ spec
]

{ #category : 'attributes' }
CGTGGearMods class >> statusResistanceMaximum [
	^ 0.10
]

{ #category : 'attributes' }
CGTGGearMods >> armourOnKillAmount [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Armour on Kill Amount';
		unit: #points;
		yourself
]

{ #category : 'stat calculations' }
CGTGGearMods >> armourOnKillAmountStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #armourOnKillAmount
		groups: #()
		caps: #()
]

{ #category : 'gear modifications' }
CGTGGearMods >> armourOnKillMod [
	<modDefinition>
	^ self
		modNamed: 'Armour on Kill'
		attribute: #armourOnKillAmount
		rule: #gearArmourOnKillAmountRule
]

{ #category : 'gear modifications' }
CGTGGearMods >> criticalHitChanceMod [
	<modDefinition>
	^ self
		modNamed: 'Critical Hit Chance'
		attribute: #criticalHitChance
		rule: #gearCriticalHitChanceRule
]

{ #category : 'gear modifications' }
CGTGGearMods >> criticalHitDamageMod [
	<modDefinition>
	^ self
		modNamed: 'Critical Hit Damage'
		attribute: #criticalHitDamage
		rule: #gearCriticalHitDamageRule
]

{ #category : 'attributes' }
CGTGGearMods >> gadgetDurationBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Duration Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'gear modifications' }
CGTGGearMods >> gadgetDurationMod [
	<modDefinition>
	^ self
		modNamed: 'Gadget Duration'
		attribute: #gadgetDurationBonus
		rule: #gearGadgetDurationBonusRule
]

{ #category : 'gear modifications' }
CGTGGearMods >> gadgetHasteMod [
	<modDefinition>
	^ self
		modNamed: 'Gadget Haste'
		attribute: #gadgetHaste
		rule: #gearGadgetHasteRule
]

{ #category : 'gear modifications' }
CGTGGearMods >> gadgetRepairMod [
	<modDefinition>
	^ self
		modNamed: 'Gadget Repair'
		attribute: #gadgetRepairBonus
		rule: #gearGadgetRepairBonusRule
]

{ #category : 'modification contributions' }
CGTGGearMods >> gearArmourOnKillAmountRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #armourOnKillAmount
		to: #armourOnKillAmount
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'modification contributions' }
CGTGGearMods >> gearGadgetDurationBonusRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #gadgetDurationBonus
		to: #gadgetDuration
		operation: #groupBonus
		group: #gadgetDurabilityGroup
		scope: CGStatScope unrestricted
]

{ #category : 'modification contributions' }
CGTGGearMods >> gearIncomingRepairsRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #incomingRepairs
		to: #incomingRepairs
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'modification authoring' }
CGTGGearMods >> gearMod [
	^ CGItemSpec new
		itemClass: CGMod;
		type: #gearModification;
		comment: 'Fits a gear mod socket and contributes its rolled attribute while the gear is equipped.';
		yourself
]

{ #category : 'modification types' }
CGTGGearMods >> gearModification [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Gear Modification';
		addSocketInterface: #gearModInterface;
		yourself
]

{ #category : 'modification contributions' }
CGTGGearMods >> gearProtectionFromElitesRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #protectionFromElites
		to: #protectionFromElites
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'modification contributions' }
CGTGGearMods >> gearPulseResistanceRule [
	<attributeModifierDefinition>
	^ CGAttributeModifierSpec
		from: #pulseResistance
		to: #pulseResistance
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'gear modifications' }
CGTGGearMods >> headshotDamageMod [
	<modDefinition>
	^ self
		modNamed: 'Headshot Damage'
		attribute: #headshotDamage
		rule: #gearHeadshotDamageRule
]

{ #category : 'attributes' }
CGTGGearMods >> incomingRepairs [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Incoming Repairs';
		unit: #fraction;
		yourself
]

{ #category : 'gear modifications' }
CGTGGearMods >> incomingRepairsMod [
	<modDefinition>
	^ self
		modNamed: 'Incoming Repairs'
		attribute: #incomingRepairs
		rule: #gearIncomingRepairsRule
]

{ #category : 'stat calculations' }
CGTGGearMods >> incomingRepairsStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #incomingRepairs
		groups: #()
		caps: #()
]

{ #category : 'modification authoring' }
CGTGGearMods >> modNamed: aLabel attribute: anAttribute rule: aRule [
	| maximum |
	maximum := self class attributeMaximums asDictionary at: anAttribute.
	^ self gearMod
		label: aLabel;
		addMajor: anAttribute
			minimum: 0
			maximum: maximum;
		addGameplayRule: aRule;
		yourself
]

{ #category : 'gear modifications' }
CGTGGearMods >> protectionFromElitesMod [
	<modDefinition>
	^ self
		modNamed: 'Protection from Elites'
		attribute: #protectionFromElites
		rule: #gearProtectionFromElitesRule
]

{ #category : 'gear modifications' }
CGTGGearMods >> pulseResistanceMod [
	<modDefinition>
	^ self
		modNamed: 'Pulse Resistance'
		attribute: #pulseResistance
		rule: #gearPulseResistanceRule
]

{ #category : 'gear modifications' }
CGTGGearMods >> statusEffectResistanceMod [
	<modDefinition>
	^ self gearMod
		label: 'Status Effect Resistance';
		comment: 'Fits a gear mod socket and improves resistance to its rolled status effect.';
		addMinorPool: #statusResistanceAttributes
			minimum: 0
			maximums: (CGTGStatusResistance attributes
					collect: [ :attribute | attribute -> self class statusResistanceMaximum ])
			excludingMajor: false;
		addGameplayRule: #gearBurnResistanceRule;
		addGameplayRule: #gearBleedResistanceRule;
		addGameplayRule: #gearShockResistanceRule;
		addGameplayRule: #gearDisruptResistanceRule;
		addGameplayRule: #gearBlindResistanceRule;
		addGameplayRule: #gearDeafResistanceRule;
		addGameplayRule: #gearDisorientResistanceRule;
		addGameplayRule: #gearEnsnareResistanceRule;
		yourself
]

{ #category : 'attributes' }
CGTGGearMods >> statusResistanceAttributes [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGAttributePool;
		label: 'Status Effect Resistances';
		members: CGTGStatusResistance attributes;
		yourself
]
