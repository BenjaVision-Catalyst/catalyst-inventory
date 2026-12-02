"
Provides the shared attributes, rolls and layouts used when authoring ThatGame base weapons.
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
		'minorRules',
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
	minorRules := {self roll: 'Damage to Armour' maximum: 0.06.
			self roll: 'Critical Hit Chance' maximum: 0.095.
			self roll: 'Health Damage' maximum: 0.095.
			self roll: 'Damage to Targets Out of Cover' maximum: 0.10.
			self roll: 'Headshot Damage' maximum: 0.10.
			self roll: 'Critical Hit Damage' maximum: 0.10.
			self roll: 'Reload Speed' maximum: 0.12.
			self roll: 'Stability' maximum: 0.12.
			self roll: 'Accuracy' maximum: 0.12.
			self roll: 'Optimal Range Bonus' maximum: 0.24.
			self roll: 'Magazine Size Bonus' maximum: 0.125.
			self roll: 'Rate of Fire Bonus' maximum: 0.05.
			self roll: 'Swap Speed' maximum: 0.15}.
	minorPool := catalog
			define: CGAttributePool
			named: 'Weapon Minor Attributes'
			configure: [ :pool | minorRules do: [ :rule | pool add: rule attribute ] ]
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

{ #category : 'rolls' }
CGThatGameWeaponAttributes >> layoutWithHeadshot: aHeadshotBonus classRoll: aClassRoll [
	| major allowedMinorRules |
	major := OrderedCollection
			with: (CGAttributeSlot
					rules: {CGAttributeRollRule attribute: damageBonus maximum: 0.15}).
	aClassRoll ifNotNil: [ major add: (CGAttributeSlot rules: {aClassRoll}) ].
	allowedMinorRules := aClassRoll
			ifNil: [ minorRules ]
			ifNotNil: [ minorRules reject: [ :rule | rule attribute == aClassRoll attribute ] ].
	^ CGAttributeLayout
		fixed: {CGAttributeValue attribute: headshotDamage magnitude: aHeadshotBonus}
		major: major
		minor: {CGAttributeSlot pool: minorPool rules: allowedMinorRules}
]

{ #category : 'attributes' }
CGThatGameWeaponAttributes >> named: aName [
	^ catalog named: aName among: catalog attributes
]

{ #category : 'rolls' }
CGThatGameWeaponAttributes >> roll: aName maximum: aMaximum [
	^ CGAttributeRollRule attribute: (self named: aName) maximum: aMaximum
]
