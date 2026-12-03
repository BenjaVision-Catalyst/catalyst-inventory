Class {
	#name : 'CGTGPetrovDefense',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named gear' }
CGTGPetrovDefense >> contractorsGloves [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Contractor’s Gloves'
			type: #gloves
			brand: #petrovDefense.
	self addWeaponDamageCoreTo: piece.
	piece addPresetMinor: #damageToArmour magnitude: 0.08.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableDamageToArmourRule.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGPetrovDefense >> perfectBraced [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Braced';
		comment: 'Increases Weapon Handling while in cover by 50% in PvE and 58% in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectBracedRule;
		relatedTo: #braced;
		yourself
]

{ #category : 'talent rules' }
CGTGPetrovDefense >> perfectBracedRule [
	<gameplayRuleSpec>
	^ CGTGChestTalents new bracedPve: 0.50 pvp: 0.58
]

{ #category : 'brand sets' }
CGTGPetrovDefense >> petrovDefense [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Petrov Defense Group'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 1 with: (self weaponDamage: 0.12 for: #lightMachineGun);
		bonusAt: 2 with: {CGSetStatSpec flat: 0.15 to: #weaponHandling};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.5
						to: #ammoCapacity
						group: #ammoCapacityGroup};
		yourself
]

{ #category : 'named vests' }
CGTGPetrovDefense >> vedmedytsyaVest [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Vedmedytsya Vest'
			brand: #petrovDefense
			talent: #perfectBraced.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootCraftingRewards);
		yourself
]
