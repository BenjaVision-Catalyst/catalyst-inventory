"
Projects a persisted Gear instance into Inventory tile fields and inspector sections.
"
Class {
	#name : 'CGInventoryItemPresentation',
	#superclass : 'Object',
	#instVars : [
		'row',
		'instance'
	],
	#category : 'BVC-Gear-Inventory',
	#package : 'BVC-Gear-Inventory'
}

{ #category : 'instance creation' }
CGInventoryItemPresentation class >> on: aRow [
	^ self new initializeOn: aRow
]

{ #category : 'private' }
CGInventoryItemPresentation >> attributeRowFor: value maximum: maximum [
	| label text |
	label := value attribute label asString.
	label = 'Weapon Damage Bonus' ifTrue: [ label := 'Weapon Damage' ].
	text := self formatValue: value.
	value magnitude > 0 ifTrue: [ text := '+' , text ].
	^ {label.
		text.
		value magnitude.
		label = 'Utility' ifTrue: [ nil ] ifFalse: [ maximum ].
		self categoryFor: value attribute.
		value attribute identifier asString}
]

{ #category : 'private' }
CGInventoryItemPresentation >> categoryFor: attribute [
	| label |
	label := attribute label asString asLowercase.
	((label beginsWith: 'armour')
		or: [ (label endsWith: 'resistance')
				or: [ #('health' 'hazard protection' 'protection from elites') includes: label ] ])
		ifTrue: [ ^ 'defensive' ].
	((label beginsWith: 'gadget')
		or: [ #('utility' 'status effects' 'repair skills') includes: label ])
		ifTrue: [ ^ 'utility' ].
	((label includesSubstring: 'damage')
		or: [ (label beginsWith: 'critical hit')
				or: [ #('accuracy' 'stability' 'weapon handling' 'reload speed' 'swap speed' 'magazine size bonus' 'rate of fire bonus' 'optimal range bonus')
						includes: label ] ]) ifTrue: [ ^ 'offensive' ].
	^ ''
]

{ #category : 'private' }
CGInventoryItemPresentation >> coreRowsWithFixed: fixedCores [
	| rows |
	rows := (instance majorAttributeRolls
			collect: [ :roll | self rollRowFor: roll ])
			, (fixedCores
					collect: [ :value | self attributeRowFor: value maximum: value magnitude ]).
	(row isModItem
		and: [ rows isEmpty and: [ instance minorAttributeRolls isEmpty ] ])
		ifTrue: [ ^ instance attributeValues
				collect: [ :value | self attributeRowFor: value maximum: nil ] ].
	^ rows
]

{ #category : 'inspector' }
CGInventoryItemPresentation >> damageFalloffSection [
	| preview context curve |
	(instance item isKindOf: CGTool) ifFalse: [ ^ nil ].
	(instance authoredDamageFalloffForAmmunitionProfile: nil) ifNil: [ ^ nil ].
	preview := CGGearSet equippedItems: {instance}.
	context := CGWeaponStatContext sourceItem: instance recipient: #wearer.
	curve := preview resolvedDamageFalloffIn: context ammunitionProfile: nil.
	^ curve
		ifNotNil: [ {'falloff'.
				'Damage Drop Off'.
				curve points
					collect: [ :point |
						{point first asString.
							(point second * 100) asFloat.
							point first asFloat} ]} ]
]

{ #category : 'private' }
CGInventoryItemPresentation >> fixedCoreValues [
	instance item isGear ifFalse: [ ^ #() ].
	^ instance fixedAttributes
		select: [ :value | value attribute unit = #count and: [ value attribute label = 'Utility' ] ]
]

{ #category : 'private' }
CGInventoryItemPresentation >> formatCompactPoints: magnitude [
	^ magnitude abs >= 1000
		ifTrue: [ (magnitude / 1000 printShowingDecimalPlaces: 1) , 'K' ]
		ifFalse: [ magnitude rounded asString ]
]

{ #category : 'private' }
CGInventoryItemPresentation >> formatValue: value [
	| magnitude unit suffix text |
	magnitude := value magnitude.
	unit := value attribute unit.
	unit = #fraction
		ifTrue: [ ^ (magnitude * 100 printShowingDecimalPlaces: 1) , '%' ].
	unit = #pointsPerSecond
		ifTrue: [ ^ (self formatCompactPoints: magnitude) , '/s' ].
	(unit = #points
		and: [ #('Health' 'Gadget Health') includes: value attribute label ])
		ifTrue: [ ^ self formatCompactPoints: magnitude ].
	suffix := (#(#seconds #metres #roundsPerMinute #rounds #metresPerSecond #hitPointsPerSecond #degrees #multiplier)
			indexOf: unit)
			in: [ :index |
				index = 0
					ifTrue: [ '' ]
					ifFalse: [ #(' s' ' m' ' RPM' ' rounds' ' m/s' ' HP/s' '°' '×') at: index ] ].
	text := magnitude = magnitude rounded
			ifTrue: [ magnitude rounded asString ]
			ifFalse: [ magnitude printShowingDecimalPlaces: 2 ].
	^ text , suffix
]

{ #category : 'projection' }
CGInventoryItemPresentation >> identityFields [
	| result item armor |
	item := instance item.
	result := Dictionary new
			at: 'inspectorCategory' put: instance type label asString;
			yourself.
	item setMembership
		ifNotNil: [ :set | result at: 'inspectorManufacturer' put: set label asString ].
	item isGear
		ifTrue: [ armor := instance armorAtExpertiseLevel: (row expertiseLevel ifNil: [ 0 ]).
			armor
				ifNotNil: [ result at: 'gearLevel' put: instance normalizedItemLevel asFloat.
					result at: 'inspectorArmour' put: armor identityArmor.
					result at: 'itemArmor' put: armor totalArmor ] ].
	(item isWeapon
		and: [ instance fixedAttributes
				anySatisfy: [ :value | value attribute unit = #rounds ] ])
		ifTrue: [ result at: 'inspectorConsumableIcon' put: 'cartridge' ].
	^ result
]

{ #category : 'initialization' }
CGInventoryItemPresentation >> initializeOn: aRow [
	row := aRow.
	instance := row carriedObject.
	^ self
]

{ #category : 'projection' }
CGInventoryItemPresentation >> inspectorSections [
	| sections definition stats slots fixedCores |
	sections := OrderedCollection new.
	definition := instance item.
	fixedCores := self fixedCoreValues.
	stats := instance fixedAttributes
			reject: [ :value | fixedCores includes: value ].
	(definition isWeapon and: [ stats notEmpty ])
		ifTrue: [ sections
				add: {'stats'.
						'Core Stats'.
						self weaponStatRowsFor: stats} ]
		ifFalse: [ (stats notEmpty and: [ row isModItem not ])
				ifTrue: [ sections
						add: {'stats'.
								'Stats'.
								stats collect: [ :value | self statRowFor: value ]} ] ].
	self weaponHandlingSection ifNotNil: [ :section | sections add: section ].
	self damageFalloffSection ifNotNil: [ :section | sections add: section ].
	(self coreRowsWithFixed: fixedCores)
		ifNotEmpty: [ :rows |
			sections
				add: {'primary'.
						'Core Attribute'.
						rows} ].
	instance minorAttributeRolls
		ifNotEmpty: [ :rolls |
			sections
				add: {'modifiers'.
						'Attributes'.
						rolls collect: [ :roll | self rollRowFor: roll ]} ].
	slots := self socketRows.
	slots
		ifNotEmpty: [ sections
				add: {'slots'.
						'Mods'.
						slots} ].
	self talentsForDisplay
		ifNotEmpty: [ :talents |
			sections
				add: {'talent'.
						'Talent'.
						talents
							flatCollect: [ :talent |
								talent comment
									ifNil: [ {{'Name'.
												talent label asString}} ]
									ifNotNil: [ :comment |
										{{'Name'.
												talent label asString}.
											{'Comment'.
												comment asString}} ] ]} ].
	^ sections
]

{ #category : 'projection' }
CGInventoryItemPresentation >> isAvailable [
	^ (instance isKindOf: CGItemInstance)
		and: [ instance item notNil and: [ instance type notNil ] ]
]

{ #category : 'projection' }
CGInventoryItemPresentation >> modSlots [
	| slots captured |
	captured := (row isKindOf: CIInventoryEquipmentSummary)
			ifTrue: [ row modSlots ]
			ifFalse: [ #() ].
	slots := instance sockets
			collect: [ :socket |
				| id existing fitting |
				id := socket identifier asString.
				existing := captured
						detect: [ :slot | slot slotIdentifier = id ]
						ifNone: [ nil ].
				fitting := instance fittingAt: socket.
				fitting
					ifNil: [ existing ifNil: [ CIInventoryModSlotSummary slot: id equippedMod: nil ] ]
					ifNotNil: [ CIInventoryModSlotSummary
							slot: id
							equippedMod: fitting modDefinition identifier asString ] ].
	^ slots
		, (captured
				reject: [ :slot | slots anySatisfy: [ :each | each slotIdentifier = slot slotIdentifier ] ])
]

{ #category : 'private' }
CGInventoryItemPresentation >> rollRowFor: roll [
	^ self attributeRowFor: roll value maximum: roll generationMaximum
]

{ #category : 'private' }
CGInventoryItemPresentation >> socketRows [
	^ self modSlots
		collect: [ :slot |
			| socket fitting label modName |
			socket := instance sockets
					detect: [ :each | each identifier asString = slot slotIdentifier ]
					ifNone: [ nil ].
			fitting := socket ifNotNil: [ instance fittingAt: socket ].
			label := socket
					ifNil: [ slot slotIdentifier ]
					ifNotNil: [ socket label asString ].
			modName := fitting
					ifNil: [ slot equippedModIdentifier ifNil: [ 'Empty' ] ]
					ifNotNil: [ fitting modDefinition label asString ].
			{label.
				modName} ]
]

{ #category : 'private' }
CGInventoryItemPresentation >> statRowFor: value [
	| label |
	label := value attribute label asString.
	label = 'Weapon Damage' ifTrue: [ label := 'Damage' ].
	label = 'Rate of Fire' ifTrue: [ label := 'Fire rate' ].
	label = 'Magazine Capacity' ifTrue: [ label := 'Magazine' ].
	label = 'Reload Time' ifTrue: [ label := 'Reload time' ].
	^ {label.
		self formatValue: value}
]

{ #category : 'projection' }
CGInventoryItemPresentation >> summary [
	^ instance item comment ifNil: [ '' ] ifNotNil: #asString
]

{ #category : 'private' }
CGInventoryItemPresentation >> talentsForDisplay [
	| talents set upgrade |
	talents := instance talents.
	set := instance setMembership.
	set ifNil: [ ^ talents ].
	upgrade := set slotUpgrades
			detect: [ :candidate | candidate itemType == instance type ]
			ifNone: [ ^ talents ].
	(talents identityIncludes: upgrade talent) ifTrue: [ ^ talents ].
	^ talents copyWith: upgrade talent
]

{ #category : 'private' }
CGInventoryItemPresentation >> tileAttributeValues [
	^ (instance majorAttributeRolls collect: #value) , self fixedCoreValues
		, (instance minorAttributeRolls collect: #value)
]

{ #category : 'projection' }
CGInventoryItemPresentation >> tileFields [
	| result groups |
	result := Dictionary new.
	(instance tier notNil and: [ instance tier number > 0 ])
		ifTrue: [ result at: 'tierId' put: instance tier number ].
	instance item setMembership
		ifNotNil: [ :set | result at: 'brandIdentifier' put: set identifier asString ].
	self talentsForDisplay
		ifNotEmpty: [ :talents | result at: 'talentIdentifier' put: talents first identifier asString ].
	groups := self tileAttributeValues
			groupedBy: [ :value | self categoryFor: value attribute ].
	#('offensive' 'defensive' 'utility')
		do: [ :category |
			(groups at: category ifAbsent: [ #() ])
				ifNotEmpty: [ :values |
					result
						at: category , 'Attributes'
						put: (values collect: [ :value | value attribute identifier asString ]) asArray ] ].
	row isModItem ifTrue: [ result at: 'presentationKind' put: 'mod' ].
	^ result
]

{ #category : 'inspector' }
CGInventoryItemPresentation >> weaponHandlingSection [
	| preview context handling |
	instance item isWeapon ifFalse: [ ^ nil ].
	preview := CGGearSet equippedItems: {instance}.
	context := CGWeaponStatContext sourceItem: instance recipient: #wearer.
	handling := preview effectiveWeaponHandlingIn: context.
	^ handling
		ifNotNil: [ {'meters'.
				'Weapon Handling'.
				{{'Accuracy'.
						handling accuracy asFloat.
						CGWeaponHandling maximum}.
					{'Stability'.
						handling stability asFloat.
						CGWeaponHandling maximum}}} ]
]

{ #category : 'private' }
CGInventoryItemPresentation >> weaponStatRowsFor: values [
	| rows byLabel ordered |
	rows := values collect: [ :value | self statRowFor: value ].
	byLabel := Dictionary new.
	rows do: [ :entry | byLabel at: entry first put: entry ].
	ordered := OrderedCollection new.
	#('Damage' 'Fire rate' 'Magazine' 'Optimal Range' 'Reload time')
		do: [ :label |
			(byLabel removeKey: label ifAbsent: [ nil ])
				ifNotNil: [ :entry | ordered add: entry ] ].
	ordered addAll: (rows select: [ :entry | byLabel includesKey: entry first ]).
	^ ordered
]
