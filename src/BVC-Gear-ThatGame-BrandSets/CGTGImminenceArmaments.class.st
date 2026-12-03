Class {
	#name : 'CGTGImminenceArmaments',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named backpacks' }
CGTGImminenceArmaments >> capn [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Cap''n'
			brand: #imminenceArmaments
			talent: #perfectLeadership.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named gear' }
CGTGImminenceArmaments >> cloak [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Cloak'
			type: #kneepads
			brand: #imminenceArmaments.
	self addPresetWeaponDamageCoreTo: piece.
	piece addPresetMinor: #reducedThreat magnitude: 0.5.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableReducedThreatRule.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'brand sets' }
CGTGImminenceArmaments >> imminenceArmaments [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Imminence Armaments'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.06
						to: #weaponDamage
						group: #weaponDamageGroup};
		bonusAt: 2
			pve: (self weaponDamage: 0.48 for: #pistol)
			pvp: (self weaponDamage: 0.22 for: #pistol);
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.3
						to: #gadgetHealth
						group: #gadgetDurabilityGroup};
		yourself
]

{ #category : 'talents' }
CGTGImminenceArmaments >> perfectLeadership [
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
CGTGImminenceArmaments >> perfectLeadershipRule [
	<gameplayRuleSpec>
	^ CGTGBackpackArmorTalents new
		armorRule: CGTGLeadershipRule
		pve: #(0.20 10 10 3)
		pvp: #(0.08 10 10 3)
]

{ #category : 'equipment contributions' }
CGTGImminenceArmaments >> wearableReducedThreatRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(reducedThreat threat threatGroup)
		build: [ :reduction :threat :group | 
			CGTGThreatReductionRule new
				reduction: reduction
					threat: threat
					group: group;
				yourself ]
]
