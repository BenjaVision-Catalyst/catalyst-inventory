Class {
	#name : 'CGTGLegatus',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'brand sets' }
CGTGLegatus >> legatus [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Legatus S.p.A'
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
			pve: (self weaponDamage: 0.24 for: #submachineGun)
			pvp: (self weaponDamage: 0.12 for: #submachineGun);
		bonusAt: 3
			pve: {CGSetStatSpec
						groupBonus: 1.05
						to: #optimalRange
						group: #weaponTalentGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.75
						to: #optimalRange
						group: #weaponTalentGroup};
		yourself
]

{ #category : 'talents' }
CGTGLegatus >> perfectVersatile [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Versatile';
		comment: 'Swapping between your Primary and Secondary weapons amplifies the incoming weapon’s damage for 10 seconds. Shotguns and Submachine Guns gain 45% below 15 metres. Rifles and Marksman Rifles gain 45% beyond 25 metres. Light Machine Guns and Assault Rifles gain 20% from 15 through 25 metres. Each weapon type can activate the bonus once every 5 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectVersatileRule;
		relatedTo: #versatile;
		yourself
]

{ #category : 'talent rules' }
CGTGLegatus >> perfectVersatileRule [
	<gameplayRuleSpec>
	^ CGTGBackpackCombatTalents new versatileEdgeFactor: 1.45 middleFactor: 1.20
]

{ #category : 'named backpacks' }
CGTGLegatus >> vigil [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Vigil'
			brand: #legatus
			talent: #perfectVersatile.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named gear' }
CGTGLegatus >> visionario [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Visionario'
			type: #mask
			brand: #legatus.
	self addWeaponDamageCoreTo: piece.
	piece addPresetMinor: #optimalRangeBonus magnitude: 0.5.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableOptimalRangeRule.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]
