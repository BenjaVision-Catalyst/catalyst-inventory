Class {
	#name : 'CGTGConcentratedCompany',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-ConcentratedCompany',
	#package : 'BVC-Gear-ThatGame-Classified-ConcentratedCompany'
}

{ #category : 'catalog building' }
CGTGConcentratedCompany >> allForOne [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'All for One';
		comment: 'With four Concentrated Company pieces and the set''s chest equipped, Camaraderie can mark up to eight enemies in PvE or four in PvP.';
		scope: 'Concentrated Company chest';
		yourself
]

{ #category : 'catalog building' }
CGTGConcentratedCompany >> camaraderie [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Camaraderie';
		comment: 'Shooting an enemy marks them for ten seconds in PvE or eight in PvP. When a marked enemy dies, gain one stack per confirmed allied actor or gadget that contributed to the defeat. In PvE, up to 35 stacks each grant 3% Weapon Damage and 3% Critical Hit Damage. One stack decays every ten seconds and up to four enemies can be marked. In PvP, up to six stacks each grant 4% Weapon Damage and 5% Critical Hit Damage. One stack decays every eight seconds and up to two enemies can be marked.';
		scope: 'Four Concentrated Company pieces';
		addGameplayRule: #camaraderieRule;
		yourself
]

{ #category : 'catalog building' }
CGTGConcentratedCompany >> camaraderieRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup criticalHitDamage)
		build: [ :damage :group :critical | 
			CGTGCamaraderieRule new
				weaponDamage: damage
					group: group
					criticalHitDamage: critical;
				yourself ])
		linking: #(allForOne oneForAll)
			configure: [ :rule :chest :backpack | rule chestTalent: chest backpackTalent: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGConcentratedCompany >> concentratedCompany [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Concentrated Company'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 0.10
						to: #weaponDamage
						group: #weaponDamageGroup};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.30 to: #weaponHandling};
		bonusAt: 4 talents: #(camaraderie);
		upgrade: #allForOne
			forType: #chest
			atPieces: 4;
		upgrade: #oneForAll
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGConcentratedCompany >> oneForAll [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'One for All';
		comment: 'With four Concentrated Company pieces and the set''s backpack equipped, Camaraderie grants 6% Weapon Damage per stack in both PvE and PvP.';
		scope: 'Concentrated Company backpack';
		yourself
]
