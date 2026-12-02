"
Authors the base weapons in this ThatGame weapon family.
"
Class {
	#name : 'CGThatGameShotguns',
	#superclass : 'CGThatGameBaseWeapons',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapons' }
CGThatGameShotguns >> acs12 [
	<weaponDefinition>
	^ self
		defineWeapon: 'ACS-12'
		damage: 180748
		rpm: 300
		magazine: 20
		reload: 3.35
		range: 16
]

{ #category : 'catalog building' }
CGThatGameShotguns >> attributeLayout [
	^ attributes
		layoutWithInnateHeadshotDamage: 0.45
		classAttribute: 'Damage to Armour'
		maximum: 0.12
]

{ #category : 'weapons' }
CGThatGameShotguns >> blackMarketSasg12S [
	<weaponDefinition>
	^ self
		defineWeapon: 'Black Market SASG-12 S'
		damage: 349804
		rpm: 180
		magazine: 7
		reload: 3.05
		range: 14
]

{ #category : 'weapons' }
CGThatGameShotguns >> blackMarketSasg12SReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Black Market SASG-12 S Replica'
		damage: 349804
		rpm: 180
		magazine: 7
		reload: 3.05
		range: 14
]

{ #category : 'weapons' }
CGThatGameShotguns >> customM870Mcs [
	<weaponDefinition>
	^ self
		defineWeapon: 'Custom M870 MCS'
		damage: 703672
		rpm: 75
		magazine: 5
		reload: 3.35
		range: 11
]

{ #category : 'weapons' }
CGThatGameShotguns >> customM870McsReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Custom M870 MCS Replica'
		damage: 703672
		rpm: 75
		magazine: 5
		reload: 3.35
		range: 11
]

{ #category : 'weapons' }
CGThatGameShotguns >> doubleBarrelShotgun [
	<weaponDefinition>
	^ self
		defineWeapon: 'Double Barrel Shotgun'
		damage: 678136
		rpm: 200
		magazine: 2
		reload: 3.89
		range: 11
]

{ #category : 'weapons' }
CGThatGameShotguns >> doubleBarrelShotgunReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Double Barrel Shotgun Replica'
		damage: 678136
		rpm: 200
		magazine: 2
		reload: 3.89
		range: 11
]

{ #category : 'weapons' }
CGThatGameShotguns >> ksgShotgun [
	<weaponDefinition>
	^ self
		defineWeapon: 'KSG Shotgun'
		damage: 678928
		rpm: 70
		magazine: 12
		reload: 7.99
		range: 16
]

{ #category : 'weapons' }
CGThatGameShotguns >> m870Express [
	<weaponDefinition>
	^ self
		defineWeapon: 'M870 Express'
		damage: 703672
		rpm: 75
		magazine: 5
		reload: 3.35
		range: 11
]

{ #category : 'weapons' }
CGThatGameShotguns >> m870ExpressReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'M870 Express Replica'
		damage: 703672
		rpm: 75
		magazine: 5
		reload: 3.35
		range: 11
]

{ #category : 'weapons' }
CGThatGameShotguns >> marineSuper90 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Marine Super 90'
		damage: 389936
		rpm: 160
		magazine: 8
		reload: 4.65
		range: 11
]

{ #category : 'weapons' }
CGThatGameShotguns >> militaryM870 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Military M870'
		damage: 703672
		rpm: 75
		magazine: 5
		reload: 3.35
		range: 11
]

{ #category : 'weapons' }
CGThatGameShotguns >> sasg12 [
	<weaponDefinition>
	^ self
		defineWeapon: 'SASG-12'
		damage: 349804
		rpm: 180
		magazine: 7
		reload: 3.05
		range: 14
]

{ #category : 'weapons' }
CGThatGameShotguns >> sawedOffDoubleBarrel [
	<weaponDefinition>
	^ self
		defineWeapon: 'Sawed-Off Double Barrel'
		damage: 635712
		rpm: 200
		magazine: 2
		reload: 2.51
		range: 7
]

{ #category : 'weapons' }
CGThatGameShotguns >> six12 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Six12'
		damage: 409568
		rpm: 130
		magazine: 7
		reload: 3
		range: 14
]

{ #category : 'weapons' }
CGThatGameShotguns >> spas12 [
	<weaponDefinition>
	^ self
		defineWeapon: 'SPAS-12'
		damage: 716008
		rpm: 70
		magazine: 8
		reload: 5.5
		range: 16
]

{ #category : 'weapons' }
CGThatGameShotguns >> spas12Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'SPAS-12 Replica'
		damage: 716008
		rpm: 70
		magazine: 8
		reload: 5.5
		range: 16
]

{ #category : 'weapons' }
CGThatGameShotguns >> super90 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Super 90'
		damage: 389936
		rpm: 160
		magazine: 8
		reload: 4.65
		range: 11
]

{ #category : 'weapons' }
CGThatGameShotguns >> super90Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Super 90 Replica'
		damage: 389936
		rpm: 160
		magazine: 8
		reload: 4.65
		range: 11
]

{ #category : 'weapons' }
CGThatGameShotguns >> tacticalSasg12K [
	<weaponDefinition>
	^ self
		defineWeapon: 'Tactical SASG-12 K'
		damage: 349804
		rpm: 180
		magazine: 7
		reload: 3.05
		range: 14
]

{ #category : 'weapons' }
CGThatGameShotguns >> tacticalSuper90Sbs [
	<weaponDefinition>
	^ self
		defineWeapon: 'Tactical Super 90 SBS'
		damage: 389936
		rpm: 160
		magazine: 8
		reload: 4.65
		range: 11
]

{ #category : 'weapons' }
CGThatGameShotguns >> tacticalSuper90SbsReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Tactical Super 90 SBS Replica'
		damage: 389936
		rpm: 160
		magazine: 8
		reload: 4.65
		range: 11
]

{ #category : 'catalog building' }
CGThatGameShotguns >> typeName [
	^ 'Shotgun'
]
