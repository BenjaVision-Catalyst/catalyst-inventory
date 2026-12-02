"
Authors the base weapons in this ThatGame weapon family.
"
Class {
	#name : 'CGThatGameMarksmanRifles',
	#superclass : 'CGThatGameBaseWeapons',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'catalog building' }
CGThatGameMarksmanRifles >> attributeLayout [
	^ attributes
		layoutWithInnateHeadshotDamage: 0
		classAttribute: 'Headshot Damage'
		maximum: 1.11
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> classicM44Carbine [
	<weaponDefinition>
	^ self
		defineWeapon: 'Classic M44 Carbine'
		damage: 433563.5
		rpm: 55
		magazine: 5
		reload: 4.29
		range: 50
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> classicM44CarbineReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Classic M44 Carbine Replica'
		damage: 433563.5
		rpm: 55
		magazine: 5
		reload: 4.29
		range: 50
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> covertSrs [
	<weaponDefinition>
	^ self
		defineWeapon: 'Covert SRS'
		damage: 409357
		rpm: 60
		magazine: 7
		reload: 4.29
		range: 60
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> customM44 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Custom M44'
		damage: 417692
		rpm: 55
		magazine: 5
		reload: 4.29
		range: 50
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> g28 [
	<weaponDefinition>
	^ self
		defineWeapon: 'G28'
		damage: 206425
		rpm: 180
		magazine: 20
		reload: 3.6
		range: 50
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> huntingM44 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Hunting M44'
		damage: 428664
		rpm: 55
		magazine: 5
		reload: 4.29
		range: 50
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> m700Carbon [
	<weaponDefinition>
	^ self
		defineWeapon: 'M700 Carbon'
		damage: 412516
		rpm: 55
		magazine: 7
		reload: 3.98
		range: 50
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> m700CarbonReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'M700 Carbon Replica'
		damage: 412516
		rpm: 55
		magazine: 7
		reload: 3.96
		range: 50
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> m700Tactical [
	<weaponDefinition>
	^ self
		defineWeapon: 'M700 Tactical'
		damage: 412516
		rpm: 55
		magazine: 7
		reload: 3.98
		range: 50
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> model700 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Model 700'
		damage: 441569.5
		rpm: 55
		magazine: 7
		reload: 7.05
		range: 50
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> model700Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'Model 700 Replica'
		damage: 441569.5
		rpm: 55
		magazine: 7
		reload: 7.05
		range: 50
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> paratrooperSvd [
	<weaponDefinition>
	^ self
		defineWeapon: 'Paratrooper SVD'
		damage: 156662.5
		rpm: 260
		magazine: 10
		reload: 2.85
		range: 50
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> socomMk20Ssr [
	<weaponDefinition>
	^ self
		defineWeapon: 'SOCOM Mk20 SSR'
		damage: 145850
		rpm: 275
		magazine: 20
		reload: 4.99
		range: 55
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> socomMk20SsrReplica [
	<weaponDefinition>
	^ self
		defineWeapon: 'SOCOM MK20 SSR Replica'
		damage: 145850
		rpm: 275
		magazine: 20
		reload: 4.99
		range: 55
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> sr1 [
	<weaponDefinition>
	^ self
		defineWeapon: 'SR-1'
		damage: 409357
		rpm: 60
		magazine: 5
		reload: 3.15
		range: 50
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> sr1Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'SR-1 Replica'
		damage: 409357
		rpm: 60
		magazine: 5
		reload: 3.15
		range: 50
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> srsA1 [
	<weaponDefinition>
	^ self
		defineWeapon: 'SRS A1'
		damage: 409357
		rpm: 60
		magazine: 7
		reload: 4.29
		range: 60
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> srsA1Replica [
	<weaponDefinition>
	^ self
		defineWeapon: 'SRS A1 Replica'
		damage: 409357
		rpm: 60
		magazine: 7
		reload: 4.29
		range: 60
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> surplusSvd [
	<weaponDefinition>
	^ self
		defineWeapon: 'Surplus SVD'
		damage: 156662.5
		rpm: 260
		magazine: 10
		reload: 2.85
		range: 50
]

{ #category : 'weapons' }
CGThatGameMarksmanRifles >> tactical308 [
	<weaponDefinition>
	^ self
		defineWeapon: 'Tactical .308'
		damage: 403809.5
		rpm: 90
		magazine: 7
		reload: 3.04
		range: 50
]

{ #category : 'catalog building' }
CGThatGameMarksmanRifles >> typeName [
	^ 'Marksman Rifle'
]
