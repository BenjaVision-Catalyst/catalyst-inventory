"
Provides the shared attributes, slot maximums and layouts for ThatGame base weapons.
"
Class {
	#name : 'CGThatGameWeaponAttributes',
	#superclass : 'Object',
	#instVars : [
		'catalog',
		'baseDamage',
		'rateOfFire',
		'magazineCapacity',
		'reloadTime',
		'optimalRange',
		'headshotDamage',
		'damageBonus',
		'minorPool',
		'minorMaximums',
		'damageRule'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'calculation' }
CGThatGameWeaponAttributes >> damageRule [
	^ damageRule
]

{ #category : 'attributes' }
CGThatGameWeaponAttributes >> defineAttributes [
	#('Weapon Damage Bonus' 'Health Damage' 'Damage to Targets Out of Cover' 'Damage to Armour' 'Reload Speed' 'Stability' 'Accuracy' 'Optimal Range Bonus' 'Magazine Size Bonus' 'Rate of Fire Bonus' 'Swap Speed')
		do: [ :name | 
			catalog
				define: CGAttribute
				named: name
				configure: [ :attribute | attribute unit: #fraction ] ]
]

{ #category : 'calculation' }
CGThatGameWeaponAttributes >> defineDamageRule [
	| group |
	group := catalog named: 'Weapon Damage' among: catalog calculationGroups.
	damageRule := CGAttributeStatModifierRule
			from: damageBonus
			to: baseDamage
			operation: #groupBonus
			group: group
			scope: CGStatScope equippedItem
]

{ #category : 'rolls' }
CGThatGameWeaponAttributes >> defineMinorPool [
	minorMaximums := {(self named: 'Damage to Armour') -> 0.06.
			(self named: 'Critical Hit Chance') -> 0.095.
			(self named: 'Health Damage') -> 0.095.
			(self named: 'Damage to Targets Out of Cover') -> 0.10.
			(self named: 'Headshot Damage') -> 0.10.
			(self named: 'Critical Hit Damage') -> 0.10.
			(self named: 'Reload Speed') -> 0.12.
			(self named: 'Stability') -> 0.12.
			(self named: 'Accuracy') -> 0.12.
			(self named: 'Optimal Range Bonus') -> 0.24.
			(self named: 'Magazine Size Bonus') -> 0.125.
			(self named: 'Rate of Fire Bonus') -> 0.05.
			(self named: 'Swap Speed') -> 0.15}.
	minorPool := catalog
			define: CGAttributePool
			named: 'Weapon Minor Attributes'
			configure: [ :pool | minorMaximums do: [ :entry | pool add: entry key ] ]
]

{ #category : 'initialization' }
CGThatGameWeaponAttributes >> initializeIn: aCatalog [
	catalog := aCatalog.
	self defineAttributes.
	baseDamage := self named: 'Weapon Damage'.
	rateOfFire := self named: 'Rate of Fire'.
	magazineCapacity := self named: 'Magazine Capacity'.
	reloadTime := self named: 'Reload Time'.
	optimalRange := self named: 'Optimal Range'.
	headshotDamage := self named: 'Headshot Damage'.
	damageBonus := self named: 'Weapon Damage Bonus'.
	self defineMinorPool.
	self defineDamageRule.
	^ self
]

{ #category : 'attributes' }
CGThatGameWeaponAttributes >> layoutFor: aType damage: damagePerHit rpm: roundsPerMinute magazine: rounds reload: reloadSeconds range: optimalMetres [
	| typeLayout fixed |
	typeLayout := aType attributeLayout.
	fixed := {CGAttributeValue attribute: baseDamage magnitude: damagePerHit.
			CGAttributeValue attribute: rateOfFire magnitude: roundsPerMinute.
			CGAttributeValue attribute: magazineCapacity magnitude: rounds.
			CGAttributeValue attribute: reloadTime magnitude: reloadSeconds.
			CGAttributeValue attribute: optimalRange magnitude: optimalMetres}.
	^ CGAttributeLayout
		fixed: fixed , typeLayout fixedValues
		major: typeLayout majorSlots
		minor: typeLayout minorSlots
]

{ #category : 'attributes' }
CGThatGameWeaponAttributes >> layoutWithInnateHeadshotDamage: aBonus [
	^ self
		layoutWithInnateHeadshotDamage: aBonus
		classAttribute: nil
		maximum: nil
]

{ #category : 'attributes' }
CGThatGameWeaponAttributes >> layoutWithInnateHeadshotDamage: aBonus classAttribute: aName maximum: aMaximum [
	| majorSlots classAttribute minorLimits |
	classAttribute := aName ifNotNil: [ self named: aName ].
	majorSlots := OrderedCollection
			with: (CGAttributeSlot attribute: damageBonus maximum: 0.15).
	classAttribute
		ifNotNil: [ majorSlots add: (CGAttributeSlot attribute: classAttribute maximum: aMaximum) ].
	minorLimits := minorMaximums reject: [ :entry | entry key == classAttribute ].
	^ CGAttributeLayout
		fixed: {CGAttributeValue attribute: headshotDamage magnitude: aBonus}
		major: majorSlots
		minor: {CGAttributeSlot pool: minorPool maximums: minorLimits}
]

{ #category : 'attributes' }
CGThatGameWeaponAttributes >> named: aName [
	^ catalog named: aName among: catalog attributes
]
