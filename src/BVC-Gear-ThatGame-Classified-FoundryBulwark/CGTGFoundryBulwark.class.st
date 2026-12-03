Class {
	#name : 'CGTGFoundryBulwark',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-FoundryBulwark',
	#package : 'BVC-Gear-ThatGame-Classified-FoundryBulwark'
}

{ #category : 'catalog building' }
CGTGFoundryBulwark >> foundryBulwark [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Foundry Bulwark'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 2
			pve: {CGSetStatSpec
						groupBonus: 0.10
						to: #armour
						group: #totalArmourGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.14
						to: #armour
						group: #totalArmourGroup};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.01 to: #armourRegenerationRate.
					self shieldHealthBonus: 0.50}
			pvp: {CGSetStatSpec flat: 0.005 to: #armourRegenerationRate.
					self shieldHealthBonus: 0.40};
		bonusAt: 4 talents: #(makeshiftRepairs);
		upgrade: #processRefinery
			forType: #chest
			atPieces: 4;
		upgrade: #improvedMaterials
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGFoundryBulwark >> improvedMaterials [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Improved Materials';
		comment: 'With four Foundry Bulwark pieces and the set''s backpack equipped, Makeshift Repairs restores 35% of damage taken in PvE or 40% in PvP.';
		scope: 'Foundry Bulwark backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGFoundryBulwark >> makeshiftRepairs [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Makeshift Repairs';
		comment: 'When you or your Shield take damage, both receive repair based on the damage taken. In PvE the repair is 25% over ten seconds. In PvP it is 30% over 12 seconds.';
		scope: 'Four Foundry Bulwark pieces';
		addGameplayRule: #makeshiftRepairsRule;
		yourself
]

{ #category : 'catalog building' }
CGTGFoundryBulwark >> makeshiftRepairsRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec references: #() build: [ CGTGMakeshiftRepairsRule new ])
		linking: #(processRefinery improvedMaterials)
			configure: [ :rule :chest :backpack | rule chestTalent: chest backpackTalent: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGFoundryBulwark >> processRefinery [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Process Refinery';
		comment: 'With four Foundry Bulwark pieces and the set''s chest equipped, Makeshift Repairs completes in five seconds in PvE or eight seconds in PvP.';
		scope: 'Foundry Bulwark chest';
		yourself
]

{ #category : 'catalog building' }
CGTGFoundryBulwark >> shieldHealthBonus: fraction [
	^ (CGSetStatSpec
		groupBonus: fraction
		to: #gadgetHealth
		group: #gadgetDurabilityGroup)
		sourceType: #shield;
		yourself
]
