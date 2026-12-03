"
Declares Standard and Perfect backpack talents for damage and gadget repair.
"
Class {
	#name : 'CGTGBackpackDamageTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talents' }
CGTGBackpackDamageTalents >> combinedArms [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Combined Arms';
		comment: 'Hitting an enemy with a weapon increases Total Gadget Damage by 25% for 3 seconds in PvE or 12% for 4 seconds in PvP.';
		scope: 'Equipped backpack';
		addGameplayRule: #combinedArmsRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackDamageTalents >> combinedArmsRule [
	<gameplayRuleSpec>
	^ self
		gadgetDamageFor: CGTGWeaponHitGearBonusRule
		pve: #(0.25 3)
		pvp: #(0.12 4)
]

{ #category : 'talent rules' }
CGTGBackpackDamageTalents >> gadgetDamageAndRepairPve: pveProfile pvp: pvpProfile [
	^ CGGameplayRuleSpec
		references: #(gadgetDamage totalGadgetDamageGroup gadgetRepair totalGadgetRepairGroup)
		build: [ :damage :damageGroup :repair :repairGroup | 
			CGTGStatusGearBonusRule new
				attributes: {damage.
							repair}
					groups: {damageGroup.
							repairGroup}
					pve: pveProfile
					pvp: pvpProfile;
				yourself ]
]

{ #category : 'talent rules' }
CGTGBackpackDamageTalents >> gadgetDamageFor: aRuleClass pve: pveProfile pvp: pvpProfile [
	^ CGGameplayRuleSpec
		references: #(gadgetDamage totalGadgetDamageGroup)
		build: [ :damage :group | 
			aRuleClass new
				attributes: {damage}
					groups: {group}
					pve: pveProfile
					pvp: pvpProfile;
				yourself ]
]

{ #category : 'talents' }
CGTGBackpackDamageTalents >> shockAndAwe [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Shock and Awe';
		comment: 'Applying a status effect to an enemy increases Total Gadget Damage and Total Gadget Repair by 20% for 20 seconds in PvE or 8% for 15 seconds in PvP.';
		scope: 'Equipped backpack';
		addGameplayRule: #shockAndAweRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackDamageTalents >> shockAndAweRule [
	<gameplayRuleSpec>
	^ self gadgetDamageAndRepairPve: #(0.20 20) pvp: #(0.08 15)
]

{ #category : 'talent rules' }
CGTGBackpackDamageTalents >> statusWeaponDamageFor: seconds [
	| profile |
	profile := {0.18.
			seconds}.
	^ CGGameplayRuleSpec
		references: #(weaponDamage totalWeaponDamageGroup)
		build: [ :damage :group | 
			CGTGStatusGearBonusRule new
				attributes: {damage}
					groups: {group}
					pve: profile
					pvp: profile;
				yourself ]
]

{ #category : 'talents' }
CGTGBackpackDamageTalents >> techSupport [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Tech Support';
		comment: 'Defeating an enemy with a gadget increases Total Gadget Damage by 25% for 25 seconds in PvE or 12% for 8 seconds in PvP.';
		scope: 'Equipped backpack';
		addGameplayRule: #techSupportRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackDamageTalents >> techSupportRule [
	<gameplayRuleSpec>
	^ self
		gadgetDamageFor: CGTGGadgetDefeatGearBonusRule
		pve: #(0.25 25)
		pvp: #(0.12 8)
]

{ #category : 'talents' }
CGTGBackpackDamageTalents >> vigilance [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Vigilance';
		comment: 'Increases Total Weapon Damage by 25%. Taking damage disables the bonus for 4 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #vigilanceRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackDamageTalents >> vigilanceRule [
	<gameplayRuleSpec>
	^ self vigilanceSuppressedFor: 4
]

{ #category : 'talent rules' }
CGTGBackpackDamageTalents >> vigilanceSuppressedFor: seconds [
	^ CGGameplayRuleSpec
		references: #(weaponDamage totalWeaponDamageGroup)
		build: [ :damage :group | 
			CGTGVigilanceRule new
				damage: damage
					group: group
					suppressionSeconds: seconds;
				yourself ]
]

{ #category : 'talents' }
CGTGBackpackDamageTalents >> wicked [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Wicked';
		comment: 'Applying a status effect to an enemy increases Total Weapon Damage by 18% for 20 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #wickedRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackDamageTalents >> wickedRule [
	<gameplayRuleSpec>
	^ self statusWeaponDamageFor: 20
]
