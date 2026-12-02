"
Authors the base weapons in this ThatGame weapon family.
"
Class {
	#name : 'CGThatGameLightMachineGuns',
	#superclass : 'CGThatGameBaseWeapons',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'catalog building' }
CGThatGameLightMachineGuns >> attributeLayout [
	^ attributes
		layoutWithInnateHeadshotDamage: 0.65
		classAttribute: 'Damage to Targets Out of Cover'
		maximum: 0.12
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> blackMarketM60E6 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Black Market M60 E6'
		damage: 65233.5
		rpm: 600
		magazine: 100
		reload: 3.85
		range: 40
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> blackMarketM60E6Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Black Market M60 E6 Replica'
		damage: 65233.5
		rpm: 600
		magazine: 100
		reload: 3.85
		range: 40
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> blackMarketRpk74 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Black Market RPK-74'
		damage: 71538
		rpm: 600
		magazine: 40
		reload: 4
		range: 30
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> blackMarketRpk74Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Black Market RPK-74 Replica'
		damage: 71538
		rpm: 600
		magazine: 40
		reload: 4
		range: 30
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> classicM60 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Classic M60'
		damage: 67711
		rpm: 600
		magazine: 100
		reload: 3.75
		range: 40
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> classicM60Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Classic M60 Replica'
		damage: 67711
		rpm: 600
		magazine: 100
		reload: 3.75
		range: 40
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> classicRpk74 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Classic RPK-74'
		damage: 71538
		rpm: 600
		magazine: 40
		reload: 4
		range: 30
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> customL86A2 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Custom L86 A2'
		damage: 61096.5
		rpm: 700
		magazine: 30
		reload: 3.18
		range: 30
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> customL86A2Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Custom L86 A2 Replica'
		damage: 61096.5
		rpm: 700
		magazine: 30
		reload: 3.18
		range: 30
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> hkGr9 [
	<weaponDefinition>
	^ self
		defineWeapon: 'HK GR9'
		damage: 49480
		rpm: 750
		magazine: 200
		reload: 3.63
		range: 35
		configure: [ :weapon | 
			weapon
				sockets: {self
							factorySocket: 'Fixed Optic'
							forMod: 'HK GR9 Built-in Scope'
							stat: 'Critical Hit Chance'
							bonus: 0.05} ]
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> infantryMg5 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Infantry MG5'
		damage: 52333.5
		rpm: 800
		magazine: 50
		reload: 3.01
		range: 35
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> infantryMg5Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Infantry MG5 Replica'
		damage: 52333.5
		rpm: 800
		magazine: 50
		reload: 3.01
		range: 35
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> iwiNegev [
	<weaponDefinition>
	^ self
		defineWeapon: 'IWI NEGEV'
		damage: 54604
		rpm: 750
		magazine: 100
		reload: 4
		range: 40
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> m249B [
	<weaponDefinition>
	^ self
		defineWeapon: 'M249 B'
		damage: 48300
		rpm: 850
		magazine: 100
		reload: 4.54
		range: 35
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> mg5 [
	<weaponDefinition>
	^ self
		defineWeapon: 'MG5'
		damage: 54322
		rpm: 800
		magazine: 50
		reload: 2.96
		range: 35
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> militaryL86Lsw [
	<weaponDefinition>
	^ self
		defineWeapon: 'Military L86 LSW'
		damage: 61096.5
		rpm: 700
		magazine: 30
		reload: 3.18
		range: 30
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> militaryM60E4 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Military M60 E4'
		damage: 65233.5
		rpm: 600
		magazine: 100
		reload: 3.85
		range: 40
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> militaryMk46 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Military MK46'
		damage: 48300
		rpm: 850
		magazine: 100
		reload: 4.54
		range: 35
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> militaryMk46Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Military MK46 Replica'
		damage: 48300
		rpm: 850
		magazine: 100
		reload: 4.54
		range: 35
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> militaryRpk74 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Military RPK-74'
		damage: 71538
		rpm: 600
		magazine: 40
		reload: 4
		range: 30
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> stonerLamg [
	<weaponDefinition>
	^ self
		defineWeapon: 'Stoner LAMG'
		damage: 62361
		rpm: 580
		magazine: 200
		reload: 3
		range: 40
		configure: [ :weapon | 
			weapon
				sockets: {self
							factorySocket: 'Fixed Muzzle'
							forMod: 'Stoner LAMG Factory Muzzle'
							stat: 'Stability'
							bonus: 0.30} ]
]

{ #category : 'weapons' }
CGThatGameLightMachineGuns >> tacticalM249Para [
	<weaponDefinition>
	^ self
		defineWeapon: 'Tactical M249 Para'
		damage: 48300
		rpm: 850
		magazine: 100
		reload: 4.54
		range: 35
]

{ #category : 'catalog building' }
CGThatGameLightMachineGuns >> typeName [
	^ 'Light Machine Gun'
]
