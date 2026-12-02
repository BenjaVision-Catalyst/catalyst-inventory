Class {
	#name : 'CIInventoryReadStore',
	#superclass : 'Object',
	#instVars : [
		'rowsByOwner',
		'modStorageAllowancesByOwner',
		'specializationsByOwner'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'accessing' }
CIInventoryReadStore class >> defaultModStorageAllowance [
	^ 100
]

{ #category : 'reading' }
CIInventoryReadStore >> allRowsForOwner: identity [
	self validateOwner: identity.
	^ (rowsByOwner at: identity ifAbsent: [ #() ]) copy
]

{ #category : 'carried objects' }
CIInventoryReadStore >> carriedObjectsForOwner: identity [
	^ ((self allRowsForOwner: identity) collect: #carriedObject) reject: #isNil
]

{ #category : 'specializations' }
CIInventoryReadStore >> claimSpecializationGadgetForPerk: perkIdentifier from: catalog forOwner: identity [
	| perk typeIdentifier type |
	perk := self
			selectedSpecializationRewardPerk: perkIdentifier
			from: catalog
			forOwner: identity.
	typeIdentifier := perk rewardIdentifier.
	type := typeIdentifier
			ifNotNil: [ catalog typeAt: typeIdentifier ifAbsent: [ nil ] ].
	(type respondsTo: #workbookVariantDefinition)
		ifFalse: [ self error: 'This perk does not grant a workbook gadget' ].
	^ self
		claimSpecializationRewardType: typeIdentifier
		values: Dictionary new
		from: catalog
		forOwner: identity
]

{ #category : 'specializations' }
CIInventoryReadStore >> claimSpecializationGrenadeForPerk: perkIdentifier from: catalog forOwner: identity [
	| perk reward |
	perk := self
			selectedSpecializationRewardPerk: perkIdentifier
			from: catalog
			forOwner: identity.
	reward := perk equipmentReward.
	(reward notNil and: [ reward kind = #grenade ])
		ifFalse: [ self error: 'This perk does not grant a specialization grenade' ].
	^ self
		claimSpecializationRewardType: perk rewardIdentifier
		values: Dictionary new
		from: catalog
		forOwner: identity
]

{ #category : 'private' }
CIInventoryReadStore >> claimSpecializationRewardType: typeIdentifier values: values from: catalog forOwner: identity [
	| owned |
	owned := (self allRowsForOwner: identity)
			detect: [ :row | row definitionIdentifier = typeIdentifier ]
			ifNone: [ nil ].
	owned ifNotNil: [ ^ owned copy ].
	^ self
		grantItem: 'specialization.reward.' , typeIdentifier
		type: typeIdentifier
		values: values
		from: catalog
		forOwner: identity
]

{ #category : 'specializations' }
CIInventoryReadStore >> claimSpecializationSidearmForPerk: perkIdentifier values: values from: catalog forOwner: identity [
	| perk reward |
	perk := self
			selectedSpecializationRewardPerk: perkIdentifier
			from: catalog
			forOwner: identity.
	reward := perk equipmentReward.
	(reward notNil and: [ reward kind = #sidearm ])
		ifFalse: [ self error: 'This perk does not grant a specialization sidearm' ].
	^ self
		claimSpecializationRewardType: perk rewardIdentifier
		values: values
		from: catalog
		forOwner: identity
]

{ #category : 'specializations' }
CIInventoryReadStore >> claimSpecializationSignatureWeaponForPerk: perkIdentifier from: catalog forOwner: identity [
	| perk reward |
	perk := self
			selectedSpecializationRewardPerk: perkIdentifier
			from: catalog
			forOwner: identity.
	reward := perk equipmentReward.
	(reward notNil and: [ reward kind = #signatureWeapon ])
		ifFalse: [ self error: 'This perk does not grant a signature weapon' ].
	^ self
		claimSpecializationRewardType: perk rewardIdentifier
		values: Dictionary new
		from: catalog
		forOwner: identity
]

{ #category : 'private' }
CIInventoryReadStore >> copyRow: row inSlot: slot outfit: isOutfit [
	| candidate |
	candidate := row copy.
	isOutfit
		ifTrue: [ candidate equippedApparelSlotIdentifier: slot ]
		ifFalse: [ candidate equippedSlotIdentifier: slot ].
	^ candidate
]

{ #category : 'private' }
CIInventoryReadStore >> equippedSlotOf: row outfit: isOutfit [
	^ isOutfit
		ifTrue: [ row equippedApparelSlotIdentifier ]
		ifFalse: [ row equippedSlotIdentifier ]
]

{ #category : 'reading' }
CIInventoryReadStore >> equippedSlotsForOwner: identity outfit: isOutfit [
	| rows slots |
	self validateOwner: identity.
	rows := rowsByOwner at: identity ifAbsent: [ ^ #() ].
	slots := OrderedCollection new.
	rows
		do: [ :row |
			| slot |
			slot := isOutfit
					ifTrue: [ (row isKindOf: CIInventoryApparelItemSummary)
							ifTrue: [ row equippedApparelSlotIdentifier ] ]
					ifFalse: [ self gearSetSlotFor: row ].
			slot
				ifNotNil: [ slots
						add: {slot.
								row itemIdentifier copy} ] ].
	^ slots asArray
]

{ #category : 'private' }
CIInventoryReadStore >> gearSetSlotFor: row [
	| slot |
	(row isKindOf: CIInventoryEquipmentSummary) ifFalse: [ ^ nil ].
	slot := row equippedSlotIdentifier.
	slot ifNil: [ ^ nil ].
	row presentationKind = 'weapon' ifTrue: [ ^ slot ].
	(#('Chest' 'Backpack' 'Gloves' 'KneePads' 'Mask' 'Watch' 'GadgetLeft' 'GadgetRight')
		includes: slot) ifTrue: [ ^ slot ].
	^ nil
]

{ #category : 'writing' }
CIInventoryReadStore >> grantGearMod: itemId definition: modId tier: tier value: value from: catalog forOwner: identity [
	| mod item |
	self validateNewItem: itemId forOwner: identity.
	mod := catalog modCatalogue definitionAt: modId.
	item := CIOwnedGearMod
			item: itemId
			fromMod: mod
			tier: tier
			value: value.
	^ self storeGeneratedItem: item forOwner: identity
]

{ #category : 'writing' }
CIInventoryReadStore >> grantItem: itemIdentifier type: typeIdentifier values: values from: catalog forOwner: identity [
	^ self
		grantItem: itemIdentifier
		type: typeIdentifier
		values: values
		from: catalog
		forOwner: identity
		using: [ Random new next ]
]

{ #category : 'spawning' }
CIInventoryReadStore >> grantItem: itemIdentifier type: typeIdentifier values: values from: catalog forOwner: identity using: random [
	| item |
	self validateNewItem: itemIdentifier forOwner: identity.
	item := CIItemGenerator new
			generate: itemIdentifier
			type: typeIdentifier
			values: values
			from: catalog
			using: random.
	^ self storeGeneratedItem: item forOwner: identity
]

{ #category : 'writing' }
CIInventoryReadStore >> grantLoot: itemIdentifier pool: poolIdentifier valuesFrom: valuesProvider satisfying: eligibility from: catalog forOwner: identity using: randomSample [
	| pool entry generated |
	self validateNewItem: itemIdentifier forOwner: identity.
	pool := catalog lootCatalogue poolAt: poolIdentifier.
	entry := pool selectWithRandom: randomSample satisfying: eligibility.
	entry ifNil: [ ^ nil ].
	generated := CIItemGenerator new
			generate: itemIdentifier
			type: entry itemDefinition id
			values: (valuesProvider value: entry itemDefinition)
			from: catalog
			using: randomSample.
	generated lootPoolIdentifier: pool id.
	^ self storeGeneratedItem: generated forOwner: identity
]

{ #category : 'initialization' }
CIInventoryReadStore >> initialize [
	super initialize.
	rowsByOwner := Dictionary new
]

{ #category : 'writing' }
CIInventoryReadStore >> installMod: modItemId on: equipmentId socket: socketId from: catalog forOwner: identity [
	| rows equipment owned definition replacement |
	rows := self allRowsForOwner: identity.
	equipment := rows
			detect: [ :row | 
				row itemIdentifier = equipmentId
					and: [ row isKindOf: CIInventoryEquipmentSummary ] ]
			ifNone: [ self error: 'Equipment is not owned' ].
	owned := rows
			detect: [ :row | 
				row itemIdentifier = modItemId
					and: [ (row isKindOf: CIWeaponModUnlock) or: [ row isKindOf: CIOwnedGearMod ] ] ]
			ifNone: [ self error: 'Mod is not owned or unlocked' ].
	definition := catalog modCatalogue definitionAt: owned definitionIdentifier.
	((catalog modCatalogue
		compatibleModsFor: equipment definitionIdentifier
		socket: socketId) includes: definition)
		ifFalse: [ self error: 'Mod is incompatible with this socket' ].
	(owned isKindOf: CIOwnedGearMod)
		ifTrue: [ rows
				do: [ :row | 
					(row isKindOf: CIInventoryEquipmentSummary)
						ifTrue: [ (row modSlots
								anySatisfy: [ :slot | 
									slot equippedModIdentifier = modItemId
										and: [ row ~~ equipment or: [ slot slotIdentifier ~= socketId ] ] ])
								ifTrue: [ self error: 'Gear mod is already installed' ] ] ] ].
	replacement := equipment withMod: modItemId inSocket: socketId.
	self
		replaceRows: (rows
				collect: [ :row | row == equipment ifTrue: [ replacement ] ifFalse: [ row ] ])
		forOwner: identity.
	^ replacement copy
]

{ #category : 'private' }
CIInventoryReadStore >> isEquipmentRow: row outfit: isOutfit [
	^ isOutfit
		ifTrue: [ row isKindOf: CIInventoryApparelItemSummary ]
		ifFalse: [ row isKindOf: CIInventoryEquipmentSummary ]
]

{ #category : 'writing' }
CIInventoryReadStore >> modStorageAllowance: allowance forOwner: identity [
	self validateOwner: identity.
	(allowance isInteger and: [ allowance >= 0 ])
		ifFalse: [ self error: 'Invalid mod storage allowance' ].
	modStorageAllowancesByOwner
		ifNil: [ modStorageAllowancesByOwner := Dictionary new ].
	modStorageAllowancesByOwner at: identity copy put: allowance
]

{ #category : 'reading' }
CIInventoryReadStore >> modStorageAllowanceForOwner: identity [
	self validateOwner: identity.
	modStorageAllowancesByOwner ifNil: [ ^ self class defaultModStorageAllowance ].
	^ modStorageAllowancesByOwner
		at: identity
		ifAbsent: [ self class defaultModStorageAllowance ]
]

{ #category : 'writing' }
CIInventoryReadStore >> provisionStarterGadgetsFrom: catalog forOwner: identity [
	| rows updated |
	self validateOwner: identity.
	rows := rowsByOwner at: identity ifAbsent: [ #() ].
	updated := rows asOrderedCollection.
	#(#('gadget.drone.scout' 'starter-scout-drone' 'GadgetLeft') #('gadget.pulse.scanner' 'starter-scanner-pulse' 'GadgetRight'))
		do: [ :spec |
			(updated anySatisfy: [ :row | row definitionIdentifier = spec first ])
				ifFalse: [ | item |
					item := (catalog typeAt: spec first)
							inventoryItem: spec second
							values: Dictionary new.
					(updated
						anySatisfy: [ :row |
							(row isKindOf: CIInventoryEquipmentSummary)
								and: [ row equippedSlotIdentifier = spec third ] ])
						ifFalse: [ item equippedSlotIdentifier: spec third ].
					updated add: item ] ].
	updated size = rows size
		ifFalse: [ self replaceRows: updated forOwner: identity ]
]

{ #category : 'writing' }
CIInventoryReadStore >> removeModFrom: equipmentId socket: socketId forOwner: identity [
	| rows equipment replacement |
	rows := self allRowsForOwner: identity.
	equipment := rows
			detect: [ :row | 
				row itemIdentifier = equipmentId
					and: [ row isKindOf: CIInventoryEquipmentSummary ] ]
			ifNone: [ self error: 'Equipment is not owned' ].
	(equipment modSlots anySatisfy: [ :slot | slot slotIdentifier = socketId ])
		ifFalse: [ self error: 'Unknown equipment socket' ].
	replacement := equipment withMod: nil inSocket: socketId.
	self
		replaceRows: (rows
				collect: [ :row | row == equipment ifTrue: [ replacement ] ifFalse: [ row ] ])
		forOwner: identity.
	^ replacement copy
]

{ #category : 'writing' }
CIInventoryReadStore >> replaceRows: aCollection forOwner: anOwnerIdentifier [
	| rows identifiers |
	self validateOwner: anOwnerIdentifier.
	rows := aCollection asArray copy.
	identifiers := Set new.
	rows
		do: [ :row |
			(row isKindOf: CIInventoryItemSummary)
				ifFalse: [ self error: 'Inventory item summary required' ].
			(identifiers includes: row itemIdentifier)
				ifTrue: [ self error: 'Duplicate inventory item identifier' ].
			identifiers add: row itemIdentifier ].
	rowsByOwner at: anOwnerIdentifier copy put: rows
]

{ #category : 'writing' }
CIInventoryReadStore >> restoreFactoryAttachmentsFrom: catalog [
	| mods |
	mods := catalog modCatalogue.
	rowsByOwner keys
		do: [ :owner | 
			| current changed |
			current := rowsByOwner at: owner.
			changed := false.
			current := current
					collect: [ :row | 
						| replacement |
						replacement := row.
						(row isKindOf: CIInventoryEquipmentSummary)
							ifTrue: [ (mods socketsFor: row definitionIdentifier)
									do: [ :socket | 
										socket fixedModIdentifier
											ifNotNil: [ :modId | 
												(row modSlots
													anySatisfy: [ :slot | 
														slot slotIdentifier = socket id
															and: [ slot isLocked and: [ slot equippedModIdentifier = modId ] ] ])
													ifFalse: [ replacement == row ifTrue: [ replacement := row copy ].
														replacement
															replaceModSocket: (CIInventoryModSlotSummary slot: socket id factoryMod: modId).
														changed := true ] ] ] ].
						replacement ].
			changed ifTrue: [ self replaceRows: current forOwner: owner ] ]
]

{ #category : 'reading' }
CIInventoryReadStore >> rowsAfterEquipping: savedSlots forOwner: identity outfit: isOutfit [
	| rows byItem inSlot missing |
	self validateOwner: identity.
	rows := rowsByOwner at: identity ifAbsent: [ ^ #() ].
	byItem := Dictionary new.
	inSlot := Dictionary new.
	rows
		do: [ :row |
			| slot |
			(self isEquipmentRow: row outfit: isOutfit)
				ifTrue: [ byItem at: row itemIdentifier put: row.
					slot := self equippedSlotOf: row outfit: isOutfit.
					slot ifNotNil: [ inSlot at: slot put: row itemIdentifier ] ] ].
	missing := Set new.
	savedSlots
		do: [ :pair |
			| row |
			row := byItem at: pair second ifAbsent: [ nil ].
			((inSlot at: pair first ifAbsent: [ nil ]) ~= pair second
				and: [ row isNil or: [ (row permitsCapturedEquipmentSlot: pair first) not ] ])
				ifTrue: [ missing add: pair first ] ].
	savedSlots
		do: [ :pair |
			| destination itemId row currentSlot displaced |
			destination := pair first.
			itemId := pair second.
			displaced := inSlot at: destination ifAbsent: [ nil ].
			(displaced ~= itemId and: [ (missing includes: destination) not ])
				ifTrue: [ row := byItem at: itemId.
					currentSlot := self equippedSlotOf: row outfit: isOutfit.
					(missing includes: currentSlot)
						ifFalse: [ currentSlot ifNotNil: [ inSlot removeKey: currentSlot ifAbsent: [  ] ].
							displaced
								ifNotNil: [ byItem
										at: displaced
										put: (self
												copyRow: (byItem at: displaced)
												inSlot: nil
												outfit: isOutfit) ].
							inSlot at: destination put: itemId.
							byItem
								at: itemId
								put: (self
										copyRow: row
										inSlot: destination
										outfit: isOutfit) ] ] ].
	^ rows collect: [ :row | byItem at: row itemIdentifier ifAbsent: [ row ] ]
]

{ #category : 'reading' }
CIInventoryReadStore >> rowsForOwner: anOwnerIdentifier offset: anOffset limit: aLimit [
	| rows end |
	self validateOwner: anOwnerIdentifier.
	(anOffset isInteger and: [ anOffset >= 0 ])
		ifFalse: [ self error: 'Invalid Inventory offset' ].
	(aLimit isInteger and: [ aLimit between: 1 and: 32 ])
		ifFalse: [ self error: 'Invalid Inventory page limit' ].
	rows := rowsByOwner at: anOwnerIdentifier ifAbsent: [ ^ #() ].
	anOffset >= rows size ifTrue: [ ^ #() ].
	end := anOffset + aLimit min: rows size.
	^ rows copyFrom: anOffset + 1 to: end
]

{ #category : 'private' }
CIInventoryReadStore >> selectedSpecializationRewardPerk: perkIdentifier from: catalog forOwner: identity [
	| selection |
	selection := self specializationForOwner: identity.
	selection ifNil: [ self error: 'Select the reward perk before claiming it' ].
	^ (selection resolveIn: catalog) selectedPerks
		detect: [ :each | each id = perkIdentifier ]
		ifNone: [ self error: 'Select the reward perk before claiming it' ]
]

{ #category : 'writing' }
CIInventoryReadStore >> specialization: selection forOwner: identity [
	self validateOwner: identity.
	(selection isNil or: [ selection isKindOf: CISpecializationSelection ])
		ifFalse: [ self error: 'Invalid specialization selection object' ].
	selection
		ifNil: [ specializationsByOwner
				ifNotNil: [ specializationsByOwner removeKey: identity ifAbsent: [  ] ].
			^ nil ].
	specializationsByOwner ifNil: [ specializationsByOwner := Dictionary new ].
	specializationsByOwner at: identity copy put: selection.
	^ selection
]

{ #category : 'reading' }
CIInventoryReadStore >> specializationForOwner: identity [
	self validateOwner: identity.
	specializationsByOwner ifNil: [ ^ nil ].
	^ specializationsByOwner at: identity ifAbsent: [ nil ]
]

{ #category : 'private' }
CIInventoryReadStore >> storeGeneratedItem: item forOwner: identity [
	| rows matches count updated |
	rows := rowsByOwner at: identity ifAbsent: [ #() ].
	(item isKindOf: CIInventoryEquipmentSummary)
		ifTrue: [ matches := [ :row | 
				(row isKindOf: CIInventoryEquipmentSummary)
					and: [ row definitionIdentifier = item definitionIdentifier ] ].
			count := (rows count: matches) + 1.
			item inventoryTypeCount: count.
			rows := rows
					collect: [ :row | 
						(matches value: row)
							ifTrue: [ updated := row copy.
								updated inventoryTypeCount: count.
								updated ]
							ifFalse: [ row ] ] ].
	self replaceRows: (rows copyWith: item) forOwner: identity.
	^ item copy
]

{ #category : 'writing' }
CIInventoryReadStore >> unlockWeaponMod: modId from: catalog forOwner: identity [
	| mod row rows perk selection |
	mod := catalog modCatalogue definitionAt: modId.
	mod kind = #weaponAttachment
		ifFalse: [ self error: 'Expected a reusable weapon attachment' ].
	rows := self allRowsForOwner: identity.
	row := rows
			detect: [ :item | (item isKindOf: CIWeaponModUnlock) and: [ item definitionIdentifier = modId ] ]
			ifNone: [ nil ].
	row ifNotNil: [ ^ row copy ].
	perk := catalog specializationPerkGrantingReward: modId.
	perk
		ifNotNil: [ selection := self specializationForOwner: identity.
			(selection notNil
				and: [ (selection resolveIn: catalog) rewardIdentifiers includes: modId ])
				ifFalse: [ self
						error: 'Select the required specialization perk to unlock this attachment' ] ].
	row := CIWeaponModUnlock
			item: 'unlock.' , modId
			definition: modId
			name: mod name.
	^ self storeGeneratedItem: row forOwner: identity
]

{ #category : 'private' }
CIInventoryReadStore >> validateNewItem: itemIdentifier forOwner: identity [
	self validateOwner: identity.
	(itemIdentifier isString and: [ itemIdentifier isNotEmpty ])
		ifFalse: [ self error: 'Inventory item identifier required' ].
	((rowsByOwner at: identity ifAbsent: [ #() ])
		anySatisfy: [ :row | row itemIdentifier = itemIdentifier ])
		ifTrue: [ self error: 'Duplicate inventory item identifier' ]
]

{ #category : 'private' }
CIInventoryReadStore >> validateOwner: anOwnerIdentifier [
	(anOwnerIdentifier isString and: [ anOwnerIdentifier isNotEmpty ])
		ifFalse: [ self error: 'Catalyst User identifier required' ]
]
