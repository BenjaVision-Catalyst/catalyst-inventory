"
Authors the backpack talents that repair armor or grant bonus armor.
"
Class {
	#name : 'CGTGBackpackArmorTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGBackpackArmorTalents >> adrenalineRush [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Adrenaline Rush';
		comment: 'An enemy within 10 metres grants 20% of your maximum armor as bonus armor in PvE, up to 3 stacks. Each stack lasts 5 seconds and each enemy has a 5-second cooldown. In PvP, the range is 8 metres, the grant is 6%, the cap is 2 stacks, and each duration and cooldown is 4 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #adrenalineRushRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> adrenalineRushRule [
	<gameplayRuleSpec>
	^ self
		armorRule: CGTGAdrenalineRushRule
		pve: #(0.20 5 3 10)
		pvp: #(0.06 4 2 8)
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> armorRule: aRuleClass pve: aPveProfile pvp: aPvpProfile [
	^ CGGameplayRuleSpec
		references: #()
		build: [ aRuleClass new
				pve: aPveProfile pvp: aPvpProfile;
				yourself ]
]

{ #category : 'talents' }
CGTGBackpackArmorTalents >> bloodsucker [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Bloodsucker';
		comment: 'Each enemy defeat grants 10% of maximum armor as bonus armor in PvE, up to 10 stacks. In PvP it grants 15% per defeat, up to 2 stacks. Each defeat refreshes the stacks’ shared 10-second duration.';
		scope: 'Equipped backpack';
		addGameplayRule: #bloodsuckerRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> bloodsuckerRule [
	<gameplayRuleSpec>
	^ self
		armorRule: CGTGBloodsuckerRule
		pve: #(0.10 10 10)
		pvp: #(0.15 10 2)
]

{ #category : 'talents' }
CGTGBackpackArmorTalents >> clutch [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Clutch';
		comment: 'In PvE, critical hits repair 2.5% of missing armor while below 15% armor. After a defeat, critical hits can repair at any armor level for 4 seconds plus 1 second per Weapon Damage core, up to 10 seconds. In PvP, critical hits repair 4% of missing armor below 15% armor or for 8 seconds after a defeat.';
		scope: 'Equipped backpack';
		addGameplayRule: #clutchRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> clutchPve: pveProfile pvp: pvpProfile [
	^ CGGameplayRuleSpec
		references: #(weaponDamageBonus)
		build: [ :redCore | 
			CGTGClutchRule new
				weaponDamageCore: redCore
					pve: pveProfile
					pvp: pvpProfile;
				yourself ]
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> clutchRule [
	<gameplayRuleSpec>
	^ self clutchPve: #(15 0.025 4) pvp: #(15 0.04 8)
]

{ #category : 'talents' }
CGTGBackpackArmorTalents >> galvanize [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Galvanize';
		comment: 'Applying Blind, Ensnare, Confuse, or Shock to an enemy grants you and allies within 20 metres of that enemy bonus armor equal to 40% of your maximum armor for 10 seconds in PvE. In PvP, the grant is 25% within 8 metres for 3 seconds, with a 3-second cooldown.';
		scope: 'Equipped backpack';
		addGameplayRule: #galvanizeRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> galvanizeRule [
	<gameplayRuleSpec>
	^ self
		armorRule: CGTGGalvanizeRule
		pve: #(0.40 10 0 20)
		pvp: #(0.25 3 3 8)
]

{ #category : 'talents' }
CGTGBackpackArmorTalents >> leadership [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Leadership';
		comment: 'Completing a cover-to-cover move grants you and all allies bonus armor equal to 15% of your maximum armor in PvE or 8% in PvP. The grant doubles if you finish within 10 metres of an enemy. The grant and cooldown each last 10 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #leadershipRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> leadershipRule [
	<gameplayRuleSpec>
	^ self
		armorRule: CGTGLeadershipRule
		pve: #(0.15 10 10 2)
		pvp: #(0.08 10 10 2)
]

{ #category : 'talents' }
CGTGBackpackArmorTalents >> perfectAdrenalineRush [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Adrenaline Rush';
		comment: 'An enemy within 10 metres grants 23% of your maximum armor as bonus armor in PvE, up to 3 stacks. Each stack lasts 5 seconds and each enemy has a 5-second cooldown. In PvP, the range is 10 metres, the grant is 10%, the cap is 2 stacks, and each duration and cooldown is 4 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectAdrenalineRushRule;
		relatedTo: #adrenalineRush;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> perfectAdrenalineRushRule [
	<gameplayRuleSpec>
	^ self
		armorRule: CGTGAdrenalineRushRule
		pve: #(0.23 5 3 10)
		pvp: #(0.10 4 2 10)
]

{ #category : 'talents' }
CGTGBackpackArmorTalents >> perfectBloodsucker [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Bloodsucker';
		comment: 'Each enemy defeat grants 12% of maximum armor as bonus armor in PvE, up to 10 stacks. In PvP it grants 25% per defeat, up to 2 stacks. Each defeat refreshes the stacks’ shared 10-second duration.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectBloodsuckerRule;
		relatedTo: #bloodsucker;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> perfectBloodsuckerRule [
	<gameplayRuleSpec>
	^ self
		armorRule: CGTGBloodsuckerRule
		pve: #(0.12 10 10)
		pvp: #(0.25 10 2)
]

{ #category : 'talents' }
CGTGBackpackArmorTalents >> perfectClutch [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Clutch';
		comment: 'In PvE, critical hits repair 2.5% of missing armor while below 20% armor. After a defeat, critical hits can repair at any armor level for 4 seconds plus 1 second per Weapon Damage core, up to 10 seconds. In PvP, critical hits repair 4% of missing armor below 25% armor or for 6 seconds after a defeat.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectClutchRule;
		relatedTo: #clutch;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> perfectClutchRule [
	<gameplayRuleSpec>
	^ self clutchPve: #(20 0.025 4) pvp: #(25 0.04 6)
]

{ #category : 'talents' }
CGTGBackpackArmorTalents >> perfectGalvanize [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Galvanize';
		comment: 'Applying Blind, Ensnare, Confuse, or Shock to an enemy grants you and allies within 30 metres of that enemy bonus armor equal to 50% of your maximum armor for 10 seconds in PvE. In PvP, the grant is 30% within 14 metres for 3 seconds, with a 3-second cooldown.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectGalvanizeRule;
		relatedTo: #galvanize;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> perfectGalvanizeRule [
	<gameplayRuleSpec>
	^ self
		armorRule: CGTGGalvanizeRule
		pve: #(0.50 10 0 30)
		pvp: #(0.30 3 3 14)
]

{ #category : 'talents' }
CGTGBackpackArmorTalents >> perfectLeadership [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Leadership';
		comment: 'Completing a cover-to-cover move grants you and all allies bonus armor equal to 20% of your maximum armor in PvE or 8% in PvP. The grant triples if you finish within 10 metres of an enemy. The grant and cooldown each last 10 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectLeadershipRule;
		relatedTo: #leadership;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> perfectLeadershipRule [
	<gameplayRuleSpec>
	^ self
		armorRule: CGTGLeadershipRule
		pve: #(0.20 10 10 3)
		pvp: #(0.08 10 10 3)
]

{ #category : 'talents' }
CGTGBackpackArmorTalents >> perfectSafeguard [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Safeguard';
		comment: 'Increases Total Gadget Repair by 160% while your regular armor is full.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectSafeguardRule;
		relatedTo: #safeguard;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> perfectSafeguardRule [
	<gameplayRuleSpec>
	^ self safeguardBonus: 1.60
]

{ #category : 'talents' }
CGTGBackpackArmorTalents >> protector [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Protector';
		comment: 'When your deployed Shield takes damage, gain bonus armor equal to 5% of your maximum armor. Allies gain 15% of your maximum armor. The grant and cooldown each last 3 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #protectorRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> protectorRule [
	<gameplayRuleSpec>
	^ self
		armorRule: CGTGProtectorRule
		pve: #(0.05 3 3 0.15)
		pvp: #(0.05 3 3 0.15)
]

{ #category : 'talents' }
CGTGBackpackArmorTalents >> safeguard [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Safeguard';
		comment: 'Increases Total Gadget Repair by 130% while your regular armor is full.';
		scope: 'Equipped backpack';
		addGameplayRule: #safeguardRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> safeguardBonus: fraction [
	^ CGGameplayRuleSpec
		references: #(gadgetRepair totalGadgetRepairGroup)
		build: [ :repair :group | 
			CGTGSafeguardRule new
				repair: repair
					group: group
					bonus: fraction;
				yourself ]
]

{ #category : 'talent rules' }
CGTGBackpackArmorTalents >> safeguardRule [
	<gameplayRuleSpec>
	^ self safeguardBonus: 1.30
]
