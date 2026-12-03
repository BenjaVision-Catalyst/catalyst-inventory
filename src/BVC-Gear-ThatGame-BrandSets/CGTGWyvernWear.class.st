Class {
	#name : 'CGTGWyvernWear',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named vests' }
CGTGWyvernWear >> impetus [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Impetus'
			brand: #wyvernWear
			talent: #perfectKineticMomentum.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootGalvestonAtCampWhiteOakHighEndRewards);
		yourself
]

{ #category : 'talents' }
CGTGWyvernWear >> perfectKineticMomentum [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Kinetic Momentum';
		comment: 'In combat, each active or ready gadget builds up to 18 stacks. Each stack grants 1.5% Total Gadget Damage and 2% Total Gadget Repair in PvE, or 0.8% damage and 2.5% repair in PvP. A gadget loses its stacks when its cooldown starts.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectKineticMomentumRule;
		relatedTo: #kineticMomentum;
		yourself
]

{ #category : 'talent rules' }
CGTGWyvernWear >> perfectKineticMomentumRule [
	<gameplayRuleSpec>
	^ CGTGConsumableChestTalents new kineticMomentumCap: 18
]

{ #category : 'brand sets' }
CGTGWyvernWear >> wyvernWear [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Wyvern Wear'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.08
						to: #gadgetDamage
						group: #gadgetBonusGroup};
		bonusAt: 2 with: {CGSetStatSpec flat: 0.2 to: #statusEffects};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.45
						to: #gadgetDuration
						group: #gadgetDurabilityGroup};
		yourself
]
