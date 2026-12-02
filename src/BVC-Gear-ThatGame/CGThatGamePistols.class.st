"
Authors the base weapons in this ThatGame weapon family.
"
Class {
	#name : 'CGThatGamePistols',
	#superclass : 'CGThatGameBaseWeapons',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'catalog building' }
CGThatGamePistols >> attributeLayout [
	^ attributes layoutWithInnateHeadshotDamage: 1.0
]

{ #category : 'weapons' }
CGThatGamePistols >> customPf45 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Custom PF45'
		damage: 93962.5
		rpm: 370
		magazine: 10
		reload: 1.77
		range: 14
]

{ #category : 'weapons' }
CGThatGamePistols >> d50 [
	<weaponDefinition>
	^ self
		defineWeapon: 'D50'
		damage: 189171.5
		rpm: 200
		magazine: 8
		reload: 2.24
		range: 18
]

{ #category : 'weapons' }
CGThatGamePistols >> diceros [
	<weaponDefinition>
	^ self
		defineWeapon: 'Diceros'
		damage: 204803
		rpm: 180
		magazine: 6
		reload: 2
		range: 18
]

{ #category : 'weapons' }
CGThatGamePistols >> dicerosReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Diceros Replica'
		damage: 204803
		rpm: 180
		magazine: 6
		reload: 2
		range: 18
]

{ #category : 'weapons' }
CGThatGamePistols >> firstWavePf45 [
	<weaponDefinition>
	^ self
		defineWeapon: 'First Wave PF45'
		damage: 100727.5
		rpm: 370
		magazine: 10
		reload: 1.74
		range: 14
]

{ #category : 'weapons' }
CGThatGamePistols >> kard45 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Kard-45'
		damage: 114267
		rpm: 310
		magazine: 10
		reload: 1.71
		range: 12
]

{ #category : 'weapons' }
CGThatGamePistols >> m1911 [
	<weaponDefinition>
	^ self
		defineWeapon: 'M1911'
		damage: 129884.5
		rpm: 310
		magazine: 7
		reload: 2.24
		range: 12
]

{ #category : 'weapons' }
CGThatGamePistols >> m45a1 [
	<weaponDefinition>
	^ self
		defineWeapon: 'M45A1'
		damage: 117435.5
		rpm: 310
		magazine: 7
		reload: 2.33
		range: 12
]

{ #category : 'weapons' }
CGThatGamePistols >> magnum586 [
	<weaponDefinition>
	^ self
		defineWeapon: '586 Magnum'
		damage: 233278
		rpm: 160
		magazine: 6
		reload: 2.54
		range: 16
]

{ #category : 'weapons' }
CGThatGamePistols >> militaryM9 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Military M9'
		damage: 102584.5
		rpm: 350
		magazine: 15
		reload: 1.9
		range: 16
]

{ #category : 'weapons' }
CGThatGamePistols >> militaryM9Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Military M9 Replica'
		damage: 102584.5
		rpm: 350
		magazine: 15
		reload: 1.9
		range: 16
]

{ #category : 'weapons' }
CGThatGamePistols >> officersM9A1 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Officer''s M9 A1'
		damage: 95697.5
		rpm: 350
		magazine: 15
		reload: 1.96
		range: 16
]

{ #category : 'weapons' }
CGThatGamePistols >> pistol93R [
	<weaponDefinition>
	^ self
		defineWeapon: '93R'
		damage: 52977.5
		rpm: 700
		magazine: 20
		reload: 1.71
		range: 12
]

{ #category : 'weapons' }
CGThatGamePistols >> police686Magnum [
	<weaponDefinition>
	^ self
		defineWeapon: 'Police 686 Magnum'
		damage: 233278
		rpm: 160
		magazine: 6
		reload: 2.54
		range: 16
]

{ #category : 'weapons' }
CGThatGamePistols >> police686MagnumReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Police 686 Magnum Replica'
		damage: 233278
		rpm: 160
		magazine: 6
		reload: 2.54
		range: 16
]

{ #category : 'weapons' }
CGThatGamePistols >> px4StormTypeF [
	<weaponDefinition>
	^ self
		defineWeapon: 'Px4 Storm Type F'
		damage: 91692
		rpm: 380
		magazine: 14
		reload: 1.63
		range: 12
]

{ #category : 'weapons' }
CGThatGamePistols >> px4StormTypeT [
	<weaponDefinition>
	^ self
		defineWeapon: 'Px4 Storm Type T'
		damage: 91692
		rpm: 380
		magazine: 14
		reload: 1.63
		range: 12
]

{ #category : 'weapons' }
CGThatGamePistols >> px4StormTypeTReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Px4 Storm Type T Replica'
		damage: 91692
		rpm: 380
		magazine: 14
		reload: 1.63
		range: 12
]

{ #category : 'weapons' }
CGThatGamePistols >> snubnosedDiceros [
	<weaponDefinition>
	^ self
		defineWeapon: 'Snubnosed Diceros'
		damage: 211295
		rpm: 180
		magazine: 6
		reload: 1.98
		range: 18
]

{ #category : 'weapons' }
CGThatGamePistols >> tacticalM1911 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Tactical M1911'
		damage: 117435.5
		rpm: 310
		magazine: 7
		reload: 2.33
		range: 12
]

{ #category : 'weapons' }
CGThatGamePistols >> tacticalM1911Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Tactical M1911 Replica'
		damage: 117435.5
		rpm: 310
		magazine: 7
		reload: 2.33
		range: 12
]

{ #category : 'catalog building' }
CGThatGamePistols >> typeName [
	^ 'Pistol'
]

{ #category : 'weapons' }
CGThatGamePistols >> x45 [
	<weaponDefinition>
	^ self
		defineWeapon: 'X-45'
		damage: 88321
		rpm: 400
		magazine: 15
		reload: 1.99
		range: 16
]

{ #category : 'weapons' }
CGThatGamePistols >> x45Tactical [
	<weaponDefinition>
	^ self
		defineWeapon: 'X-45 Tactical'
		damage: 88321
		rpm: 400
		magazine: 15
		reload: 1.99
		range: 16
]

{ #category : 'weapons' }
CGThatGamePistols >> x45TacticalReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'X-45 Tactical Replica'
		damage: 88321
		rpm: 400
		magazine: 15
		reload: 1.99
		range: 16
]
