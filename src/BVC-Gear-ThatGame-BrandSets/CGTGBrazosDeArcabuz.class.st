Class {
	#name : 'CGTGBrazosDeArcabuz',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'brand sets' }
CGTGBrazosDeArcabuz >> brazosDeArcabuz [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Brazos de Arcabuz'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 1 with: {CGSetStatSpec flat: 0.1 to: #gadgetHaste};
		bonusAt: 2 with: {CGSetStatSpec flat: 1 to: #gadgetTier};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.5
						to: #magazineCapacity
						group: #magazineSizeGroup};
		yourself
]

{ #category : 'named backpacks' }
CGTGBrazosDeArcabuz >> hermano [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Hermano'
			brand: #brazosDeArcabuz
			talent: #perfectOverclock.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGBrazosDeArcabuz >> perfectOverclock [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Overclock';
		comment: 'You and allies within 15 metres of one of your deployed gadgets gain 30% Reload Speed and reduce active Gadget cooldowns by an extra 0.6 seconds per second in range.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectOverclockRule;
		relatedTo: #overclock;
		yourself
]

{ #category : 'talent rules' }
CGTGBrazosDeArcabuz >> perfectOverclockRule [
	<gameplayRuleSpec>
	^ CGTGBackpackSupportTalents new
		overclockRadius: 15
		reloadBonus: 0.30
		secondsPerSecond: 0.6
]
