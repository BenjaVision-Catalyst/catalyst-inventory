Class {
	#name : 'CGTGUmbraInitiative',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-UmbraInitiative',
	#package : 'BVC-Gear-ThatGame-Classified-UmbraInitiative'
}

{ #category : 'catalog building' }
CGTGUmbraInitiative >> fromTheShadows [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'From the Shadows';
		comment: 'Raises the weapon-stack cap from 50 to 100 and increases the in-cover weapon-stack gain from ten to twenty per second.';
		scope: 'Umbra Initiative chest';
		yourself
]

{ #category : 'catalog building' }
CGTGUmbraInitiative >> fromTheShadowsIntoTheLight [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'From the Shadows Into the Light';
		comment: 'Out of cover in combat, gain ten armor stacks per second up to 50. In cover, spend ten armor stacks per second, restoring 0.8% armor per stack in PvE or 0.4% in PvP. In cover, also gain ten weapon stacks per second up to 50. Out of cover in PvE each weapon stack adds 1.2% Critical Hit Damage and 0.4% Rate of Fire. PvP uses 0.5% and 0.2%. Weapon stacks decay out of cover at two per second, or one while sprinting, in PvE. PvP decay is ten or five while sprinting.';
		scope: 'Four Umbra Initiative pieces';
		addGameplayRule: #umbraRule;
		yourself
]

{ #category : 'catalog building' }
CGTGUmbraInitiative >> intoTheLight [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Into the Light';
		comment: 'Raises the armor-stack cap from 50 to 100 and increases armor-stack gain from ten to twenty per second while in combat outside cover.';
		scope: 'Umbra Initiative backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGUmbraInitiative >> umbraInitiative [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Umbra Initiative'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 2 with: {CGSetStatSpec flat: 0.15 to: #criticalHitChance};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.30 to: #reloadSpeed};
		bonusAt: 4 talents: #(fromTheShadowsIntoTheLight);
		upgrade: #fromTheShadows
			forType: #chest
			atPieces: 4;
		upgrade: #intoTheLight
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGUmbraInitiative >> umbraRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(criticalHitDamage rateOfFire weaponTalentGroup)
		build: [ :critical :rate :group | 
			CGTGUmbraRule new
				criticalHitDamage: critical
					rateOfFire: rate
					group: group;
				yourself ])
		linking: #(fromTheShadows intoTheLight)
			configure: [ :rule :chest :backpack | rule fromTheShadows: chest intoTheLight: backpack ];
		yourself
]
