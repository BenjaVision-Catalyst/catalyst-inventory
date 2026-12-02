"
Authors the base weapons in this ThatGame weapon family.
"
Class {
	#name : 'CGThatGameAssaultRifles',
	#superclass : 'CGThatGameBaseWeapons',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapons' }
CGThatGameAssaultRifles >> acr [
	<weaponDefinition>
	^ self
		defineWeapon: 'ACR'
		damage: 58896.5
		rpm: 650
		magazine: 30
		reload: 1.91
		range: 31
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> acrE [
	<weaponDefinition>
	^ self
		defineWeapon: 'ACR-E'
		damage: 58896.5
		rpm: 650
		magazine: 30
		reload: 1.91
		range: 31
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> akM [
	<weaponDefinition>
	^ self
		defineWeapon: 'AK-M'
		damage: 67175
		rpm: 600
		magazine: 30
		reload: 2.3
		range: 27
]

{ #category : 'catalog building' }
CGThatGameAssaultRifles >> attributeLayout [
	^ attributes
		layoutWithInnateHeadshotDamage: 0.55
		classAttribute: 'Health Damage'
		maximum: 0.21
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> augA3Cqc [
	<weaponDefinition>
	^ self
		defineWeapon: 'AUG A3-CQC'
		damage: 57218
		rpm: 680
		magazine: 42
		reload: 2.16
		range: 26
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> blackMarketAkM [
	<weaponDefinition>
	^ self
		defineWeapon: 'Black Market AK-M'
		damage: 64716.5
		rpm: 600
		magazine: 30
		reload: 2.3
		range: 27
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> blackMarketAkMReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Black Market AK-M Replica'
		damage: 64716.5
		rpm: 600
		magazine: 30
		reload: 2.3
		range: 27
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> carbine7 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Carbine 7'
		damage: 49790
		rpm: 790
		magazine: 30
		reload: 2.02
		range: 28
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> ctar21 [
	<weaponDefinition>
	^ self
		defineWeapon: 'CTAR-21'
		damage: 44802
		rpm: 900
		magazine: 30
		reload: 2.39
		range: 32
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> customP416G3 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Custom P416 G3'
		damage: 47364.5
		rpm: 850
		magazine: 30
		reload: 2.34
		range: 26
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> f2000 [
	<weaponDefinition>
	^ self
		defineWeapon: 'F2000'
		damage: 49104
		rpm: 850
		magazine: 30
		reload: 2.4
		range: 31
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> f2000Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'F2000 Replica'
		damage: 49104
		rpm: 850
		magazine: 30
		reload: 2.4
		range: 31
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> fal [
	<weaponDefinition>
	^ self
		defineWeapon: 'FAL'
		damage: 57646
		rpm: 700
		magazine: 20
		reload: 2.14
		range: 35
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> falSa58 [
	<weaponDefinition>
	^ self
		defineWeapon: 'FAL SA-58'
		damage: 57646
		rpm: 700
		magazine: 20
		reload: 2.14
		range: 35
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> falSa58Para [
	<weaponDefinition>
	^ self
		defineWeapon: 'FAL SA-58 Para'
		damage: 57646
		rpm: 700
		magazine: 20
		reload: 2.14
		range: 35
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> falSa58ParaReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'FAL SA-58 Para Replica'
		damage: 57646
		rpm: 700
		magazine: 20
		reload: 2.14
		range: 35
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> famas2010 [
	<weaponDefinition>
	^ self
		defineWeapon: 'FAMAS 2010'
		damage: 45272.5
		rpm: 900
		magazine: 30
		reload: 2.49
		range: 26
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> famas2010Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'FAMAS 2010 Replica'
		damage: 45272.5
		rpm: 900
		magazine: 30
		reload: 2.49
		range: 26
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> g36C [
	<weaponDefinition>
	^ self
		defineWeapon: 'G36 C'
		damage: 52564
		rpm: 750
		magazine: 30
		reload: 2.34
		range: 35
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> g36Enhanced [
	<weaponDefinition>
	^ self
		defineWeapon: 'G36 Enhanced'
		damage: 52564
		rpm: 750
		magazine: 30
		reload: 2.34
		range: 35
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> g36EnhancedReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'G36 Enhanced Replica'
		damage: 52564
		rpm: 750
		magazine: 30
		reload: 2.34
		range: 35
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> honeyBadger [
	<weaponDefinition>
	^ self
		defineWeapon: 'Honey Badger'
		damage: 51271
		rpm: 800
		magazine: 30
		reload: 2.06
		range: 28
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> militaryAkM [
	<weaponDefinition>
	^ self
		defineWeapon: 'Military AK-M'
		damage: 64716.5
		rpm: 600
		magazine: 30
		reload: 2.3
		range: 27
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> militaryG36 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Military G36'
		damage: 52564
		rpm: 750
		magazine: 30
		reload: 2.34
		range: 35
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> militaryP416 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Military P416'
		damage: 47364.5
		rpm: 850
		magazine: 30
		reload: 2.34
		range: 26
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> mk16 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Mk16'
		damage: 59221
		rpm: 650
		magazine: 30
		reload: 2.02
		range: 31
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> pdr [
	<weaponDefinition>
	^ self
		defineWeapon: 'PDR'
		damage: 57617.5
		rpm: 700
		magazine: 30
		reload: 2.04
		range: 31
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> policeM4 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Police M4'
		damage: 46917.5
		rpm: 850
		magazine: 30
		reload: 2.24
		range: 31
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> policeM4Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Police M4 Replica'
		damage: 46917.5
		rpm: 850
		magazine: 30
		reload: 2.24
		range: 31
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> sigSauer556 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Sig Sauer 556'
		damage: 55934.5
		rpm: 700
		magazine: 30
		reload: 2.17
		range: 28
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> socomMk16 [
	<weaponDefinition>
	^ self
		defineWeapon: 'SOCOM Mk16'
		damage: 59221
		rpm: 650
		magazine: 30
		reload: 2.02
		range: 31
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> tacticalMk16 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Tactical Mk 16'
		damage: 59221
		rpm: 650
		magazine: 30
		reload: 2.02
		range: 31
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> tacticalMk16Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Tactical Mk 16 Replica'
		damage: 59221
		rpm: 650
		magazine: 30
		reload: 2.02
		range: 31
]

{ #category : 'weapons' }
CGThatGameAssaultRifles >> tkb408 [
	<weaponDefinition>
	^ self
		defineWeapon: 'TKB-408'
		damage: 63508.5
		rpm: 600
		magazine: 30
		reload: 1.87
		range: 27
]

{ #category : 'catalog building' }
CGThatGameAssaultRifles >> typeName [
	^ 'Assault Rifle'
]
