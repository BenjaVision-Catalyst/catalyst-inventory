Class {
	#name : 'CGTGGilaGuard',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named gear' }
CGTGGilaGuard >> chillOut [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Chill Out'
			type: #mask
			brand: #gilaGuard.
	self addArmourCoreTo: piece.
	self addBasicMinorTo: piece excluding: nil.
	piece addSocket: CGTGGearMods socket.
	^ piece
		lootFrom: #(lootSpecialEventHoarder);
		yourself
]

{ #category : 'brand sets' }
CGTGGilaGuard >> gilaGuard [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Gila Guard'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 1
			pve: {CGSetStatSpec
						groupBonus: 0.05
						to: #armour
						group: #totalArmourGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.07
						to: #armour
						group: #totalArmourGroup};
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.2 to: #hazardProtection}
			pvp: {CGSetStatSpec flat: 0.3 to: #hazardProtection};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.02 to: #armourRegenerationRate}
			pvp: {CGSetStatSpec flat: 0.01 to: #armourRegenerationRate};
		yourself
]

{ #category : 'named gear' }
CGTGGilaGuard >> nightwatcher [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Nightwatcher'
			type: #mask
			brand: #gilaGuard.
	self addArmourCoreTo: piece.
	piece addPresetMinor: #scannerPulseHaste magnitude: 1.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableScannerHasteRule.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGGilaGuard >> perfectVanguard [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Vanguard';
		comment: 'Deploying a Shield makes it invulnerable for 5 seconds and grants other allies 50% of your maximum armor as bonus armor for 20 seconds in PvE, with a 25-second cooldown. In PvP, the Shield is invulnerable for 3 seconds and the allies gain 40% for 5 seconds, with a 30-second cooldown.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectVanguardRule;
		relatedTo: #vanguard;
		yourself
]

{ #category : 'talent rules' }
CGTGGilaGuard >> perfectVanguardRule [
	<gameplayRuleDefinition>
	^ CGTGVanguardRule new
		pve: #(5 0.50 20 25) pvp: #(3 0.40 5 30);
		yourself
]

{ #category : 'named vests' }
CGTGGilaGuard >> pointman [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Pointman'
			brand: #gilaGuard
			talent: #perfectVanguard.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone lootJamesDragovStoryBoss);
		yourself
]

{ #category : 'equipment contributions' }
CGTGGilaGuard >> wearableScannerHasteRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(scannerPulseHaste gadgetHaste)
		build: [ :scannerHaste :gadgetHaste | 
			CGTGScannerPulseHasteRule new
				attribute: scannerHaste haste: gadgetHaste;
				yourself ])
		linking: #(pulseScanner)
			configure: [ :rule :scanner | rule scannerPulse: scanner ];
		yourself
]
