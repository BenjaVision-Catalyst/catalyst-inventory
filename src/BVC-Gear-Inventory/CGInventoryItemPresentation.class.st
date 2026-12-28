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
CGInventoryItemPresentation >> appendClassifiedStats: contributions pieces: count to: rows [
	| grouped |
	grouped := OrderedDictionary new.
	(self classifiedStatsForDisplay: contributions)
		do: [ :stat |
			(grouped
				at: {stat attribute.
						stat operation.
						stat group.
						stat scope sourceType}
				ifAbsentPut: [ OrderedCollection new ]) add: stat ].
	grouped
		valuesDo: [ :stats |
			| first scope title numbers value |
			first := stats first.
			scope := first scope sourceType.
			title := first attribute label asString.
			scope ifNotNil: [ title := title , ' (' , scope label asString , ')' ].
			numbers := (stats size = 1
					or: [ stats size = 2
							and: [ stats first magnitude = stats second magnitude
									and: [ stats first scope combatMode ~= stats second scope combatMode ] ] ])
					ifTrue: [ {self classifiedNumberLabelFor: first withMode: stats size = 1} ]
					ifFalse: [ (stats collect: [ :stat | self classifiedNumberLabelFor: stat withMode: true ])
							asArray ].
			value := ' / '
					join: (numbers collect: [ :number | self formatNumberLabel: number ]).
			rows
				add: {title.
						value.
						'stat'.
						count.
						''.
						Dictionary new
							at: 'numberLabels' put: numbers;
							yourself} ]
]

