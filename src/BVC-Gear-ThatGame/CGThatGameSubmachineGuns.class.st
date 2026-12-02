"
Authors the base weapons in this ThatGame weapon family.
"
Class {
	#name : 'CGThatGameSubmachineGuns',
	#superclass : 'CGThatGameBaseWeapons',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'catalog building' }
CGThatGameSubmachineGuns >> attributeLayout [
	^ attributes
		layoutWithInnateHeadshotDamage: 0.50
		classAttribute: 'Critical Hit Chance'
		maximum: 0.21
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> augA3ParaXs [
	<weaponDefinition>
	^ self
		defineWeapon: 'AUG A3 Para XS'
		damage: 58661.5
		rpm: 725
		magazine: 25
		reload: 2.31
		range: 22
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> blackMarketT821 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Black Market T821'
		damage: 76916
		rpm: 550
		magazine: 32
		reload: 1.47
		range: 20
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> blackMarketT821Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Black Market T821 Replica'
		damage: 76916
		rpm: 550
		magazine: 32
		reload: 1.47
		range: 20
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> cmmgBanshee [
	<weaponDefinition>
	^ self
		defineWeapon: 'CMMG Banshee'
		damage: 47848.5
		rpm: 900
		magazine: 32
		reload: 1.92
		range: 21
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> convertedSmg9 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Converted SMG-9'
		damage: 48511.5
		rpm: 1000
		magazine: 32
		reload: 2.26
		range: 15
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> convertedSmg9A2 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Converted SMG-9 A2'
		damage: 46734.5
		rpm: 1000
		magazine: 32
		reload: 2.3
		range: 15
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> convertedSmg9Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Converted SMG-9 Replica'
		damage: 48511.5
		rpm: 1000
		magazine: 32
		reload: 2.26
		range: 15
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> enhancedAugA3p [
	<weaponDefinition>
	^ self
		defineWeapon: 'Enhanced AUG A3P'
		damage: 58661.5
		rpm: 725
		magazine: 25
		reload: 2.31
		range: 22
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> enhancedPp19 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Enhanced PP-19'
		damage: 63593
		rpm: 700
		magazine: 53
		reload: 1.46
		range: 21
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> m1928 [
	<weaponDefinition>
	^ self
		defineWeapon: 'M1928'
		damage: 78416
		rpm: 600
		magazine: 30
		reload: 1.46
		range: 19
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> mp5N [
	<weaponDefinition>
	^ self
		defineWeapon: 'MP5-N'
		damage: 53903.5
		rpm: 800
		magazine: 30
		reload: 1.79
		range: 21
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> mp5St [
	<weaponDefinition>
	^ self
		defineWeapon: 'MP5 ST'
		damage: 53903.5
		rpm: 800
		magazine: 30
		reload: 1.79
		range: 21
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> mp5StReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'MP5 ST Replica'
		damage: 53903.5
		rpm: 800
		magazine: 30
		reload: 1.79
		range: 21
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> mp5a2 [
	<weaponDefinition>
	^ self
		defineWeapon: 'MP5A2'
		damage: 53903.5
		rpm: 800
		magazine: 30
		reload: 1.79
		range: 21
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> mp7 [
	<weaponDefinition>
	^ self
		defineWeapon: 'MP7'
		damage: 46405.5
		rpm: 950
		magazine: 40
		reload: 1.6
		range: 21
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> mpx [
	<weaponDefinition>
	^ self
		defineWeapon: 'MPX'
		damage: 50998.5
		rpm: 850
		magazine: 30
		reload: 2.09
		range: 22
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> p90 [
	<weaponDefinition>
	^ self
		defineWeapon: 'P90'
		damage: 39457
		rpm: 1100
		magazine: 50
		reload: 1.57
		range: 21
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> p90Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'P90 Replica'
		damage: 39457
		rpm: 1100
		magazine: 50
		reload: 1.57
		range: 21
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> policeT821 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Police T821'
		damage: 76916
		rpm: 550
		magazine: 32
		reload: 1.47
		range: 20
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> policeUmp45 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Police UMP-45'
		damage: 63691.5
		rpm: 650
		magazine: 25
		reload: 1.67
		range: 16
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> pp19 [
	<weaponDefinition>
	^ self
		defineWeapon: 'PP-19'
		damage: 63593
		rpm: 700
		magazine: 53
		reload: 1.46
		range: 21
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> tacticalAugA3p [
	<weaponDefinition>
	^ self
		defineWeapon: 'Tactical AUG A3P'
		damage: 58661.5
		rpm: 725
		magazine: 25
		reload: 2.31
		range: 22
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> tacticalAugA3pReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Tactical AUG A3P Replica'
		damage: 58661.5
		rpm: 725
		magazine: 25
		reload: 2.31
		range: 22
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> tacticalUmp45 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Tactical UMP-45'
		damage: 63691.5
		rpm: 650
		magazine: 25
		reload: 1.67
		range: 16
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> tacticalUmp45Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Tactical UMP-45 Replica'
		damage: 63691.5
		rpm: 650
		magazine: 25
		reload: 1.67
		range: 16
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> tacticalVectorSbr9mm [
	<weaponDefinition>
	^ self
		defineWeapon: 'Tactical Vector SBR 9mm'
		damage: 40505.5
		rpm: 1200
		magazine: 19
		reload: 1.69
		range: 15
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> tommyGun [
	<weaponDefinition>
	^ self
		defineWeapon: 'Tommy Gun'
		damage: 50627
		rpm: 900
		magazine: 50
		reload: 1.54
		range: 19
]

{ #category : 'catalog building' }
CGThatGameSubmachineGuns >> typeName [
	^ 'Submachine Gun'
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> vectorSbr45Acp [
	<weaponDefinition>
	^ self
		defineWeapon: 'Vector SBR .45 ACP'
		damage: 38300.5
		rpm: 1200
		magazine: 25
		reload: 2.06
		range: 15
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> vectorSbr45AcpReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Vector SBR .45 ACP Replica'
		damage: 38300.5
		rpm: 1200
		magazine: 25
		reload: 2.06
		range: 15
]

{ #category : 'weapons' }
CGThatGameSubmachineGuns >> vectorSbr9mm [
	<weaponDefinition>
	^ self
		defineWeapon: 'Vector SBR 9mm'
		damage: 39306.5
		rpm: 1200
		magazine: 33
		reload: 2.38
		range: 15
]
