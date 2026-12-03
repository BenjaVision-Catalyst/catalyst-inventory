"
Declares brand sets with an armour core attribute.
"
Class {
	#name : 'CGTGArmourBrands',
	#superclass : 'CGTGBrandGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'brand sets' }
CGTGArmourBrands >> badgerTuff [
	<itemSetDefinition>
	^ (self brandNamed: 'Badger Tuff')
		bonusAt: 1
			pve: (self weaponDamage: 0.12 for: #shotgun)
			pvp: (self weaponDamage: 0.1 for: #shotgun);
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.1 to: #armourOnKill}
			pvp: {CGSetStatSpec flat: 0.12 to: #armourOnKill};
		bonusAt: 3
			pve: {CGSetStatSpec
						groupBonus: 0.15
						to: #armour
						group: #totalArmourGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.14
						to: #armour
						group: #totalArmourGroup};
		yourself
]

{ #category : 'brand sets' }
CGTGArmourBrands >> belstoneArmory [
	<itemSetDefinition>
	^ (self brandNamed: 'Belstone Armory')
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

{ #category : 'brand pieces' }
CGTGArmourBrands >> brandNamed: aLabel [
	^ self
		brandNamed: aLabel
		configureCore: [ :piece | 
			piece
				addMajor: #armour
				minimum: 16594
				maximum: 170000 ]
]

{ #category : 'brand sets' }
CGTGArmourBrands >> brazosDeArcabuz [
	<itemSetDefinition>
	^ (self brandNamed: 'Brazos de Arcabuz')
		bonusAt: 1 with: {CGSetStatSpec flat: 0.1 to: #gadgetHaste};
		bonusAt: 2 with: {CGSetStatSpec flat: 1 to: #gadgetTier};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.5
						to: #magazineCapacity
						group: #magazineSizeGroup};
		yourself
]

{ #category : 'brand sets' }
CGTGArmourBrands >> gilaGuard [
	<itemSetDefinition>
	^ (self brandNamed: 'Gila Guard')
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

{ #category : 'brand sets' }
CGTGArmourBrands >> golanGear [
	<itemSetDefinition>
	^ (self brandNamed: 'Golan Gear Ltd')
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.2 to: #explosiveResistance}
			pvp: {CGSetStatSpec flat: 0.3 to: #explosiveResistance};
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.015 to: #armourRegenerationRate}
			pvp: {CGSetStatSpec flat: 0.005 to: #armourRegenerationRate};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 1.5
						to: #threat
						group: #threatGroup};
		yourself
]

{ #category : 'brand sets' }
CGTGArmourBrands >> habsburgGuard [
	<itemSetDefinition>
	^ (self brandNamed: 'Habsburg Guard')
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.13 to: #headshotDamage}
			pvp: {CGSetStatSpec flat: 0.06 to: #headshotDamage};
		bonusAt: 2
			pve: (self weaponDamage: 0.24 for: #marksmanRifle)
			pvp: (self weaponDamage: 0.1 for: #marksmanRifle);
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.25 to: #statusEffects}
			pvp: {CGSetStatSpec flat: 0.12 to: #statusEffects};
		yourself
]

{ #category : 'brand sets' }
CGTGArmourBrands >> lengmo [
	<itemSetDefinition>
	^ (self brandNamed: 'Lengmo')
		bonusAt: 1 with: {CGSetStatSpec flat: 0.15 to: #reloadSpeed};
		bonusAt: 2
			pve: (self weaponDamage: 0.24 for: #lightMachineGun)
			pvp: (self weaponDamage: 0.12 for: #lightMachineGun);
		bonusAt: 3 with: {CGSetStatSpec flat: 0.3 to: #weaponHandling};
		yourself
]

{ #category : 'brand sets' }
CGTGArmourBrands >> palisadeSteelworks [
	<itemSetDefinition>
	^ (self brandNamed: 'Palisade Steelworks')
		bonusAt: 1 with: {CGSetStatSpec flat: 0.1 to: #armourOnKill};
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.24 to: #protectionFromElites}
			pvp: {CGSetStatSpec flat: 0.12 to: #protectionFromElites};
		bonusAt: 3 with: {CGSetStatSpec flat: 1 to: #gadgetTier};
		yourself
]

{ #category : 'brand sets' }
CGTGArmourBrands >> tactical511 [
	<itemSetDefinition>
	^ (self brandNamed: '5.11 Tactical')
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.12 to: #protectionFromElites}
			pvp: {CGSetStatSpec flat: 0.1 to: #protectionFromElites};
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 1
						to: #threat
						group: #threatGroup};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.3 to: #hazardProtection}
			pvp: {CGSetStatSpec flat: 0.4 to: #hazardProtection};
		yourself
]

{ #category : 'brand sets' }
CGTGArmourBrands >> uzinaGetica [
	<itemSetDefinition>
	^ (self brandNamed: 'Uzina Getica')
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
			pve: {CGSetStatSpec flat: 0.1 to: #armourOnKill}
			pvp: {CGSetStatSpec flat: 0.12 to: #armourOnKill};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.3 to: #hazardProtection}
			pvp: {CGSetStatSpec flat: 0.4 to: #hazardProtection};
		yourself
]

{ #category : 'brand sets' }
CGTGArmourBrands >> yaahlGear [
	<itemSetDefinition>
	^ (self brandNamed: 'Yaahl Gear')
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.1 to: #hazardProtection}
			pvp: {CGSetStatSpec flat: 0.2 to: #hazardProtection};
		bonusAt: 2
			pve: {CGSetStatSpec
						groupBonus: 0.1
						to: #weaponDamage
						group: #weaponDamageGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.08
						to: #weaponDamage
						group: #weaponDamageGroup};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.4 to: #pulseResistance}
			pvp: {CGSetStatSpec flat: 0.5 to: #pulseResistance};
		yourself
]
