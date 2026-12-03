"
Declares the chest talents that share bonuses with teammates.
"
Class {
	#name : 'CGTGTeamSupportTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'attributes' }
CGTGTeamSupportTalents >> bonusArmour [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Bonus Armour';
		unit: #points;
		yourself
]

{ #category : 'stat calculations' }
CGTGTeamSupportTalents >> bonusArmourStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #bonusArmour
		groups: #()
		caps: #()
]

{ #category : 'talent rules' }
CGTGTeamSupportTalents >> empathicPve: pveProfile pvp: pvpProfile [
	^ self
		teamDamageRule: CGTGEmpathicResolveRule
		pve: pveProfile
		pvp: pvpProfile
]

{ #category : 'talents' }
CGTGTeamSupportTalents >> empathicResolve [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Empathic Resolve';
		comment: 'Repairing an ally increases their Total Weapon Damage and Gadget Damage by 3–15% in PvE or 3–12% in PvP. Repairing yourself gives 1–7% in either mode. Gadget Tier sets the bonus. It lasts 20 seconds in PvE or 7 seconds in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #empathicResolveRule;
		yourself
]

{ #category : 'talent rules' }
CGTGTeamSupportTalents >> empathicResolveRule [
	<gameplayRuleSpec>
	^ self
		empathicPve: #(20 #(0.01 0.07) #(0.03 0.15))
		pvp: #(7 #(0.01 0.07) #(0.03 0.12))
]

{ #category : 'talents' }
CGTGTeamSupportTalents >> overwatch [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Overwatch';
		comment: 'After 10 seconds in cover in PvE or 8 seconds in PvP, you and your allies gain 12% or 14% Total Weapon Damage and Gadget Damage respectively. The bonus lasts while you stay in cover or move directly between cover positions.';
		scope: 'Equipped chest';
		addGameplayRule: #overwatchRule;
		yourself
]

{ #category : 'talent rules' }
CGTGTeamSupportTalents >> overwatchPve: pveProfile pvp: pvpProfile [
	^ self
		teamDamageRule: CGTGOverwatchRule
		pve: pveProfile
		pvp: pvpProfile
]

{ #category : 'talent rules' }
CGTGTeamSupportTalents >> overwatchRule [
	<gameplayRuleSpec>
	^ self overwatchPve: #(10 0.12) pvp: #(8 0.14)
]

{ #category : 'talents' }
CGTGTeamSupportTalents >> protectedReload [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Protected Reload';
		comment: 'Gain bonus armor equal to 20% of your maximum armor while reloading in PvE or 10% in PvP. Each other ally gains up to 18% or 12% respectively while they reload, based on the number of armor cores you have equipped.';
		scope: 'Equipped chest';
		addGameplayRule: #protectedReloadRule;
		yourself
]

{ #category : 'talent rules' }
CGTGTeamSupportTalents >> protectedReloadPve: pveProfile pvp: pvpProfile [
	^ CGGameplayRuleSpec
		references: #(armour bonusArmour)
		build: [ :armour :bonus | 
			CGTGProtectedReloadRule new
				armour: armour
					bonusArmour: bonus
					pve: pveProfile
					pvp: pvpProfile;
				yourself ]
]

{ #category : 'talent rules' }
CGTGTeamSupportTalents >> protectedReloadRule [
	<gameplayRuleSpec>
	^ self protectedReloadPve: #(0.20 0.18) pvp: #(0.10 0.12)
]

{ #category : 'talent rules' }
CGTGTeamSupportTalents >> teamDamageRule: aClass pve: pveProfile pvp: pvpProfile [
	^ CGGameplayRuleSpec
		references: #(weaponDamage totalWeaponDamageGroup gadgetDamage totalGadgetDamageGroup)
		build: [ :weapon :weaponGroup :gadget :gadgetGroup | 
			aClass new
				weaponDamage: weapon
					group: weaponGroup
					gadgetDamage: gadget
					group: gadgetGroup;
				pve: pveProfile pvp: pvpProfile;
				yourself ]
]

{ #category : 'calculation groups' }
CGTGTeamSupportTalents >> totalGadgetDamageGroup [
	<calculationGroupDefinition>
	^ CGCalculationGroup new
		label: 'Total Gadget Damage';
		yourself
]
