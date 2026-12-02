"
Authors the base weapons in this ThatGame weapon family.
"
Class {
	#name : 'CGThatGameRifles',
	#superclass : 'CGThatGameBaseWeapons',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'weapons' }
CGThatGameRifles >> acrSs [
	<weaponDefinition>
	^ self
		defineWeapon: 'ACR SS'
		damage: 101828
		rpm: 420
		magazine: 30
		reload: 2.63
		range: 45
]

{ #category : 'catalog building' }
CGThatGameRifles >> attributeLayout [
	^ attributes
		layoutWithInnateHeadshotDamage: 0.80
		classAttribute: 'Critical Hit Damage'
		maximum: 0.34
]

{ #category : 'weapons' }
CGThatGameRifles >> classicM1a [
	<weaponDefinition>
	^ self
		defineWeapon: 'Classic M1A'
		damage: 231346
		rpm: 180
		magazine: 10
		reload: 2.6
		range: 60
]

{ #category : 'weapons' }
CGThatGameRifles >> leverAction1886 [
	<weaponDefinition>
	^ self
		defineWeapon: '1886'
		damage: 386988.5
		rpm: 100
		magazine: 8
		reload: 3.46
		range: 35
]

{ #category : 'weapons' }
CGThatGameRifles >> lightweightM4 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Lightweight M4'
		damage: 107257.5
		rpm: 360
		magazine: 30
		reload: 2.03
		range: 55
]

{ #category : 'weapons' }
CGThatGameRifles >> lvoaC [
	<weaponDefinition>
	^ self
		defineWeapon: 'LVOA-C'
		damage: 100615
		rpm: 380
		magazine: 30
		reload: 2.08
		range: 55
]

{ #category : 'weapons' }
CGThatGameRifles >> lvoaCReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'LVOA-C Replica'
		damage: 100615
		rpm: 380
		magazine: 30
		reload: 2.08
		range: 55
]

{ #category : 'weapons' }
CGThatGameRifles >> m16a2 [
	<weaponDefinition>
	^ self
		defineWeapon: 'M16A2'
		damage: 106971
		rpm: 400
		magazine: 30
		reload: 2.44
		range: 50
]

{ #category : 'weapons' }
CGThatGameRifles >> m16a2Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'M16A2 Replica'
		damage: 106971
		rpm: 400
		magazine: 30
		reload: 2.44
		range: 50
]

{ #category : 'weapons' }
CGThatGameRifles >> m1aCqb [
	<weaponDefinition>
	^ self
		defineWeapon: 'M1A CQB'
		damage: 129179.5
		rpm: 320
		magazine: 10
		reload: 2.32
		range: 60
]

{ #category : 'weapons' }
CGThatGameRifles >> m1aCqbReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'M1A CQB Replica'
		damage: 129179.5
		rpm: 320
		magazine: 10
		reload: 2.32
		range: 60
]

{ #category : 'weapons' }
CGThatGameRifles >> militaryMk17 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Military MK17'
		damage: 145850
		rpm: 275
		magazine: 10
		reload: 2.45
		range: 55
]

{ #category : 'weapons' }
CGThatGameRifles >> policeMk17 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Police MK17'
		damage: 145850
		rpm: 275
		magazine: 10
		reload: 2.45
		range: 55
]

{ #category : 'weapons' }
CGThatGameRifles >> policeMk17Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Police MK17 Replica'
		damage: 145850
		rpm: 275
		magazine: 10
		reload: 2.45
		range: 55
]

{ #category : 'weapons' }
CGThatGameRifles >> resoluteMk47 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Resolute Mk47'
		damage: 124901
		rpm: 300
		magazine: 30
		reload: 1.94
		range: 55
]

{ #category : 'weapons' }
CGThatGameRifles >> sig716 [
	<weaponDefinition>
	^ self
		defineWeapon: 'SIG 716'
		damage: 121258
		rpm: 320
		magazine: 20
		reload: 2.68
		range: 45
]

{ #category : 'weapons' }
CGThatGameRifles >> sig716Cqb [
	<weaponDefinition>
	^ self
		defineWeapon: 'SIG 716 CQB'
		damage: 125865
		rpm: 320
		magazine: 20
		reload: 2.63
		range: 45
]

{ #category : 'weapons' }
CGThatGameRifles >> sig716Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'SIG 716 Replica'
		damage: 121258
		rpm: 320
		magazine: 20
		reload: 2.68
		range: 45
]

{ #category : 'weapons' }
CGThatGameRifles >> socomM1a [
	<weaponDefinition>
	^ self
		defineWeapon: 'Socom M1A'
		damage: 129179.5
		rpm: 320
		magazine: 10
		reload: 2.32
		range: 60
]

{ #category : 'catalog building' }
CGThatGameRifles >> typeName [
	^ 'Rifle'
]

{ #category : 'weapons' }
CGThatGameRifles >> uic15Mod2 [
	<weaponDefinition>
	^ self
		defineWeapon: 'UIC15 MOD2'
		damage: 150316
		rpm: 240
		magazine: 30
		reload: 1.73
		range: 60
]

{ #category : 'weapons' }
CGThatGameRifles >> urbanMdr [
	<weaponDefinition>
	^ self
		defineWeapon: 'Urban MDR'
		damage: 102970
		rpm: 380
		magazine: 20
		reload: 2.85
		range: 60
]

{ #category : 'weapons' }
CGThatGameRifles >> urbanMdrReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Urban MDR Replica'
		damage: 102970
		rpm: 380
		magazine: 20
		reload: 2.85
		range: 60
]

{ #category : 'weapons' }
CGThatGameRifles >> usc45Acp [
	<weaponDefinition>
	^ self
		defineWeapon: 'USC .45 ACP'
		damage: 97742.5
		rpm: 420
		magazine: 20
		reload: 2.88
		range: 55
]

{ #category : 'weapons' }
CGThatGameRifles >> usc45AcpReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'USC .45 ACP Replica'
		damage: 97742.5
		rpm: 420
		magazine: 20
		reload: 2.88
		range: 55
]
