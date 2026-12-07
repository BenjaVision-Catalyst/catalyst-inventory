"
Builds a catalog from tagged source methods and resolves authoring names for the duration of a build.
"
Class {
	#name : 'CGCatalogBuilder',
	#superclass : 'CFObject',
	#instVars : [
		'catalog',
		'sources',
		'bindings',
		'typeRules',
		'talentLinks',
		'sourceMethod',
		'setPieces',
		'gameplayRuleLinks',
		'perkLinks'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'building' }
CGCatalogBuilder class >> build: aCatalogClass from: someSources [
	^ self new build: aCatalogClass from: someSources
]

{ #category : 'building' }
CGCatalogBuilder >> addLootFor: anItem from: someSources [
	someSources
		do: [ :source |
			| pool |
			pool := self resolve: source first.
			pool isLootPool ifFalse: [ self error: 'Expected a named loot pool' ].
			pool
				add: anItem
				requiringBlueprint: source second
				weight: source third ]
]

{ #category : 'building' }
CGCatalogBuilder >> build: aCatalogClass from: someSources [
	catalog := aCatalogClass new.
	sources := someSources asArray.
	bindings := Dictionary new.
	typeRules := IdentityDictionary new.
	talentLinks := OrderedCollection new.
	gameplayRuleLinks := OrderedCollection new.
	setPieces := OrderedCollection new.
	perkLinks := OrderedCollection new.
	#(attributeDefinition calculationGroupDefinition socketInterfaceDefinition specializationDefinition)
		do: [ :pragma | 
			self
				read: pragma
				buildWith: [ :definition | definition registerInCatalog: catalog ] ].
	self read: #statRuleDefinition buildWith: [ :spec | self buildStatRule: spec ].
	self read: #gameplayRuleDefinition buildWith: [ :rule | rule ].
	self
		read: #attributeModifierDefinition
		buildWith: [ :spec | self buildAttributeModifier: spec ].
	self
		read: #gameplayRuleSpec
		buildWith: [ :spec | self buildGameplayRule: spec ].
	self
		read: #talentDefinition
		buildWith: [ :declaration | declaration buildTalentIn: self ].
	self linkTalents.
	self read: #poolDefinition buildWith: [ :spec | self buildPool: spec ].
	self read: #itemTypeDefinition buildWith: [ :spec | self buildItemType: spec ].
	self
		read: #lootPoolDefinition
		buildWith: [ :pool | pool registerInCatalog: catalog ].
	self read: #modDefinition buildWith: [ :spec | self buildItem: spec ].
	self read: #itemSetDefinition buildWith: [ :spec | self buildItemSet: spec ].
	self buildSetPieces.
	self read: #itemDefinition buildWith: [ :spec | self buildItem: spec ].
	self
		read: #specializationPerkDefinition
		buildWith: [ :spec | self buildSpecializationPerk: spec ].
	self linkSpecializationPerks.
	self read: #itemPoolDefinition buildWith: [ :spec | self buildPool: spec ].
	self linkGameplayRules.
	^ catalog validate
]

{ #category : 'building' }
CGCatalogBuilder >> buildAttributeModifier: aSpec [
	^ CGAttributeStatModifierRule
		from: (self resolve: aSpec sourceAttribute)
		to: (self resolve: aSpec attribute)
		operation: aSpec operation
		group: (aSpec group ifNotNil: [ :name | self resolve: name ])
		scope: aSpec scope
]

{ #category : 'attributes' }
CGCatalogBuilder >> buildAttributeSlot: aSpec excluding: someAttributes [
	| rules |
	aSpec presetValue
		ifNotNil: [ :entry | 
			^ CGAttributeSlot
				preset: (CGAttributeValue attribute: (self resolve: entry key) magnitude: entry value) ].
	rules := aSpec maximums
			collect: [ :entry | 
				CGAttributeRollRule
					attribute: (self resolve: entry key)
					minimum: (aSpec minimumFor: entry key)
					maximum: entry value ].
	rules := rules reject: [ :rule | someAttributes includes: rule attribute ].
	^ aSpec pool
		ifNil: [ CGAttributeSlot rules: rules ]
		ifNotNil: [ :name | CGAttributeSlot pool: (self resolve: name) rules: rules ]
]

{ #category : 'building' }
CGCatalogBuilder >> buildGameplayRule: aSpec [
	| rule |
	rule := aSpec buildUsing: [ :names | self resolveAll: names ].
	aSpec needsLinking
		ifTrue: [ gameplayRuleLinks
				add: {aSpec.
						rule.
						sourceMethod} ].
	^ rule
]

{ #category : 'building' }
CGCatalogBuilder >> buildItem: aSpec [
	^ self buildItem: aSpec belongingTo: nil
]

{ #category : 'building' }
CGCatalogBuilder >> buildItem: aSpec belongingTo: aSet [
	| type membership |
	(aSet notNil and: [ aSpec setMembership notNil ])
		ifTrue: [ self error: 'A set piece already declares its membership' ].
	membership := aSet
			ifNil: [ aSpec setMembership ifNotNil: [ :name | self resolve: name ] ].
	type := self resolve: aSpec type.
	^ self
		define: aSpec itemClass
		from: aSpec
		configure: [ :item | 
			item
				type: type;
				setMembership: membership;
				attributeLayout: (self itemLayoutFor: aSpec inheriting: type attributeLayout);
				gameplayRules: (typeRules at: type) , (self resolveAll: aSpec gameplayRules).
			aSpec sockets
				ifNotEmpty: [ :socketSpecs | item sockets: (socketSpecs collect: [ :spec | self buildSocket: spec ]) ].
			aSpec overridesTypeTalentSlots
				ifTrue: [ item
						talentSlots: (aSpec talentSlots collect: [ :slot | self buildTalentSlot: slot ]) ].
			aSpec allowedTiers ifNotNil: [ :tiers | item allowedTiers: tiers ].
			aSpec requiredSpecialization
				ifNotNil: [ :name | item requiredSpecialization: (self resolve: name) ].
			aSpec
				configureDefinition: item
				resolvingWith: [ :names | self resolveAll: names ].
			type isSignatureWeaponType ifTrue: [ self linkSignatureWeapon: item ].
			self addLootFor: item from: aSpec lootSources ]
]

{ #category : 'building' }
CGCatalogBuilder >> buildItemSet: aSpec [
	| set |
	set := self
			define: aSpec setClass
			from: aSpec
			configure: [ :definition |
				definition
					pieceBonuses: (aSpec thresholds collect: [ :threshold | self buildSetBonus: threshold ]);
					slotUpgrades: (aSpec slotUpgrades
							collect: [ :entry |
								CGSetUpgrade
									type: (self resolve: entry first)
									talent: (self resolve: entry second)
									atPieces: entry third
									itemFeature: (entry at: 4 ifAbsent: [ false ]) ]).
				definition isClassifiedSet
					ifTrue: [ definition
							memberTypes: (aSpec pieces collect: [ :piece | self resolve: piece type ]) ] ].
	aSpec pieces
		do: [ :piece |
			setPieces
				add: {piece.
						set.
						sourceMethod.
						aSpec lootSources} ].
	^ set
]

{ #category : 'building' }
CGCatalogBuilder >> buildItemType: aSpec [
	| definition |
	definition := self
			define: aSpec typeClass
			from: aSpec
			configure: [ :type | 
				type attributeLayout: (self layoutFor: aSpec inheriting: CGAttributeLayout new).
				aSpec socketInterfaces
					ifNotEmpty: [ :names | type socketInterfaces: (self resolveAll: names) ].
				aSpec talentSlots
					ifNotEmpty: [ :slots | type talentSlots: (slots collect: [ :slot | self buildTalentSlot: slot ]) ].
				aSpec configureDefinition: type ].
	typeRules at: definition put: (self resolveAll: aSpec itemRules).
	^ definition
]

{ #category : 'building' }
CGCatalogBuilder >> buildPool: aSpec [
	^ self
		define: aSpec poolClass
		from: aSpec
		configure: [ :pool |
			aSpec members
				do: [ :member |
					(member isKindOf: Association)
						ifTrue: [ (pool isKindOf: CGItemPool)
								ifFalse: [ self error: 'Weights are supported by item pools' ].
							pool add: (self resolve: member key) weight: member value ]
						ifFalse: [ pool add: (self resolve: member) ] ] ]
]

{ #category : 'building' }
CGCatalogBuilder >> buildSetBonus: aSpec [
	| contributions |
	contributions := aSpec pve
			collect: [ :stat | self buildSetStat: stat combatMode: (aSpec pvp ifNotNil: [ #pve ]) ].
	aSpec pvp
		ifNotNil: [ :pvpStats | 
			contributions := contributions
					, (pvpStats collect: [ :stat | self buildSetStat: stat combatMode: #pvp ]) ].
	^ (CGSetBonus
		pieces: aSpec pieceCount
		attributes: #()
		talents: (self resolveAll: aSpec talentNames))
		statContributions: contributions;
		yourself
]

{ #category : 'building' }
CGCatalogBuilder >> buildSetPieces [
	setPieces
		do: [ :entry | 
			[ | item |
			item := self buildItem: entry first belongingTo: entry second.
			self addLootFor: item from: entry fourth ]
				on: Error
				do: [ :error | self error: entry third , ' (' , entry first label , '): ' , error messageText ] ]
]

{ #category : 'building' }
CGCatalogBuilder >> buildSetStat: aStat combatMode: aMode [
	^ CGStatContribution
		attribute: (self resolve: aStat attribute)
		operation: aStat operation
		group: (aStat group ifNotNil: [ :name | self resolve: name ])
		magnitude: aStat magnitude
		scope: (CGStatScope
				sourceType: (aStat sourceType ifNotNil: [ :name | self resolve: name ])
				combatMode: aMode)
]

{ #category : 'building' }
CGCatalogBuilder >> buildSocket: aSpec [
	| interface mod limits |
	interface := self resolve: aSpec interface.
	mod := aSpec fixedMod ifNotNil: [ :name | self resolve: name ].
	limits := aSpec valueLimits
			collect: [ :bounds | 
				CGSocketValueLimit
					attribute: (self resolve: bounds first)
					minimum: bounds second
					maximum: bounds third ].
	^ (CGItemSocket
		interface: interface
		allowedMods: (aSpec allowedMods ifNotNil: [ :names | self resolveAll: names ])
		valueLimits: limits
		fixedMod: mod)
		label: aSpec label;
		yourself
]

{ #category : 'building' }
CGCatalogBuilder >> buildSpecializationPerk: aSpec [
	| perk owners |
	perk := CGSpecializationPerk new
			label: aSpec label;
			comment: aSpec comment;
			category: aSpec category;
			yourself.
	owners := aSpec specialization
			ifNil: [ catalog specializations ]
			ifNotNil: [ :name | {self resolve: name} ].
	owners do: [ :specialization | specialization addPerk: perk ].
	perkLinks
		add: {perk.
				aSpec.
				sourceMethod}.
	^ perk
]

{ #category : 'building' }
CGCatalogBuilder >> buildStatRule: aSpec [
	^ catalog
		defineStatRuleFor: (self resolve: aSpec attribute)
		groups: (self resolveAll: aSpec groups)
		caps: aSpec caps
]

{ #category : 'talents' }
CGCatalogBuilder >> buildTalent: aSpec [
	| talent |
	talent := self
			define: CGTalent
			from: aSpec
			configure: [ :definition | 
				definition gameplayRules: (self resolveAll: aSpec gameplayRules).
				aSpec scope ifNotNil: [ :scope | definition scope: scope ] ].
	aSpec relatedTalents
		ifNotEmpty: [ :names | 
			talentLinks
				add: {talent.
						names.
						sourceMethod} ].
	^ talent
]

{ #category : 'building' }
CGCatalogBuilder >> buildTalentSlot: aDeclaration [
	| definition |
	definition := self resolve: aDeclaration value.
	^ aDeclaration key = #fixed
		ifTrue: [ CGTalentSlot fixed: definition ]
		ifFalse: [ CGTalentSlot pool: definition ]
]

{ #category : 'building' }
CGCatalogBuilder >> define: aDefinitionClass from: aSpec configure: aBlock [
	^ catalog
		define: aDefinitionClass
		named: aSpec label
		configure: [ :definition | 
			aSpec comment ifNotNil: [ :comment | definition comment: comment ].
			aBlock value: definition ]
]

{ #category : 'attributes' }
CGCatalogBuilder >> itemLayoutFor: aSpec inheriting: aLayout [
	| majors minor |
	aSpec usesOwnAttributeSlots
		ifTrue: [ ^ self
				layoutFor: aSpec
				inheriting: (CGAttributeLayout
						fixed: aLayout fixedValues
						major: #()
						minor: #()) ].
	majors := aSpec majorPresets.
	minor := aSpec minorPreset.
	(majors isEmpty and: [ minor isNil ])
		ifTrue: [ ^ self layoutFor: aSpec inheriting: aLayout ].
	^ self
		layoutFor: aSpec
		inheriting: (CGAttributeLayout
				fixed: aLayout fixedValues
				major: (self majorSlotsFrom: aLayout replacing: majors)
				minor: (self minorSlotsFrom: aLayout replacingWith: minor))
]

{ #category : 'attributes' }
CGCatalogBuilder >> layoutFor: aSpec inheriting: aLayout [
	| fixed fixedAttributes major majorAttributes minor |
	fixed := aSpec fixedAttributes
			collect: [ :entry | CGAttributeValue attribute: (self resolve: entry key) magnitude: entry value ].
	fixedAttributes := IdentitySet withAll: (fixed collect: #attribute).
	major := aLayout majorSlots
			, (aSpec majorSlots
					collect: [ :slot | self buildAttributeSlot: slot excluding: #() ]).
	majorAttributes := IdentitySet
			withAll: (major flatCollect: [ :slot | slot rules collect: #attribute ]).
	minor := aLayout minorSlots
			, (aSpec minorSlots
					collect: [ :slot | 
						self
							buildAttributeSlot: slot
							excluding: (slot excludeMajor ifTrue: [ majorAttributes ] ifFalse: [ #() ]) ]).
	^ CGAttributeLayout
		fixed: fixed
				, (aLayout fixedValues
						reject: [ :value | fixedAttributes includes: value attribute ])
		major: major
		minor: minor
]

{ #category : 'building' }
CGCatalogBuilder >> linkGameplayRules [
	gameplayRuleLinks
		do: [ :entry | 
			[ entry first link: entry second using: [ :names | self resolveAll: names ] ]
				on: Error
				do: [ :error | self error: entry third , ': ' , error messageText ] ]
]

{ #category : 'building' }
CGCatalogBuilder >> linkSignatureWeapon: anItem [
	| specialization |
	specialization := anItem requiredSpecialization
			ifNil: [ self error: 'A signature weapon requires a specialization' ].
	specialization signatureWeapon
		ifNotNil: [ self error: 'The specialization already has a signature weapon' ].
	specialization signatureWeapon: anItem
]

{ #category : 'building' }
CGCatalogBuilder >> linkSpecializationPerks [
	perkLinks
		do: [ :link | 
			| perk spec |
			perk := link first.
			spec := link second.
			[ perk
				linkPrerequisites: (self resolveAll: spec prerequisites)
				excluding: (self resolveAll: spec exclusiveWith)
				reward: (spec reward ifNotNil: [ :name | self resolve: name ])
				rules: (self resolveAll: spec gameplayRules) ]
				on: Error
				do: [ :error | self error: link third , ': ' , error messageText ] ]
]

{ #category : 'talents' }
CGCatalogBuilder >> linkTalents [
	talentLinks
		do: [ :link | 
			| talent |
			talent := link first.
			[ link second
				do: [ :name | 
					| related |
					related := self resolve: name.
					talent addRelatedTalent: related.
					related addRelatedTalent: talent ] ]
				on: Error
				do: [ :error | self error: link third , ': ' , error messageText ] ]
]

{ #category : 'attributes' }
CGCatalogBuilder >> majorSlotsFrom: aLayout replacing: presets [
	| slots |
	slots := aLayout majorSlots.
	presets
		keysAndValuesDo: [ :name :magnitude | 
			| attribute matches |
			attribute := self resolve: name.
			matches := slots
					select: [ :slot | slot rules size = 1 and: [ slot rules first attribute == attribute ] ].
			matches size = 1
				ifFalse: [ self error: 'Expected a single inherited major slot for ' , attribute label ].
			slots
				at: (slots findFirst: [ :slot | slot == matches first ])
				put: (CGAttributeSlot
						preset: (CGAttributeValue attribute: attribute magnitude: magnitude)) ].
	^ slots
]

{ #category : 'attributes' }
CGCatalogBuilder >> minorSlotsFrom: aLayout replacingWith: aPreset [
	aPreset ifNil: [ ^ aLayout minorSlots ].
	aLayout minorSlots size = 1
		ifFalse: [ self error: 'Expected a single inherited minor slot' ].
	^ {CGAttributeSlot
			preset: (CGAttributeValue
					attribute: (self resolve: aPreset key)
					magnitude: aPreset value)}
]

{ #category : 'building' }
CGCatalogBuilder >> read: aPragma buildWith: aBlock [
	sources
		do: [ :source | 
			((Pragma allNamed: aPragma in: source class) collect: #methodSelector)
				asSortedCollection
				do: [ :selector | 
					| definition |
					sourceMethod := source class name asString , '>>' , selector asString.
					[ (bindings includesKey: selector)
						ifTrue: [ self error: 'Duplicate definition name #' , selector asString ].
					definition := source perform: selector.
					(#(attributeDefinition calculationGroupDefinition) includes: aPragma)
						ifTrue: [ definition catalogKey ifNil: [ definition catalogKey: selector ] ].
					bindings at: selector put: (aBlock value: definition) ]
						on: Error
						do: [ :error | 
							self
								error: sourceMethod , ': ' , (error messageText ifNil: [ error description ]) ] ] ]
]

{ #category : 'talents' }
CGCatalogBuilder >> registerTalent: aTalent [
	^ catalog registerTalent: aTalent
]

{ #category : 'resolving' }
CGCatalogBuilder >> resolve: aName [
	^ bindings
		at: aName
		ifAbsent: [ self error: 'Unknown definition #' , aName asString ]
]

{ #category : 'resolving' }
CGCatalogBuilder >> resolveAll: someNames [
	^ someNames collect: [ :name | self resolve: name ]
]