{ #category : 'private' }
CGInventoryItemPresentation >> attributeRowFor: value maximum: maximum [
	| label number |
	label := value attribute label asString.
	label = 'Weapon Damage Bonus' ifTrue: [ label := 'Weapon Damage' ].
	number := self numberLabelFor: value signed: true.
	^ {label.
		self formatNumberLabel: number.
		value magnitude.
		value attribute statIdentityKey = #utility
			ifTrue: [ nil ]
			ifFalse: [ maximum ].
		self categoryFor: value attribute.
		value attribute identifier asString.
		Dictionary new
			at: 'numberLabels' put: {number};
			yourself}
]

{ #category : 'private' }
CGInventoryItemPresentation >> categoryFor: attribute [
	| key |
	key := attribute statIdentityKey.
	(#(armour armourKitCapacity armourOnKill armourOnKillAmount armourRegeneration armourRegenerationRate bleedResistance blindResistance burnResistance deafResistance disorientResistance disruptResistance ensnareResistance explosiveResistance explosiveStaggerResistance hazardProtection health protectionFromElites pulseResistance shockResistance)
		includes: key) ifTrue: [ ^ 'defensive' ].
	(#(gadgetActiveRegenerationBonus gadgetAmmoBonus gadgetDamage gadgetDamageBonus gadgetDuration gadgetDurationBonus gadgetEfficiency gadgetHaste gadgetHealth gadgetHealthBonus gadgetRange gadgetRangeBonus gadgetRepair gadgetRepairBonus gadgetTier statusEffects utility)
		includes: key) ifTrue: [ ^ 'utility' ].
	(#(accuracy bleedDamage burnDamage criticalHitChance criticalHitDamage damageDealt damageTaken damageToArmour damageToTargetsOutOfCover explosiveDamage grenadeDamage headshotDamage healthDamage intrinsicWeaponDamageBonus magazineSizeBonus meleeDamage meleeDamageBonus optimalRangeBonus rateOfFireBonus reloadSpeed stability swapSpeed weaponDamage weaponDamageBonus weaponHandling)
		includes: key) ifTrue: [ ^ 'offensive' ].
	^ ''
]

{ #category : 'formatting' }
CGInventoryItemPresentation >> classifiedNumberLabelFor: stat withMode: showMode [
	| descriptor mode |
	descriptor := stat operation = #groupBonus
			ifTrue: [ {stat magnitude.
					'percent'.
					''.
					''.
					true} ]
			ifFalse: [ self
					numberLabelFor: (CGAttributeValue attribute: stat attribute magnitude: stat magnitude)
					signed: true ].
	mode := stat scope combatMode.
	(showMode and: [ mode notNil ])
		ifTrue: [ descriptor at: 4 put: (mode = #pvp ifTrue: [ 'PvP ' ] ifFalse: [ 'PvE ' ]) ].
	^ descriptor
]

{ #category : 'private' }
CGInventoryItemPresentation >> classifiedScope: scope matches: otherScope [
	^ scope sourceType == otherScope sourceType
		and: [ scope combatMode == otherScope combatMode
				and: [ scope recipient == otherScope recipient
						and: [ scope localToOrigin = otherScope localToOrigin ] ] ]
]

{ #category : 'inspector' }
CGInventoryItemPresentation >> classifiedSectionFor: set [
	| rows slots thresholds |
	rows := OrderedCollection new.
	slots := set memberTypes collect: [ :type | self classifiedSlotFor: type ].
	slots ifEmpty: [ slots := #('Mask' 'Chest' 'Backpack' 'Gloves' 'KneePads') ].
	slots
		do: [ :slot |
			rows
				add: {slot.
						slot.
						'slot'.
						0.
						slot} ].
	thresholds := (set pieceBonuses collect: #requiredPieces) asSet sorted.
	thresholds
		do: [ :count |
			rows
				add: {count asString , ' pieces'.
						''.
						'threshold'.
						count.
						''}.
			(set pieceBonuses select: [ :bonus | bonus requiredPieces = count ])
				do: [ :bonus |
					bonus attributes
						do: [ :value |
							| attribute |
							attribute := self attributeRowFor: value maximum: nil.
							rows
								add: {value attribute label asString.
										attribute second.
										'stat'.
										count.
										''.
										attribute last} ].
					self
						appendClassifiedStats: bonus statContributions
						pieces: count
						to: rows.
					bonus talents
						do: [ :talent |
							rows
								add: {talent label asString.
										(CGInventoryTalentDescription for: talent)
											ifNil: [ '' ]
											ifNotNil: #asString.
										'talent'.
										count.
										''} ] ] ].
	^ {'classifiedSet'.
		set label asString.
		rows asArray.
		set identifier asString}
]

{ #category : 'private' }
CGInventoryItemPresentation >> classifiedSlotFor: itemType [
	^ itemType label = 'Kneepads'
		ifTrue: [ 'KneePads' ]
		ifFalse: [ itemType label asString ]
]

{ #category : 'private' }
CGInventoryItemPresentation >> classifiedStatsForDisplay: contributions [
	| visible bundles |
	visible := OrderedCollection newFrom: contributions.
	bundles := contributions
			select: [ :stat | 
				stat attribute statIdentityKey = #gadgetEfficiency
					and: [ stat operation = #flat ] ].
	bundles
		do: [ :efficiency | 
			| components |
			components := #(#(#gadgetDamage #groupBonus #gadgetBonusGroup) #(#gadgetRepair #groupBonus #gadgetBonusGroup) #(#gadgetDuration #groupBonus #gadgetDurabilityGroup) #(#gadgetHealth #groupBonus #gadgetDurabilityGroup) #(#gadgetHaste #flat nil) #(#statusEffects #flat nil))
					collect: [ :spec | 
						visible
							detect: [ :stat | 
								stat attribute statIdentityKey = spec first
									and: [ stat operation = spec second
											and: [ (stat group ifNotNil: #statIdentityKey) = spec third
													and: [ stat magnitude = efficiency magnitude
															and: [ self classifiedScope: stat scope matches: efficiency scope ] ] ] ] ]
							ifNone: [ nil ] ].
			(components noneSatisfy: #isNil) ifTrue: [ visible removeAll: components ] ].
	^ visible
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
		select: [ :value | value attribute statIdentityKey = #utility ]
]

{ #category : 'private' }
CGInventoryItemPresentation >> formatCompactPoints: magnitude [
	^ magnitude abs >= 1000
		ifTrue: [ (magnitude / 1000 printShowingDecimalPlaces: 1) , 'k' ]
		ifFalse: [ magnitude rounded asString ]
]

{ #category : 'formatting' }
CGInventoryItemPresentation >> formatNumberLabel: descriptor [
	| magnitude style text |
	magnitude := descriptor first.
	style := descriptor second.
	text := style = 'percent'
			ifTrue: [ | rounded |
				rounded := magnitude * 100 printShowingDecimalPlaces: 1.
				(rounded endsWith: '.0') ifTrue: [ rounded := rounded allButLast: 2 ].
				rounded , '%' ]
			ifFalse: [ style = 'compact'
					ifTrue: [ self formatCompactPoints: magnitude ]
					ifFalse: [ magnitude = magnitude rounded
							ifTrue: [ magnitude rounded asString ]
							ifFalse: [ magnitude printShowingDecimalPlaces: 2 ] ] ].
	(descriptor fifth and: [ magnitude > 0 ]) ifTrue: [ text := '+' , text ].
	^ descriptor fourth , text , descriptor third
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
	item classifiedSet
		ifNotNil: [ :set | result at: 'classifiedSetKey' put: set label asString ].
	self isClassifiedSubstitute
		ifTrue: [ result at: 'classifiedSetSubstitute' put: true ].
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
	item isWeapon
		ifTrue: [ instance weaponModelAssetPath
				ifNotNil: [ :path | result at: 'weaponModelAsset' put: path ] ].
	((item isKindOf: CGTool)
		and: [ item isWeapon not and: [ item catalogKey notNil ] ])
		ifTrue: [
			result at: 'handheldToolId' put: item catalogKey asString.
			instance fixedAttributes
				detect: [ :value | value attribute statIdentityKey = #optimalRange
					and: [ value attribute unit = #metres ] ]
				ifFound: [ :range | result at: 'optimalRangeMetres' put: range magnitude asFloat ] ].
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
	definition classifiedSet
		ifNotNil: [ :set | sections add: (self classifiedSectionFor: set) ].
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
								(CGInventoryTalentDescription for: talent)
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

{ #category : 'private' }
CGInventoryItemPresentation >> isClassifiedSubstitute [
	instance item isGear ifFalse: [ ^ false ].
	CGGearSet new
		gameplayRulesOf: instance
		do: [ :rule :origin | rule substitutesForEveryClassifiedSet ifTrue: [ ^ true ] ].
	^ false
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

{ #category : 'formatting' }
CGInventoryItemPresentation >> numberLabelFor: value signed: signed [
	| unit suffix style |
	unit := value attribute unit.
	style := 'points'.
	unit = #fraction ifTrue: [ style := 'percent' ].
	(unit = #pointsPerSecond
		or: [ unit = #points
				and: [ #('Health' 'Gadget Health') includes: value attribute label ] ])
		ifTrue: [ style := 'compact' ].
	suffix := unit = #pointsPerSecond
			ifTrue: [ '/s' ]
			ifFalse: [ | index |
				index := #(#seconds #metres #roundsPerMinute #rounds #metresPerSecond #hitPointsPerSecond #degrees #multiplier)
						indexOf: unit.
				index = 0
					ifTrue: [ '' ]
					ifFalse: [ #(' s' ' m' ' RPM' ' rounds' ' m/s' ' HP/s' '°' '×') at: index ] ].
	^ {value magnitude.
		style.
		suffix.
		''.
		signed}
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
	| label number |
	label := value attribute label asString.
	label = 'Weapon Damage' ifTrue: [ label := 'Damage' ].
	label = 'Rate of Fire' ifTrue: [ label := 'Fire rate' ].
	label = 'Magazine Capacity' ifTrue: [ label := 'Magazine' ].
	label = 'Reload Time' ifTrue: [ label := 'Reload time' ].
	number := self numberLabelFor: value signed: false.
	^ {label.
		self formatNumberLabel: number.
		Dictionary new
			at: 'numberLabels' put: {number};
			yourself}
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
	result addAll: self weaponCardStats.
	^ result
]

{ #category : 'projection' }
CGInventoryItemPresentation >> weaponCardStats [
	| fields |
	fields := Dictionary new.
	instance item isWeapon ifFalse: [ ^ fields ].
	#(#(#weaponDamage 'damagePerShot') #(#rateOfFire 'roundsPerMinute') #(#magazineCapacity 'magazineCapacity'))
		do: [ :spec | 
			instance fixedAttributes
				detect: [ :value | value attribute statIdentityKey = spec first ]
				ifFound: [ :value | fields at: spec second put: value magnitude ] ].
	^ fields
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
	| preferred ordered |
	preferred := #(weaponDamage rateOfFire magazineCapacity optimalRange reloadTime).
	ordered := OrderedCollection new.
	preferred
		do: [ :key | 
			values
				do: [ :value | 
					value attribute statIdentityKey = key
						ifTrue: [ ordered add: (self statRowFor: value) ] ] ].
	(values
		reject: [ :value | preferred includes: value attribute statIdentityKey ])
		do: [ :value | ordered add: (self statRowFor: value) ].
	^ ordered
]
