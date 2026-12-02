"
Builds ThatGame base weapons from the tagged definitions in each weapon family.
"
Class {
	#name : 'CGThatGameBaseWeapons',
	#superclass : 'Object',
	#instVars : [
		'catalog',
		'attributes',
		'weaponType'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'catalog building' }
CGThatGameBaseWeapons class >> defineIn: aCatalog [
	| sharedAttributes |
	sharedAttributes := CGThatGameWeaponAttributes new initializeIn: aCatalog.
	{CGThatGameAssaultRifles.
		CGThatGameLightMachineGuns.
		CGThatGameSubmachineGuns.
		CGThatGameShotguns.
		CGThatGameRifles.
		CGThatGameMarksmanRifles.
		CGThatGamePistols}
		do: [ :family | family new defineIn: aCatalog attributes: sharedAttributes ]
]

{ #category : 'catalog building' }
CGThatGameBaseWeapons class >> weaponSelectors [
	^ ((Pragma allNamed: #weaponDefinition in: self) collect: #methodSelector)
		asSortedCollection
]

{ #category : 'catalog building' }
CGThatGameBaseWeapons >> configureType [
	^ self subclassResponsibility
]

{ #category : 'catalog building' }
CGThatGameBaseWeapons >> defineIn: aCatalog attributes: sharedAttributes [
	catalog := aCatalog.
	attributes := sharedAttributes.
	self configureType.
	self class weaponSelectors do: [ :selector | self perform: selector ]
]

{ #category : 'weapon authoring' }
CGThatGameBaseWeapons >> defineWeapon: aName damage: damagePerHit rpm: roundsPerMinute magazine: rounds reload: reloadSeconds range: optimalMetres [
	^ self
		defineWeapon: aName
		damage: damagePerHit
		rpm: roundsPerMinute
		magazine: rounds
		reload: reloadSeconds
		range: optimalMetres
		configure: [ :weapon |  ]
]

{ #category : 'weapon authoring' }
CGThatGameBaseWeapons >> defineWeapon: aName damage: damagePerHit rpm: roundsPerMinute magazine: rounds reload: reloadSeconds range: optimalMetres configure: aBlock [
	| layout |
	layout := attributes
			layoutFor: weaponType
			damage: damagePerHit
			rpm: roundsPerMinute
			magazine: rounds
			reload: reloadSeconds
			range: optimalMetres.
	^ catalog
		define: CGWeapon
		named: aName
		configure: [ :weapon | 
			weapon
				type: weaponType;
				attributeLayout: layout;
				gameplayRules: {attributes damageRule}.
			aBlock value: weapon ]
]

{ #category : 'weapon authoring' }
CGThatGameBaseWeapons >> factorySocket: aMountName forMod: aModName stat: aStatName bonus: aMagnitude [
	| interface modType mod stat |
	stat := attributes named: aStatName.
	interface := catalog define: CGSocketInterface named: aMountName.
	modType := catalog
			define: CGModificationType
			named: aMountName
			configure: [ :type | type socketInterfaces: {interface} ].
	mod := catalog
			define: CGMod
			named: aModName
			configure: [ :definition | 
				definition
					type: modType;
					reusable: false;
					attributeLayout: (CGAttributeLayout
							fixed: {CGAttributeValue attribute: stat magnitude: aMagnitude}
							major: #()
							minor: #());
					gameplayRules: {CGAttributeStatModifierRule
								from: stat
								to: stat
								operation: #flat
								group: nil
								scope: CGStatScope equippedItem} ].
	^ (CGItemSocket interface: interface fixedMod: mod)
		label: aMountName;
		yourself
]

{ #category : 'catalog building' }
CGThatGameBaseWeapons >> useType: aName headshot: aHeadshotBonus classRoll: aClassRoll [
	weaponType := catalog named: aName among: catalog itemTypes.
	weaponType
		attributeLayout: (attributes layoutWithHeadshot: aHeadshotBonus classRoll: aClassRoll)
]
