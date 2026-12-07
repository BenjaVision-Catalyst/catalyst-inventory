"
Exercises the authored handling coverage, modifiers, Inventory graph and gameplay aim state.
"
Class {
	#name : 'CGTGWeaponHandlingTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'fixtures' }
CGTGWeaponHandlingTest >> catalog [
	^ ThatGameCatalog buildCatalog
]

{ #category : 'fixtures' }
CGTGWeaponHandlingTest >> handlingFor: anItem in: aBuild [
	^ aBuild
		effectiveWeaponHandlingIn: (CGWeaponStatContext sourceItem: anItem recipient: #wearer)
]

{ #category : 'tests' }
CGTGWeaponHandlingTest >> testAllCatalogWeaponsHaveAuthoredRatingsAndAimProfiles [
	| catalog weapons ratings distinct |
	catalog := self catalog.
	weapons := catalog items select: #isWeapon.
	ratings := CGTGWeaponHandlingTuning new ratingsByWeaponName.
	distinct := Set new.
	self assert: ratings size >= 323.
	weapons
		do: [ :weapon |
			| base |
			base := weapon baseHandling.
			self assert: (base accuracy between: 0 and: 1).
			self assert: (base stability between: 0 and: 1).
			self assert: weapon type aimProfile notNil.
			(ratings at: weapon label ifAbsent: [ nil ])
				ifNotNil: [ :rating |
					self assert: base accuracy equals: rating accuracy.
					self assert: base stability equals: rating stability ].
			distinct
				add: {base accuracy.
						base stability} ].
	self assert: distinct size > 80
]

{ #category : 'tests' }
CGTGWeaponHandlingTest >> testEqualRatingsProduceEqualAimAcrossWeaponArchetypes [
	| catalog items states handling minimal maximum worst best |
	catalog := self catalog.
	items := #('ACR' 'M870 Express' 'Mantis' 'D50')
			collect: [ :name | (catalog named: name among: catalog items) newInstance ].
	states := items
			collect: [ :item | (CGGearSet equippedItems: {item}) weaponAimStateFor: item ].
	handling := CGWeaponHandling accuracy: 0.7 stability: 0.62.
	states
		do: [ :state |
			state recordShotUsing: handling lateralSample: 0.5.
			state advanceBy: 0.03 using: handling.
			state recordShotUsing: handling lateralSample: -0.25 ].
	self
		assert: (states collect: [ :state | state spreadRadiusUsing: handling ]) asSet size
		equals: 1.
	self assert: (states collect: #reticleCentre) asSet size equals: 1.
	minimal := CGWeaponHandling accuracy: 0 stability: 0.
	maximum := CGWeaponHandling accuracy: 1 stability: 1.
	worst := (CGGearSet equippedItems: items) weaponAimStateFor: items first.
	best := (CGGearSet equippedItems: items) weaponAimStateFor: items second.
	20
		timesRepeat: [ worst recordShotUsing: minimal lateralSample: 1.
			best recordShotUsing: maximum lateralSample: 1 ].
	self
		assert: (best spreadRadiusUsing: maximum) < ((worst spreadRadiusUsing: minimal) / 10).
	self assert: best reticleCentre x < (worst reticleCentre x / 10).
	self assert: best reticleCentre y < (worst reticleCentre y / 10)
]

{ #category : 'tests' }
CGTGWeaponHandlingTest >> testHandlingClampsAfterModifiers [
	| catalog definition carried handling |
	catalog := self catalog.
	definition := (catalog named: 'Black Friday' among: catalog items) copy.
	definition
		baseAccuracy: 0.1;
		baseStability: 0.05.
	carried := definition newInstance.
	handling := self handlingFor: carried in: (CGGearSet equippedItems: {carried}).
	self assert: handling accuracy equals: 0.
	self assert: handling stability equals: 0
]

{ #category : 'tests' }
CGTGWeaponHandlingTest >> testHandlingNotesAndFittingsAffectTheItemOnce [
	| catalog weapons build sheriff stoner glory railsplitter blackFriday newReliable |
	catalog := self catalog.
	weapons := #('The Sheriff' 'Stoner LAMG' 'Glory Daze' 'The Railsplitter' 'Black Friday' 'New Reliable')
			collect: [ :name | (catalog named: name among: catalog items) newInstance ].
	build := CGGearSet equippedItems: weapons.
	sheriff := self handlingFor: weapons first in: build.
	stoner := self handlingFor: weapons second in: build.
	glory := self handlingFor: weapons third in: build.
	railsplitter := self handlingFor: weapons fourth in: build.
	blackFriday := self handlingFor: weapons fifth in: build.
	newReliable := self handlingFor: weapons sixth in: build.
	self assert: sheriff accuracy closeTo: 0.74.
	self assert: stoner stability closeTo: 0.8.
	self assert: glory accuracy closeTo: 0.67.
	self assert: glory stability equals: 1.
	self assert: railsplitter accuracy equals: 1.
	self assert: railsplitter stability closeTo: 0.65.
	self assert: blackFriday accuracy closeTo: 0.29.
	self assert: blackFriday stability closeTo: 0.21.
	self assert: newReliable accuracy > 0.63.
	self assert: newReliable stability > 0.56
]

{ #category : 'tests' }
CGTGWeaponHandlingTest >> testIndependentAuthoredOverrideKeepsTheOtherRating [
	| catalog weapon |
	catalog := self catalog.
	weapon := (catalog named: 'ACR' among: catalog items) copy.
	weapon baseAccuracy: 0.734.
	self assert: weapon baseHandling accuracy closeTo: 0.734.
	self assert: weapon baseHandling stability equals: 65 / 100.
	self should: [ weapon baseStability: 1.01 ] raise: Error
]

{ #category : 'tests' }
CGTGWeaponHandlingTest >> testPersistedWeaponKeepsItsDefinitionAndFittingBonusInTheInspector [
	| catalog oldCatalog carried original canonical loaded build handling row presentation graph fields |
	catalog := self catalog.
	oldCatalog := self catalog.
	original := oldCatalog named: 'Stoner LAMG' among: oldCatalog items.
	carried := original newInstance.
	canonical := catalog named: 'Stoner LAMG' among: catalog items.
	self deny: original == canonical.
	carried adoptWeaponHandlingFrom: canonical.
	self assert: carried item == original.
	loaded := STON fromString: (STON toString: carried).
	build := CGGearSet equippedItems: {loaded}.
	handling := self handlingFor: loaded in: build.
	self assert: handling stability closeTo: 0.8.
	row := CIInventoryEquipmentSummary
			item: 'handling-test'
			fromDefinition: (CIInventoryItemDefinition
					id: 'handling-test'
					name: 'Handling test'
					icon: nil)
			metadata: (Dictionary
					newFromPairs: #(#presentationKind 'weapon' #inventoryTypeCount 1)).
	row := row withCarriedObject: loaded.
	presentation := CGInventoryItemPresentation on: row.
	self
		assert: presentation weaponHandlingSection third second second
		closeTo: handling stability.
	graph := CGInventoryProfileGraph
			pageFor: {row}
			kind: 'equipmentCard'
			keyedBy: [ :ignored | 'handling-test' ]
			details: true
			next: nil.
	fields := (graph at: 'descriptions')
			select: [ :description | (description at: 'properties') includesKey: 'metadata:ciHandlingMaximum' ].
	self assert: fields size equals: 2.
	self
		assert: (fields
				allSatisfy: [ :field |
					(((field at: 'properties') at: 'metadata:ciHandlingMaximum') at: 'value')
						asNumber = 1 ])
]

{ #category : 'tests' }
CGTGWeaponHandlingTest >> testRenamedHandlingStatsPreserveLegacyFittingAfterReload [
	| current legacy item grip socket before after copy |
	current := self catalog.
	legacy := self catalog.
	item := (legacy named: 'Carbine 7' among: legacy items) newInstance.
	grip := legacy named: 'Angled Grip' among: legacy modifications.
	socket := item sockets
			detect: [ :each | (each acceptsMod: grip) and: [ each isLocked not ] ].
	item fit: grip in: socket.
	before := self handlingFor: item in: (CGGearSet equippedItems: {item}).
	legacy attributes
		do: [ :attribute | 
			(#(accuracy stability weaponHandling) includes: attribute catalogKey)
				ifTrue: [ attribute instVarNamed: 'catalogKey' put: nil ] ].
	current attributes
		do: [ :attribute | 
			(#(accuracy stability weaponHandling) includes: attribute catalogKey)
				ifTrue: [ attribute label: 'Renamed ' , attribute label ] ].
	item adoptWeaponHandlingFrom: (current named: 'Carbine 7' among: current items).
	copy := STON fromString: (STON toString: item).
	after := self handlingFor: copy in: (CGGearSet equippedItems: {copy}).
	self assert: after accuracy closeTo: before accuracy.
	self assert: after stability closeTo: before stability
]

{ #category : 'tests' }
CGTGWeaponHandlingTest >> testRenamedStatsKeepNumericWeaponCardValues [
	| catalog item row readCard baseline |
	catalog := self catalog.
	item := (catalog named: 'Carbine 7' among: catalog items) newInstance.
	row := CIInventoryEquipmentSummary
			item: 'stat-key-card'
			fromDefinition: (CIInventoryItemDefinition
					id: 'stat-key-card'
					name: 'Stat key card'
					icon: nil)
			metadata: (Dictionary
					newFromPairs: #(#presentationKind 'weapon' #inventoryTypeCount 1)).
	readCard := [ :carried | 
		(CGInventoryItemPresentation on: (row withCarriedObject: carried))
			weaponCardStats ].
	baseline := readCard value: item.
	self assert: baseline size equals: 3.
	item fixedAttributes
		do: [ :value | value attribute label: 'Renamed ' , value attribute label ].
	self
		assert: (readCard value: (STON fromString: (STON toString: item)))
		equals: baseline
]

{ #category : 'tests' }
CGTGWeaponHandlingTest >> testSpreadAndRecoilUseSeparateRatingsAndMatchTheReticle [
	| catalog carried gear highAccuracy highStability precise steady sampled minimumSpread |
	catalog := self catalog.
	carried := (catalog named: 'ACR' among: catalog items) newInstance.
	gear := CGGearSet equippedItems: {carried}.
	highAccuracy := CGWeaponHandling accuracy: 1 stability: 0.
	highStability := CGWeaponHandling accuracy: 0 stability: 1.
	precise := gear weaponAimStateFor: carried.
	steady := gear weaponAimStateFor: carried.
	minimumSpread := precise spreadRadiusUsing: highAccuracy.
	precise recordShotUsing: highAccuracy lateralSample: 0.5.
	steady recordShotUsing: highStability lateralSample: 0.5.
	self
		assert: (precise spreadRadiusUsing: highAccuracy)
				< (steady spreadRadiusUsing: highStability).
	self assert: precise reticleCentre x > steady reticleCentre x.
	self assert: precise reticleCentre y > steady reticleCentre y.
	sampled := precise shotOffsetFor: 1 @ 0 using: highAccuracy.
	self
		assert: sampled x - precise reticleCentre x
		closeTo: (precise spreadRadiusUsing: highAccuracy).
	self assert: sampled y equals: precise reticleCentre y.
	precise advanceBy: 0.1 using: highAccuracy.
	steady advanceBy: 0.1 using: highStability.
	self assert: (precise spreadRadiusUsing: highAccuracy) closeTo: minimumSpread.
	self
		assert: (steady spreadRadiusUsing: highStability) > carried type aimProfile idleSpread
]

{ #category : 'tests' }
CGTGWeaponHandlingTest >> testSustainedFireTalentChangesCurrentHandling [
	| catalog item build before after shot |
	catalog := self catalog.
	item := (catalog named: 'Born Great' among: catalog items) newInstance.
	build := CGGearSet equippedItems: {item}.
	before := self handlingFor: item in: build.
	shot := CGWeaponShotEvent
			confirmedFrom: item
			target: nil
			hit: false
			inCover: false
			at: 1.
	build receiveConfirmedEvent: shot.
	after := self handlingFor: item in: build.
	self assert: after accuracy closeTo: before accuracy + 0.01.
	self assert: after stability closeTo: before stability + 0.01
]

{ #category : 'tests' }
CGTGWeaponHandlingTest >> testTypicalShotgunAndRifleAccuracyCanOverlapOnTheSharedScale [
	| catalog sawedOff carbine sheriff lightweight |
	catalog := self catalog.
	sawedOff := catalog named: 'Sawed-Off Double Barrel' among: catalog items.
	carbine := catalog named: 'Carbine 7' among: catalog items.
	sheriff := catalog named: 'The Sheriff' among: catalog items.
	lightweight := catalog named: 'Lightweight M4' among: catalog items.
	self assert: sawedOff baseHandling accuracy < carbine baseHandling accuracy.
	self assert: sheriff baseHandling accuracy > lightweight baseHandling accuracy
]
