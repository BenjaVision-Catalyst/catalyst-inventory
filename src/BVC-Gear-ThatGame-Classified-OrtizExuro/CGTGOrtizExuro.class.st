Class {
	#name : 'CGTGOrtizExuro',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-OrtizExuro',
	#package : 'BVC-Gear-ThatGame-Classified-OrtizExuro'
}

{ #category : 'catalog building' }
CGTGOrtizExuro >> chainCombustion [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Chain Combustion';
		comment: 'Enemies ignited by the Ortiz Incinerator Turret Prototype spread Burn to other enemies within ten metres in PvE or two metres in PvP.';
		scope: 'Ortiz: Exuro chest';
		yourself
]

{ #category : 'catalog building' }
CGTGOrtizExuro >> heatstroke [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Heatstroke';
		comment: 'Amplifies Weapon Damage against enemies burning from your Ortiz Incinerator Turret Prototype by 40% in PvE or 25% in PvP. Increases the prototype range by 25%.';
		scope: 'Ortiz: Exuro backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGOrtizExuro >> incineratorPrototypeRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamage gadgetRange)
		build: [ :damage :range | 
			CGTGIncineratorPrototypeRule new
				weaponDamage: damage gadgetRange: range;
				yourself ])
		linking: #(turretIncinerator chainCombustion heatstroke)
			configure: [ :rule :turret :chest :backpack | 
				rule
					incinerator: turret
					chainCombustion: chest
					heatstroke: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGOrtizExuro >> ortizExuro [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Ortiz: Exuro'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 0.20
						to: #burnDuration
						group: #burnBonusGroup.
					CGSetStatSpec
						groupBonus: 0.15
						to: #gadgetHealth
						group: #gadgetDurabilityGroup};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.40
						to: #burnDamage
						group: #burnBonusGroup};
		bonusAt: 4 talents: #(ortizIncineratorTurretPrototype);
		upgrade: #chainCombustion
			forType: #chest
			atPieces: 4;
		upgrade: #heatstroke
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGOrtizExuro >> ortizIncineratorTurretPrototype [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Ortiz Incinerator Turret Prototype';
		comment: 'Your deployed Incinerator Turret rotates through 360 degrees. You are immune to its fire. It detonates when disabled.';
		scope: 'Four Ortiz: Exuro pieces';
		addGameplayRule: #incineratorPrototypeRule;
		yourself
]
