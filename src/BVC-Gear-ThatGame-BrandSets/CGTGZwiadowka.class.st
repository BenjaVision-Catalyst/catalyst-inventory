Class {
	#name : 'CGTGZwiadowka',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named vests' }
CGTGZwiadowka >> bober [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Bober'
			brand: #zwiadowka
			talent: #perfectEntrench.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named gear' }
CGTGZwiadowka >> eaglesGrasp [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Eagles Grasp'
			type: #gloves
			brand: #zwiadowka.
	self addWeaponDamageCoreTo: piece.
	piece addPresetMinor: #weaponHandling magnitude: 0.15.
	self addBasicMinorTo: piece excluding: #weaponHandling.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGZwiadowka >> perfectEntrench [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Entrench';
		comment: 'Below 30% armor in PvE, headshots from cover repair 30% of maximum armor with a 2-second cooldown. Below 40% armor in PvP, they repair 40% with a 5-second cooldown.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectEntrenchRule;
		relatedTo: #entrench;
		yourself
]

{ #category : 'talent rules' }
CGTGZwiadowka >> perfectEntrenchRule [
	<gameplayRuleDefinition>
	^ CGTGEntrenchRule new
		pve: {3 / 10.
					0.30.
					2}
			pvp: {2 / 5.
					0.40.
					5};
		yourself
]

{ #category : 'brand sets' }
CGTGZwiadowka >> zwiadowka [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Zwiadowka Sp. z o.o.'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 1
			pve: {CGSetStatSpec
						groupBonus: 0.15
						to: #magazineCapacity
						group: #magazineSizeGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.1
						to: #magazineCapacity
						group: #magazineSizeGroup};
		bonusAt: 2
			pve: (self weaponDamage: 0.24 for: #rifle)
			pvp: (self weaponDamage: 0.14 for: #rifle);
		bonusAt: 3 with: {CGSetStatSpec flat: 0.3 to: #weaponHandling};
		yourself
]
