"
Declares brand sets with a weapon core attribute.
"
Class {
	#name : 'CGTGWeaponBrands',
	#superclass : 'CGTGBrandGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'brand sets' }
CGTGWeaponBrands >> airaldiHoldings [
	<itemSetDefinition>
	^ (self brandNamed: 'Airaldi Holdings')
		bonusAt: 1
			pve: (self weaponDamage: 0.12 for: #marksmanRifle)
			pvp: (self weaponDamage: 0.06 for: #marksmanRifle);
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.26 to: #headshotDamage}
			pvp: {CGSetStatSpec flat: 0.1 to: #headshotDamage};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.05 to: #damageToArmour}
			pvp: {CGSetStatSpec flat: 0.06 to: #damageToArmour};
		yourself
]

{ #category : 'brand pieces' }
CGTGWeaponBrands >> brandNamed: aLabel [
	^ self
		brandNamed: aLabel
		configureCore: [ :piece | 
			piece
				addMajor: #weaponDamageBonus
				minimum: 0.015
				maximum: 0.15 ]
]

{ #category : 'brand sets' }
CGTGWeaponBrands >> ceskaVyroba [
	<itemSetDefinition>
	^ (self brandNamed: 'Česká Výroba s.r.o.')
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.08 to: #criticalHitChance}
			pvp: {CGSetStatSpec flat: 0.06 to: #criticalHitChance};
		bonusAt: 2
			pve: (self weaponDamage: 0.24 for: #shotgun)
			pvp: (self weaponDamage: 0.12 for: #shotgun);
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.3 to: #hazardProtection}
			pvp: {CGSetStatSpec flat: 0.4 to: #hazardProtection};
		yourself
]

{ #category : 'brand sets' }
CGTGWeaponBrands >> douglasHarding [
	<itemSetDefinition>
	^ (self brandNamed: 'Douglas & Harding')
		bonusAt: 1 with: (self weaponDamage: 0.24 for: #pistol);
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 0.2
						to: #gadgetHealth
						group: #gadgetDurabilityGroup};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.5 to: #accuracy};
		yourself
]

{ #category : 'brand sets' }
CGTGWeaponBrands >> fenrisGroup [
	<itemSetDefinition>
	^ (self brandNamed: 'Fenris Group AB')
		bonusAt: 1 with: (self weaponDamage: 0.12 for: #assaultRifle);
		bonusAt: 2
			pve: {CGSetStatSpec
						groupBonus: 0.32
						to: #magazineCapacity
						group: #magazineSizeGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.2
						to: #magazineCapacity
						group: #magazineSizeGroup};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.5 to: #stability};
		yourself
]

{ #category : 'brand sets' }
CGTGWeaponBrands >> grupoSombra [
	<itemSetDefinition>
	^ (self brandNamed: 'Grupo Sombra S.A.')
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.13 to: #criticalHitDamage}
			pvp: {CGSetStatSpec flat: 0.1 to: #criticalHitDamage};
		bonusAt: 2
			pve: {CGSetStatSpec
						groupBonus: 0.2
						to: #explosiveDamage
						group: #explosiveDamageGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.15
						to: #explosiveDamage
						group: #explosiveDamageGroup};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.39 to: #headshotDamage}
			pvp: {CGSetStatSpec flat: 0.14 to: #headshotDamage};
		yourself
]

{ #category : 'brand sets' }
CGTGWeaponBrands >> imminenceArmaments [
	<itemSetDefinition>
	^ (self brandNamed: 'Imminence Armaments')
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

{ #category : 'brand sets' }
CGTGWeaponBrands >> legatus [
	<itemSetDefinition>
	^ (self brandNamed: 'Legatus S.p.A')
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

{ #category : 'brand sets' }
CGTGWeaponBrands >> overlordArmaments [
	<itemSetDefinition>
	^ (self brandNamed: 'Overlord Armaments')
		bonusAt: 1
			pve: (self weaponDamage: 0.12 for: #rifle)
			pvp: (self weaponDamage: 0.08 for: #rifle);
		bonusAt: 2 with: {CGSetStatSpec flat: 0.3 to: #accuracy};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.3 to: #weaponHandling};
		yourself
]

{ #category : 'brand sets' }
CGTGWeaponBrands >> petrovDefense [
	<itemSetDefinition>
	^ (self brandNamed: 'Petrov Defense Group')
		bonusAt: 1 with: (self weaponDamage: 0.12 for: #lightMachineGun);
		bonusAt: 2 with: {CGSetStatSpec flat: 0.15 to: #weaponHandling};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.5
						to: #ammoCapacity
						group: #ammoCapacityGroup};
		yourself
]

{ #category : 'brand sets' }
CGTGWeaponBrands >> providenceDefense [
	<itemSetDefinition>
	^ (self brandNamed: 'Providence Defense')
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.13 to: #headshotDamage}
			pvp: {CGSetStatSpec flat: 0.06 to: #headshotDamage};
		bonusAt: 2 with: {CGSetStatSpec flat: 0.08 to: #criticalHitChance};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.13 to: #criticalHitDamage}
			pvp: {CGSetStatSpec flat: 0.2 to: #criticalHitDamage};
		yourself
]

{ #category : 'brand sets' }
CGTGWeaponBrands >> royalWorks [
	<itemSetDefinition>
	^ (self brandNamed: 'Royal Works')
		bonusAt: 1 with: {CGSetStatSpec flat: 0.05 to: #weaponHandling};
		bonusAt: 2
			pve: (self weaponDamage: 0.24 for: #lightMachineGun)
			pvp: (self weaponDamage: 0.12 for: #lightMachineGun);
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.5 to: #accuracy}
			pvp: {CGSetStatSpec flat: 0.4 to: #accuracy};
		yourself
]

{ #category : 'brand sets' }
CGTGWeaponBrands >> sokolovConcern [
	<itemSetDefinition>
	^ (self brandNamed: 'Sokolov Concern')
		bonusAt: 1 with: (self weaponDamage: 0.12 for: #submachineGun);
		bonusAt: 2 with: {CGSetStatSpec flat: 0.13 to: #criticalHitDamage};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.08 to: #criticalHitChance};
		yourself
]

{ #category : 'brand sets' }
CGTGWeaponBrands >> unitAlloys [
	<itemSetDefinition>
	^ (self brandNamed: 'Unit Alloys')
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.05
						to: #rateOfFire
						group: #weaponTalentGroup};
		bonusAt: 2 with: (self weaponDamage: 0.24 for: #assaultRifle);
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.5
						to: #magazineCapacity
						group: #magazineSizeGroup};
		yourself
]

{ #category : 'brand sets' }
CGTGWeaponBrands >> urbanLookout [
	<itemSetDefinition>
	^ (self brandNamed: 'Urban Lookout')
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.05 to: #weaponHandling}
			pvp: {CGSetStatSpec flat: 0.1 to: #weaponHandling};
		bonusAt: 2
			pve: (self weaponDamage: 0.24 for: #marksmanRifle)
			pvp: (self weaponDamage: 0.1 for: #marksmanRifle);
		bonusAt: 3
			pve: {CGSetStatSpec
						groupBonus: 0.45
						to: #gadgetDuration
						group: #gadgetDurabilityGroup}
			pvp: {CGSetStatSpec
						groupBonus: 0.3
						to: #gadgetDuration
						group: #gadgetDurabilityGroup};
		yourself
]

{ #category : 'brand sets' }
CGTGWeaponBrands >> walkerHarris [
	<itemSetDefinition>
	^ (self brandNamed: 'Walker, Harris & Co.')
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.06
						to: #weaponDamage
						group: #weaponDamageGroup};
		bonusAt: 2 with: {CGSetStatSpec flat: 0.05 to: #damageToArmour};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.1 to: #healthDamage};
		yourself
]

{ #category : 'brand sets' }
CGTGWeaponBrands >> zwiadowka [
	<itemSetDefinition>
	^ (self brandNamed: 'Zwiadowka Sp. z o.o.')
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
