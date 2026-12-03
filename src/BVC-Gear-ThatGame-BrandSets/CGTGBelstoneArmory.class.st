Class {
	#name : 'CGTGBelstoneArmory',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'brand sets' }
CGTGBelstoneArmory >> belstoneArmory [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Belstone Armory'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 1 with: {CGSetStatSpec flat: 0.01 to: #armourRegenerationRate};
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 1
						to: #threat
						group: #threatGroup};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.36 to: #protectionFromElites}
			pvp: {CGSetStatSpec flat: 0.2 to: #protectionFromElites};
		yourself
]

{ #category : 'named vests' }
CGTGBelstoneArmory >> everydayCarrier [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Everyday Carrier'
			brand: #belstoneArmory
			talent: #perfectlyEfficient.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGBelstoneArmory >> liquidEngineer [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Liquid Engineer'
			brand: #belstoneArmory
			talent: #perfectBloodsucker.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'talents' }
CGTGBelstoneArmory >> perfectBloodsucker [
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
CGTGBelstoneArmory >> perfectBloodsuckerRule [
	<gameplayRuleSpec>
	^ CGTGBackpackArmorTalents new
		armorRule: CGTGBloodsuckerRule
		pve: #(0.12 10 10)
		pvp: #(0.25 10 2)
]

{ #category : 'talents' }
CGTGBelstoneArmory >> perfectlyEfficient [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Efficient';
		comment: 'After this vest has been equipped for 10 seconds in PvE or 14 seconds in PvP, using an armor kit has a 75% or 50% chance respectively to retain the kit. Specialization armor-kit bonuses increase by 100% in PvE or 40% in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectlyEfficientRule;
		relatedTo: #efficient;
		yourself
]

{ #category : 'talent rules' }
CGTGBelstoneArmory >> perfectlyEfficientRule [
	<gameplayRuleDefinition>
	^ CGTGEfficientRule new
		pve: #(10 0.75 2) pvp: #(14 0.50 1.40);
		yourself
]
