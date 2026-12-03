Class {
	#name : 'CGTGFutureInitiative',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-FutureInitiative',
	#package : 'BVC-Gear-ThatGame-Classified-FutureInitiative'
}

{ #category : 'catalogue' }
CGTGFutureInitiative >> advancedCombatTactics [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Advanced Combat Tactics';
		comment: 'With four Future Initiative pieces and the set''s backpack equipped, Ground Control proximity repairs restore 120% of the triggering repair in PvE or 60% in PvP.';
		scope: 'Future Initiative backpack';
		yourself
]

{ #category : 'catalogue' }
CGTGFutureInitiative >> futureInitiative [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Future Initiative'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 0.30
						to: #gadgetRepair
						group: #gadgetBonusGroup};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.30
						to: #gadgetDuration
						group: #gadgetDurabilityGroup.
					CGSetStatSpec flat: 0.15 to: #gadgetHaste};
		bonusAt: 4 talents: #(groundControl);
		upgrade: #tacticalSuperiority
			forType: #chest
			atPieces: 4;
		upgrade: #advancedCombatTactics
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalogue' }
CGTGFutureInitiative >> groundControl [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Ground Control';
		comment: 'At four pieces, increases total Weapon Damage and Gadget Damage for each group member at full regular armour by 15% in PvE or 10% in PvP. When the wearer repairs an ally, repairs the wearer and allies within five metres for 60% of the amount in PvE or 40% in PvP.';
		scope: 'Four Future Initiative pieces';
		addGameplayRule: #groundControlRule;
		yourself
]

{ #category : 'catalogue' }
CGTGFutureInitiative >> groundControlRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamage totalWeaponDamageGroup gadgetDamage totalGadgetDamageGroup)
		build: [ :weapon :weaponGroup :gadget :gadgetGroup | 
			CGTGGroundControlRule new
				weaponDamage: weapon
					group: weaponGroup
					gadgetDamage: gadget
					group: gadgetGroup;
				yourself ])
		linking: #(tacticalSuperiority advancedCombatTactics)
			configure: [ :rule :chest :backpack | rule tacticalSuperiority: chest advancedCombatTactics: backpack ];
		yourself
]

{ #category : 'catalogue' }
CGTGFutureInitiative >> tacticalSuperiority [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Tactical Superiority';
		comment: 'With four Future Initiative pieces and the set''s chest equipped, Ground Control grants 25% total Weapon Damage and Gadget Damage in PvE or 14% in PvP at full armour.';
		scope: 'Future Initiative chest';
		yourself
]
