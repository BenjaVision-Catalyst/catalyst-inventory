"
Declares chest talents driven by confirmed weapon, gadget and armor events.
"
Class {
	#name : 'CGTGTriggeredChestTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talents' }
CGTGTriggeredChestTalents >> focus [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Focus';
		comment: 'While aiming through a scope of at least 8×, each full second increases Total Weapon Damage by 5% in PvE or 7% in PvP, up to 50%.';
		scope: 'Equipped chest';
		addGameplayRule: #focusRule;
		yourself
]

{ #category : 'talent rules' }
CGTGTriggeredChestTalents >> focusPveRate: pveRate pvpRate: pvpRate cap: aCap [
	^ CGGameplayRuleSpec
		references: #(weaponDamage totalWeaponDamageGroup)
		build: [ :damage :group | 
			CGTGFocusRule new
				weaponDamage: damage
					group: group
					pveRate: pveRate
					pvpRate: pvpRate
					cap: aCap;
				yourself ]
]

{ #category : 'talent rules' }
CGTGTriggeredChestTalents >> focusRule [
	<gameplayRuleSpec>
	^ self
		focusPveRate: 0.05
		pvpRate: 0.07
		cap: 0.50
]

{ #category : 'talents' }
CGTGTriggeredChestTalents >> skilled [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Skilled';
		comment: 'Gadget defeats have a 25% chance in PvE or 20% in PvP to reset gadget cooldowns. With none cooling, the successful roll is saved for the next cooldown.';
		scope: 'Equipped chest';
		addGameplayRule: #skilledRule;
		yourself
]

{ #category : 'talent rules' }
CGTGTriggeredChestTalents >> skilledRule [
	<gameplayRuleDefinition>
	^ CGTGSkilledRule new
		pveChance: 0.25 pvpChance: 0.20;
		yourself
]

{ #category : 'talents' }
CGTGTriggeredChestTalents >> spark [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Spark';
		comment: 'Damaging an enemy with a gadget increases Total Weapon Damage by 15% for 15 seconds in PvE or 14% for 8 seconds in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #sparkRule;
		yourself
]

{ #category : 'talent rules' }
CGTGTriggeredChestTalents >> sparkPve: pveProfile pvp: pvpProfile [
	^ CGGameplayRuleSpec
		references: #(weaponDamage totalWeaponDamageGroup)
		build: [ :damage :group | 
			CGTGSparkRule new
				weaponDamage: damage
					group: group
					pve: pveProfile
					pvp: pvpProfile;
				yourself ]
]

{ #category : 'talent rules' }
CGTGTriggeredChestTalents >> sparkRule [
	<gameplayRuleSpec>
	^ self sparkPve: #(0.15 15) pvp: #(0.14 8)
]

{ #category : 'talents' }
CGTGTriggeredChestTalents >> tagTeam [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Tag Team';
		comment: 'Marks the last enemy you damage with a gadget. Hitting the marked enemy with a weapon consumes the mark and reduces active gadget cooldowns by 6 seconds. The talent has a 4-second cooldown.';
		scope: 'Equipped chest';
		addGameplayRule: #tagTeamRule;
		yourself
]

{ #category : 'talent rules' }
CGTGTriggeredChestTalents >> tagTeamRule [
	<gameplayRuleDefinition>
	^ CGTGTagTeamRule new
]

{ #category : 'talents' }
CGTGTriggeredChestTalents >> trauma [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Trauma';
		comment: 'Head hits apply Blind. Chest hits apply Bleed. Each effect has a separate 30-second cooldown in PvE or 35-second cooldown in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #traumaRule;
		yourself
]

{ #category : 'talent rules' }
CGTGTriggeredChestTalents >> traumaRule [
	<gameplayRuleDefinition>
	^ CGTGTraumaRule new
		pve: 30 pvp: 35;
		yourself
]

{ #category : 'talents' }
CGTGTriggeredChestTalents >> unbreakable [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Unbreakable';
		comment: 'When your armor is depleted, repair 95% of maximum armor with a 60-second cooldown in PvE, or 20% with a 30-second cooldown in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #unbreakableRule;
		yourself
]

{ #category : 'talent rules' }
CGTGTriggeredChestTalents >> unbreakableRule [
	<gameplayRuleDefinition>
	^ CGTGUnbreakableRule new
		pve: #(0.95 60) pvp: #(0.20 30);
		yourself
]
