Class {
	#name : 'CGTGCoreStrength',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-CoreStrength',
	#package : 'BVC-Gear-ThatGame-Classified-CoreStrength'
}

{ #category : 'catalog building' }
CGTGCoreStrength >> coreExercise [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Core Exercise';
		comment: 'Each equipped gear core grants a share of the other two core bonuses. In PvE the share is 40%, and one Utility tier is worth 15% Gadget Efficiency for the conversion. In PvP the share is 15%, and one Utility tier is worth 10% Gadget Efficiency.';
		scope: 'Four Core Strength pieces';
		addGameplayRule: #coreExerciseRule;
		yourself
]

{ #category : 'catalog building' }
CGTGCoreStrength >> coreExerciseRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamageBonus weaponDamage weaponDamageGroup armour utility gadgetEfficiency)
		build: [ :core :damage :group :armor :utility :efficiency | 
			CGTGCoreExerciseRule new
				weaponCore: core
					weaponDamage: damage
					damageGroup: group
					armour: armor
					utility: utility
					efficiency: efficiency;
				referenceWeaponDamage: self weaponDamageCoreBounds second
					armour: self armourCoreBounds second;
				yourself ])
		linking: #(innerCore) configure: [ :rule :chest | rule chestTalent: chest ];
		yourself
]

{ #category : 'catalog building' }
CGTGCoreStrength >> coreStrength [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Core Strength'
		configureCore: [ :piece |
			piece type == #backpack
				ifTrue: [ self addAllCoresTo: piece ]
				ifFalse: [ self addGearCoreChoiceTo: piece ] ])
		bonusAt: 2 with: {CGSetStatSpec flat: 0.10 to: #weaponHandling};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.05
						to: #weaponDamage
						group: #weaponDamageGroup.
					CGSetStatSpec
						groupBonus: 0.05
						to: #armour
						group: #totalArmourGroup} , (self gadgetEfficiency: 0.05);
		bonusAt: 4 talents: #(coreExercise);
		upgrade: #innerCore
			forType: #chest
			atPieces: 4;
		upgrade: #outerCore
			forType: #backpack
			atPieces: 4
			itemFeature: true;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'catalog building' }
CGTGCoreStrength >> innerCore [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Inner Core';
		comment: 'With four Core Strength pieces and the set''s chest equipped, Core Exercise transfers 75% of the other cores'' reference bonuses in PvE or 25% in PvP.';
		scope: 'Core Strength chest';
		yourself
]

{ #category : 'catalog building' }
CGTGCoreStrength >> outerCore [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Outer Core';
		comment: 'The Core Strength backpack has one Weapon Damage core, one Armour core and one Utility core.';
		scope: 'Core Strength backpack';
		yourself
]
