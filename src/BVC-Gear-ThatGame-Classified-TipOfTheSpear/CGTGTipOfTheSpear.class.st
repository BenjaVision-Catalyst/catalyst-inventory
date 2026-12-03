Class {
	#name : 'CGTGTipOfTheSpear',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-TipOfTheSpear',
	#package : 'BVC-Gear-ThatGame-Classified-TipOfTheSpear'
}

{ #category : 'catalog definitions' }
CGTGTipOfTheSpear >> aggressiveRecon [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Aggressive Recon';
		comment: 'In PvE, a signature weapon kill amplifies its damage by 15% for 10 seconds and increases its next reload speed by 25%. The bonuses do not stack. Regenerates signature ammunition every 60 seconds. In PvP, own grenade damage grants 15% Total Weapon Damage for 10 seconds and one grenade is generated every 60 seconds.';
		scope: 'Four Tip of the Spear pieces';
		addGameplayRule: #aggressiveReconRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTipOfTheSpear >> aggressiveReconRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamage totalWeaponDamageGroup reloadSpeed)
		build: [ :damage :group :reload | 
			CGTGAggressiveReconRule new
				weaponDamage: damage
					group: group
					reloadSpeed: reload;
				yourself ])
		linking: #(specializedDestruction signatureMoves)
			configure: [ :rule :chest :backpack | rule specializedDestruction: chest signatureMoves: backpack ];
		yourself
]

{ #category : 'catalog definitions' }
CGTGTipOfTheSpear >> signatureMoves [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Signature Moves';
		comment: 'After fully depleting a signature weapon''s ammunition, gain 50% Total Weapon Damage for 15 seconds. Doubles the signature ammunition from Aggressive Recon in PvE.';
		scope: 'Four Tip of the Spear pieces including the backpack';
		yourself
]

{ #category : 'catalog definitions' }
CGTGTipOfTheSpear >> specializedDestruction [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Specialized Destruction';
		comment: 'Raises Aggressive Recon''s signature weapon damage amplification to 30% and generates an additional signature ammunition grant every third signature weapon kill in PvE.';
		scope: 'Four Tip of the Spear pieces including the chest';
		yourself
]

{ #category : 'catalog definitions' }
CGTGTipOfTheSpear >> tipOfTheSpear [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Tip of the Spear'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 2
			pve: {(CGSetStatSpec
						groupBonus: 0.20
						to: #weaponDamage
						group: #weaponDamageGroup)
						sourceType: #signatureWeapon;
						yourself}
			pvp: #();
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.10
						to: #weaponDamage
						group: #weaponDamageGroup};
		bonusAt: 4 talents: #(aggressiveRecon);
		upgrade: #specializedDestruction
			forType: #chest
			atPieces: 4;
		upgrade: #signatureMoves
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]
