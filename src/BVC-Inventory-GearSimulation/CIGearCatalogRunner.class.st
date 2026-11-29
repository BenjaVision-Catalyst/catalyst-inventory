Class {
	#name : 'CIGearCatalogRunner',
	#superclass : 'Object',
	#category : 'BVC-Inventory-GearSimulation',
	#package : 'BVC-Inventory-GearSimulation'
}

{ #category : 'verification' }
CIGearCatalogRunner >> activeEffects: effects at: seconds [
	^ effects select: [ :effect | seconds < effect key ]
]

{ #category : 'verification' }
CIGearCatalogRunner >> activeSetTiersFor: equipped families: families resourceful: talent [
	| counts slots contributes |
	counts := Bag new.
	slots := equipped collect: [ :entry | entry key gearSlotIdentifier ].
	slots asSet size = slots size
		ifFalse: [ self error: 'Duplicate equipped gear slot' ].
	contributes := talent notNil
			and: [ equipped anySatisfy: [ :entry | entry key talentIdentifier = talent id ] ].
	equipped
		do: [ :entry | entry value gearFamilyIdentifier ifNotNil: [ :id | counts add: id ] ].
	^ (families
		collect: [ :family | 
			| count |
			count := counts occurrencesOf: family id.
			(contributes and: [ count > 0 ])
				ifTrue: [ count := count + (talent parameters at: #setRequirementContribution) ].
			family id
				-> ((family tiers select: [ :tier | tier pieceCount <= count ])
						collect: #pieceCount) ]) asDictionary
]

{ #category : 'verification' }
CIGearCatalogRunner >> generationReportFor: catalog grant: grant reload: reload [
	| references results restored |
	references := catalog namedGearReferences
			reject: [ :reference | reference slot = 'Holster' ].
	results := references
			collect: [ :reference | 
				| id signatures |
				id := reference itemDefinitionIdentifier.
				[ | definition expectedSockets pool |
				definition := catalog typeAt: id.
				expectedSockets := ((catalog modCatalogue socketsFor: id) collect: #id)
						asSet.
				pool := catalog talentPoolFor: id.
				signatures := #(minimum maximum)
						collect: [ :boundary | 
							| item instanceId values |
							instanceId := id , '.' , boundary asString.
							values := self
									generationValuesFor: definition generationLayout
									layoutBoundary: boundary.
							item := grant
									value: instanceId
									value: id
									value: values.
							(item gearSlotIdentifier = reference slot
								and: [ (item modSlots collect: #slotIdentifier) asSet = expectedSockets
										and: [ pool isEmpty
												ifTrue: [ item talentIdentifier isNil ]
												ifFalse: [ pool includes: item talentIdentifier ] ] ])
								ifFalse: [ self error: 'Generated slot, socket, or talent mismatch' ].
							instanceId -> (self inventorySignatureFor: item) ].
				{#item -> id.
					#generated -> signatures.
					#status -> #generated} asDictionary ]
					on: Error
					do: [ :failure | 
						{#item -> id.
							#status -> #failed.
							#reason -> failure messageText} asDictionary ] ].
	restored := Dictionary new.
	reload value do: [ :item | restored at: item itemIdentifier put: item ].
	results
		do: [ :row | 
			(row at: #status) = #generated
				ifTrue: [ | matches |
					matches := (row at: #generated)
							allSatisfy: [ :entry | 
								(restored at: entry key ifAbsent: [ nil ])
									ifNil: [ false ]
									ifNotNil: [ :item | (self inventorySignatureFor: item) = entry value ] ].
					row
						at: #status
						put: (matches ifTrue: [ #passed ] ifFalse: [ #reloadMismatch ]) ] ].
	^ results
]

{ #category : 'verification' }
CIGearCatalogRunner >> generationValuesFor: layout layoutBoundary: boundary [
	| values |
	values := Dictionary new.
	layout slots
		do: [ :slot | 
			slot fixedValue
				ifNil: [ | attribute amount |
					attribute := (slot eligibleAttributes
							sorted: [ :left :right | left id <= right id ]) first.
					amount := boundary = #minimum
							ifTrue: [ slot minimum ifNil: [ slot maximumFor: attribute ] ]
							ifFalse: [ slot maximumFor: attribute ].
					amount ifNil: [ self error: 'Unspecified roll range for ' , slot id ].
					values
						at: slot id
						put: (CIGearAttributeRoll attribute: attribute id value: amount) ] ].
	^ values
]

{ #category : 'verification' }
CIGearCatalogRunner >> inventorySignatureFor: item [
	^ {item gearSlotIdentifier.
		item talentIdentifier.
		{item primaryAttribute} , item rolledAttributes
			collect: [ :attribute | 
				{attribute attributeIdentifier.
					attribute value.
					attribute generationSlotIdentifier} ].
		item modSlots collect: #slotIdentifier.
		item pinnedGenerationLayout
			ifNotNil: [ :layout | 
				layout slots
					collect: [ :slot | 
						{slot id.
							slot role.
							slot eligibleAttributeIds.
							slot fixedValue.
							slot minimum.
							slot maximum} ] ]}
]

{ #category : 'verification' }
CIGearCatalogRunner >> mementoReplayFor: rifle and: backpack talent: talent events: events [
	| parameters effects output trophy available last redCoreCount base weaponDamage |
	parameters := talent parameters.
	backpack talentIdentifier = talent id
		ifFalse: [ self error: 'Talent must match equipped backpack' ].
	redCoreCount := (backpack coreAttributes collect: #attributeIdentifier)
			occurrencesOf: 'weaponDamage'.
	base := rifle weaponDefinitionRevision weaponDamage.
	weaponDamage := rifle weaponGeneration damageRoll
			+ ((backpack coreAttributes
					select: [ :attribute | attribute attributeIdentifier = 'weaponDamage' ])
					sum: #value).
	effects := #().
	output := OrderedCollection new.
	trophy := false.
	available := true.
	last := 0.
	events
		do: [ :event | 
			| seconds kind |
			seconds := event first.
			kind := event second.
			seconds < last ifTrue: [ self error: 'Events must be in time order' ].
			last := seconds.
			effects := self activeEffects: effects at: seconds.
			kind = #unequip
				ifTrue: [ effects := #().
					trophy := false.
					available := false.
					weaponDamage := rifle weaponGeneration damageRoll ].
			(kind = #enemyKill and: [ available ]) ifTrue: [ trophy := true ].
			(kind = #trophyPickup and: [ trophy ])
				ifTrue: [ effects notEmpty
						ifTrue: [ self error: 'Overlapping trophy pickups are unspecified' ].
					trophy := false.
					effects := {seconds + (parameters at: #shortBuffDurationSeconds)
								-> (redCoreCount * (parameters at: #shortBuffWeaponDamagePerRedCore)).
							seconds + (parameters at: #longBuffDurationSeconds)
								-> (parameters at: #longBuffWeaponDamagePerStack)} ].
			kind = #hit
				ifTrue: [ output
						add: {seconds.
								base * (1 + weaponDamage + (effects sum: #value ifEmpty: [ 0 ])).
								effects size} ] ].
	^ output asArray
]
