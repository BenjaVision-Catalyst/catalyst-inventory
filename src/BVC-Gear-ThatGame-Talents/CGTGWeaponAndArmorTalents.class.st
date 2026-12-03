"
Declares chest talents triggered by weapon actions and wearer armor.
"
Class {
	#name : 'CGTGWeaponAndArmorTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talents' }
CGTGWeaponAndArmorTalents >> entrench [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Entrench';
		comment: 'Below 30% armor in PvE, headshots from cover repair 20% of maximum armor with a 2-second cooldown. Below 40% armor in PvP, they repair 20% with a 3-second cooldown.';
		scope: 'Equipped chest';
		addGameplayRule: #entrenchRule;
		yourself
]

{ #category : 'talent rules' }
CGTGWeaponAndArmorTalents >> entrenchRule [
	<gameplayRuleDefinition>
	^ CGTGEntrenchRule new
		pve: {3 / 10.
					0.20.
					2}
			pvp: {2 / 5.
					0.20.
					3};
		yourself
]

{ #category : 'talents' }
CGTGWeaponAndArmorTalents >> headhunter [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Headhunter';
		comment: 'After a headshot defeat, the next hit gains 125% of the killing blow’s damage within 30 seconds in PvE, or 30% within 8 seconds in PvP. The bonus is capped at 800% of Weapon Damage in PvE and 300% in PvP, rising to 1250% and 450% respectively above 150% Headshot Damage.';
		scope: 'Equipped chest';
		addGameplayRule: #headhunterRule;
		yourself
]

{ #category : 'talent rules' }
CGTGWeaponAndArmorTalents >> headhunterPveFraction: aPvEFraction pvpFraction: aPvPFraction [
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGHeadhunterRule new
				weaponDamage: damage
					pveFraction: aPvEFraction
					pvpFraction: aPvPFraction;
				yourself ]
]

{ #category : 'talent rules' }
CGTGWeaponAndArmorTalents >> headhunterRule [
	<gameplayRuleSpec>
	^ self headhunterPveFraction: 1.25 pvpFraction: 0.30
]

{ #category : 'talents' }
CGTGWeaponAndArmorTalents >> intimidate [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Intimidate';
		comment: 'While you have bonus armor, gain three stacks per full second up to nine stacks. Against enemies within 10 metres, stack a 4% Weapon Damage multiplier in PvE or a 2% multiplier in PvP. Lose all stacks when your bonus armor is gone.';
		scope: 'Equipped chest';
		addGameplayRule: #intimidateRule;
		yourself
]

{ #category : 'talent rules' }
CGTGWeaponAndArmorTalents >> intimidatePveCap: aPvECap pvpCap: aPvPCap [
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGIntimidateRule new
				weaponDamage: damage
					pveCap: aPvECap
					pvpCap: aPvPCap;
				yourself ]
]

{ #category : 'talent rules' }
CGTGWeaponAndArmorTalents >> intimidateRule [
	<gameplayRuleSpec>
	^ self intimidatePveCap: 9 pvpCap: 9
]

{ #category : 'talents' }
CGTGWeaponAndArmorTalents >> reassigned [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Reassigned';
		comment: 'An enemy defeat grants one random special-ammo round for your sidearm in PvE or two rounds in PvP. Cooldown is 15 seconds in PvE or 8 seconds in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #reassignedRule;
		yourself
]

{ #category : 'talent rules' }
CGTGWeaponAndArmorTalents >> reassignedRule [
	<gameplayRuleDefinition>
	^ CGTGReassignedRule new
]

{ #category : 'talents' }
CGTGWeaponAndArmorTalents >> vanguard [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Vanguard';
		comment: 'Deploying a Shield makes it invulnerable for 5 seconds and grants other allies 45% of your maximum armor as bonus armor for 20 seconds in PvE, with a 25-second cooldown. In PvP, the Shield is invulnerable for 3 seconds and the allies gain 30% for 5 seconds, with a 30-second cooldown.';
		scope: 'Equipped chest';
		addGameplayRule: #vanguardRule;
		yourself
]

{ #category : 'talent rules' }
CGTGWeaponAndArmorTalents >> vanguardRule [
	<gameplayRuleDefinition>
	^ CGTGVanguardRule new
		pve: #(5 0.45 20 25) pvp: #(3 0.30 5 30);
		yourself
]
