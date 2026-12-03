Class {
	#name : 'CGTGEdelweiss',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named vests' }
CGTGEdelweiss >> benefactor [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Benefactor'
			brand: #edelweiss
			talent: #perfectEmpathicResolve.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'brand sets' }
CGTGEdelweiss >> edelweiss [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Edelweiss GPz'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.18
						to: #gadgetRepair
						group: #gadgetBonusGroup};
		bonusAt: 2 with: {CGSetStatSpec flat: 0.2 to: #gadgetHaste};
		bonusAt: 3 with: (self gadgetEfficiency: 0.08);
		yourself
]

{ #category : 'named backpacks' }
CGTGEdelweiss >> mommaBadger [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Momma Badger'
			brand: #edelweiss
			talent: #perfectSafeguard.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'talents' }
CGTGEdelweiss >> perfectEmpathicResolve [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Empathic Resolve';
		comment: 'Repairing an ally increases their Total Weapon Damage and Gadget Damage by 3–20% in PvE or 3–15% in PvP. Repairing yourself gives 1–15% in PvE or 1–10% in PvP. Gadget Tier sets the bonus. It lasts 10 seconds in PvE or 7 seconds in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectEmpathicResolveRule;
		relatedTo: #empathicResolve;
		yourself
]

{ #category : 'talent rules' }
CGTGEdelweiss >> perfectEmpathicResolveRule [
	<gameplayRuleSpec>
	^ CGTGTeamSupportTalents new
		empathicPve: #(10 #(0.01 0.15) #(0.03 0.20))
		pvp: #(7 #(0.01 0.10) #(0.03 0.15))
]

{ #category : 'talents' }
CGTGEdelweiss >> perfectSafeguard [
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
CGTGEdelweiss >> perfectSafeguardRule [
	<gameplayRuleSpec>
	^ CGTGBackpackArmorTalents new safeguardBonus: 1.60
]
