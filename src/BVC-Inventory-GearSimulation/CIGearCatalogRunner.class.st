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
CIGearCatalogRunner >> combatCoverageFor: catalog checkingMechanic: check [
	| results |
	results := Dictionary new.
	self mechanicTalentGroups
		do: [ :group | 
			| status |
			status := check value: group first.
			(#(passed failed executableNeedsCheck) includes: status)
				ifFalse: [ self error: 'Invalid mechanic check result' ].
			group allButFirst do: [ :id | results at: id put: status ] ].
	^ self combatCoverageFor: catalog mechanicResults: results
]

{ #category : 'verification' }
CIGearCatalogRunner >> combatCoverageFor: catalog mechanicResults: mechanicResults [
	| rows |
	rows := OrderedCollection new.
	(catalog namedGearReferences
		reject: [ :reference | reference slot = 'Holster' ])
		do: [ :reference | 
			| id pool |
			id := reference itemDefinitionIdentifier.
			pool := catalog talentPoolFor: id.
			pool
				ifEmpty: [ rows
						add: {id.
								nil.
								#noTalent} ].
			pool
				do: [ :talentId | 
					| talent timed status |
					talent := catalog talentAt: talentId.
					status := mechanicResults
							at: talentId
							ifAbsent: [ timed := self timedDamageCaseFor: talent.
								timed
									ifNotNil: [ [ (self verifyTimedDamage: talent against: timed)
											ifTrue: [ #passed ]
											ifFalse: [ #failed ] ] on: Error do: [ :error | #failed ] ]
									ifNil: [ (self hasExecutableRuleFor: talent reference: reference)
											ifTrue: [ #executableNeedsCheck ]
											ifFalse: [ #needsExecutableRule ] ] ].
					rows
						add: {id.
								talent displayName.
								status} ] ].
	^ rows asArray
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
CIGearCatalogRunner >> hasExecutableRuleFor: talent reference: reference [
	((#('killConfirmed' 'resourceful') includes: talent id)
		or: [ reference gadgetTalentRule notNil ]) ifTrue: [ ^ true ].
	[ CIGearTalentEncounter new initializeTalent: talent ]
		on: Error
		do: [ :error | 
			error messageText = 'Unsupported gear talent' ifTrue: [ ^ false ].
			error pass ].
	^ true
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
CIGearCatalogRunner >> mechanicTalentGroups [
	^ #(#(chemicalAgent 'chemicalAgent') #(harrierPride 'harrierPride') #(abridged 'abridged') #(weakestLink 'weakestLink') #(ostracize 'ostracize') #(bewildered 'bewildered') #(standYourGround 'standYourGround') #(escapePlan 'escapePlan') #(parkour 'parkour') #(flurry 'flurry') #(hoarder 'hoarder') #(fireworksShow 'fireworksShow') #(overTheTop 'overTheTop') #(toxicDelivery 'toxicDelivery') #(ablativeNanoPlating 'ablativeNanoPlating') #(smokeScreen 'smokeScreen') #(viciousCycle 'viciousCycle') #(bleedingEdge 'bleedingEdge') #(packInstincts 'packInstincts') #(bond 'bond') #(slotted 'slotted') #(challenger 'challenger') #(ironGrip 'ironGrip') #(impervious 'impervious') #(galvanize 'perfectGalvanize') #(adrenalineRush 'perfectAdrenalineRush') #(leadership 'perfectLeadership') #(bloodsucker 'perfectBloodsucker') #(safeguard 'perfectSafeguard') #(clutch 'perfectClutch') #(opportunistic 'perfectlyOpportunistic') #(wicked 'perfectlyWicked') #(companion 'perfectCompanion') #(unstoppableForce 'perfectlyUnstoppableForce') #(versatile 'perfectVersatile') #(vigilance 'perfectVigilance') #(shockAndAwe 'perfectShockAndAwe') #(trauma 'perfectTrauma') #(madBomber 'perfectlyMadBomber') #(efficient 'perfectlyEfficient') #(entrench 'perfectEntrench') #(protectedReload 'perfectProtectedReload') #(vanguard 'perfectVanguard') #(overwatch 'perfectOverwatch') #(empathicResolve 'perfectEmpathicResolve') #(headhunter 'perfectHeadhunter') #(intimidate 'perfectIntimidate') #(obliterate 'perfectObliterate') #(spark 'perfectSpark') #(focus 'perfectFocus') #(gunslinger 'perfectGunslinger') #(kineticMomentum 'perfectKineticMomentum') #(explosiveDelivery 'perfectlyExplosiveDelivery') #(glassCannon 'perfectGlassCannon') #(spotter 'perfectSpotter') #(braced 'perfectBraced') #(equippedEffects 'killConfirmed' 'resourceful') #(grenadeRefund 'oneInTheHandTwoInTheBag') #(armorKitUtility 'perfectEnergize') #(revive 'combatMedic') #(hiveTransfer 'transferenceOverclock') #(cooldownReduction 'perfectlyCalculated' 'perfectOverclock') #(cooldownReset 'perfectlySkilled') #(damageLifecycle 'perfectComposure' 'perfectCombinedArms' 'perfectTechSupport') #(armorBreak 'perfectUnbreakable') #(deploymentArming 'perfectlyTamperProof') #(statusSpread 'perfectCreepingDeath'))
]

{ #category : 'verification' }
CIGearCatalogRunner >> mementoReplayFor: rifle and: backpack talent: talent events: events [
	| parameters weaponCore roll base rows |
	parameters := talent parameters.
	backpack talentIdentifier = talent id
		ifFalse: [ self error: 'Talent must match equipped backpack' ].
	weaponCore := backpack coreAttributes
			select: [ :attribute | attribute attributeIdentifier = 'weaponDamage' ].
	roll := rifle weaponGeneration damageRoll.
	base := rifle weaponDefinitionRevision weaponDamage.
	rows := self
			timedEffectsFor: {{#trophyPickup.
						parameters at: #shortBuffDurationSeconds.
						weaponCore size * (parameters at: #shortBuffWeaponDamagePerRedCore)}.
					{#trophyPickup.
						parameters at: #longBuffDurationSeconds.
						parameters at: #longBuffWeaponDamagePerStack}}
			armedBy: #enemyKill
			events: events.
	^ (rows select: [ :row | row second = #hit ])
		collect: [ :row | 
			| core bonus |
			core := row third
					ifTrue: [ weaponCore sum: #value ifEmpty: [ 0 ] ]
					ifFalse: [ 0 ].
			bonus := row fourth sum: #value ifEmpty: [ 0 ].
			{row first.
				base * (1 + roll + core + bonus).
				row fourth size} ]
]

{ #category : 'verification' }
CIGearCatalogRunner >> timedDamageCaseFor: talent [
	"Independent reference values for documented, single-activation cases."

	^ #(#('perfectlyWicked' statusEffectApplied 27 0.18))
		detect: [ :spec | spec first = talent id ]
		ifNone: [ nil ]
]

{ #category : 'verification' }
CIGearCatalogRunner >> timedEffectsFor: rules armedBy: armingEvent events: events [
	| active armed equipped last |
	active := #().
	armed := armingEvent isNil.
	equipped := true.
	last := 0.
	^ events
		collect: [ :event | 
			| seconds kind matching |
			seconds := event first.
			kind := event second.
			seconds < last ifTrue: [ self error: 'Events must be in time order' ].
			last := seconds.
			active := self activeEffects: active at: seconds.
			kind = #unequip
				ifTrue: [ active := #().
					equipped := false ].
			(equipped and: [ armingEvent notNil and: [ kind = armingEvent ] ])
				ifTrue: [ armed := true ].
			matching := rules select: [ :rule | rule first = kind ].
			(equipped and: [ armed and: [ matching notEmpty ] ])
				ifTrue: [ active notEmpty
						ifTrue: [ self error: 'Overlapping activations are unresolved' ].
					armed := armingEvent isNil.
					active := matching collect: [ :rule | seconds + rule second -> rule third ] ].
			{seconds.
				kind.
				equipped.
				active} ]
]

{ #category : 'verification' }
CIGearCatalogRunner >> verifyTimedDamage: talent against: reference [
	| parameters rule rows expected |
	parameters := talent parameters.
	rule := {parameters at: #trigger.
			parameters at: #durationSeconds.
			parameters at: #totalWeaponDamage}.
	rows := self
			timedEffectsFor: {rule}
			armedBy: nil
			events: {#(0 unrelated).
					{1.
						reference second}.
					{reference third.
						#hit}.
					{reference third + 1.
						#hit}.
					{reference third + 2.
						reference second}.
					{reference third + 2.
						#unequip}.
					{reference third + 3.
						reference second}}.
	expected := {0.
			reference fourth.
			reference fourth.
			0.
			reference fourth.
			0.
			0}.
	^ (rows collect: [ :row | row fourth sum: #value ifEmpty: [ 0 ] ]) = expected
]
