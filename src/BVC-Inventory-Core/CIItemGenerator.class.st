Class {
	#name : 'CIItemGenerator',
	#superclass : 'Object',
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'generating' }
CIItemGenerator >> completeValues: suppliedValues for: type [
	| values layout |
	(suppliedValues isKindOf: Dictionary)
		ifFalse: [ self error: 'Inventory item values must be a dictionary' ].
	layout := type generationLayout.
	layout ifNotNil: [ ^ layout completeValues: suppliedValues ].
	values := suppliedValues copy.
	type inventoryItemDescription children
		do: [ :field | 
			| key |
			key := field accessor key.
			(field isRequired and: [ (values includesKey: key) not ])
				ifTrue: [ ((field isKindOf: MANumberDescription)
						and: [ field min notNil and: [ field min = field max ] ])
						ifTrue: [ values at: key put: field min ]
						ifFalse: [ self error: 'Missing generation rule or supplied value for: ' , key ] ] ].
	type validateInventoryItemValues: values.
	^ values
]

{ #category : 'generating' }
CIItemGenerator >> generate: itemIdentifier type: typeIdentifier values: suppliedValues from: catalog using: randomSample [
	| revision type values item talent generation exotic policy |
	revision := catalog activeWeaponRevisionFor: typeIdentifier.
	type := revision
			ifNil: [ catalog typeAt: typeIdentifier ]
			ifNotNil: #asWeaponType.
	exotic := (type isKindOf: CIWeaponType) ifTrue: [ type exoticGenerationPolicy ].
	policy := revision
			ifNil: [ (type isKindOf: CIWeaponType) ifTrue: [ type weaponGenerationPolicy ] ]
			ifNotNil: #generationPolicy.
	policy
		ifNil: [ values := self completeValues: suppliedValues for: type.
			talent := exotic
					ifNil: [ catalog rollTalentFor: typeIdentifier using: randomSample ]
					ifNotNil: [ exotic fixedTalent id ] ]
		ifNotNil: [ generation := self
					generateWeaponFrom: suppliedValues
					policy: policy
					using: randomSample.
			values := {'weaponDamage' -> generation damageRoll} asDictionary.
			talent := generation talent ifNotNil: #id ].
	item := type
			inventoryItem: itemIdentifier
			values: values
			talentIdentifier: talent.
	policy
		ifNotNil: [ revision
				ifNil: [ item pinNamedWeaponGeneration: generation policy: policy ]
				ifNotNil: [ item pinWeaponDefinitionRevision: revision.
					item pinWeaponGeneration: generation ] ].
	exotic
		ifNotNil: [ exotic factoryAttachments do: [ :attachment | attachment installOn: item ].
			item pinExoticGenerationPolicy: exotic.
			^ item ].
	(item isKindOf: CIInventoryEquipmentSummary)
		ifTrue: [ (catalog modCatalogue socketsFor: typeIdentifier)
				do: [ :socket | 
					socket fixedModIdentifier
						ifNotNil: [ :modId | 
							item
								replaceModSocket: (CIInventoryModSlotSummary slot: socket id factoryMod: modId) ]
						ifNil: [ (item modSlots
								anySatisfy: [ :slot | slot slotIdentifier = socket id ])
								ifFalse: [ item
										replaceModSocket: (CIInventoryModSlotSummary slot: socket id equippedMod: nil) ] ] ] ].
	^ item
]

{ #category : 'generating' }
CIItemGenerator >> generateWeaponFrom: suppliedValues policy: policy using: randomSample [
	| socketIds |
	(suppliedValues isKindOf: Dictionary)
		ifFalse: [ self error: 'Inventory item values must be a dictionary' ].
	socketIds := policy sockets collect: #id.
	suppliedValues
		keysAndValuesDo: [ :key :value | 
			key = 'weaponDamage'
				ifFalse: [ (socketIds includes: key)
						ifFalse: [ self error: 'Unexpected inventory item field' ].
					value
						ifNotNil: [ self
								error: 'Attachment compatibility is unspecified for this generation policy' ] ] ].
	^ policy
		generateWithDamageRoll: (suppliedValues at: 'weaponDamage' ifAbsent: [ nil ])
		using: randomSample
]
