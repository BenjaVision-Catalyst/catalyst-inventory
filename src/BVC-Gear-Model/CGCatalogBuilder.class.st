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
		'sourceMethod'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'building' }
CGCatalogBuilder class >> build: aCatalogClass from: someSources [
	^ self new build: aCatalogClass from: someSources
]

{ #category : 'building' }
CGCatalogBuilder >> build: aCatalogClass from: someSources [
	catalog := aCatalogClass new.
	sources := someSources asArray.
	bindings := Dictionary new.
	typeRules := IdentityDictionary new.
	talentLinks := OrderedCollection new.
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
		buildWith: [ :spec | spec buildUsing: [ :names | self resolveAll: names ] ].
	self
		read: #talentDefinition
		buildWith: [ :declaration | declaration buildTalentIn: self ].
	self linkTalents.
	self read: #poolDefinition buildWith: [ :spec | self buildPool: spec ].
	self read: #itemTypeDefinition buildWith: [ :spec | self buildItemType: spec ].
	self read: #modDefinition buildWith: [ :spec | self buildItem: spec ].
	self read: #itemDefinition buildWith: [ :spec | self buildItem: spec ].
	self read: #itemPoolDefinition buildWith: [ :spec | self buildPool: spec ].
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
	| maximums |
	maximums := (aSpec maximums
			collect: [ :entry | (self resolve: entry key) -> entry value ])
			reject: [ :entry | someAttributes includes: entry key ].
	^ aSpec pool
		ifNil: [ CGAttributeSlot attribute: maximums first key maximum: maximums first value ]
		ifNotNil: [ :name | CGAttributeSlot pool: (self resolve: name) maximums: maximums ]
]

{ #category : 'building' }
CGCatalogBuilder >> buildItem: aSpec [
	| type |
	type := self resolve: aSpec type.
	^ self
		define: aSpec itemClass
		from: aSpec
		configure: [ :item | 
			item
				type: type;
				attributeLayout: (self layoutFor: aSpec inheriting: type attributeLayout);
				gameplayRules: (typeRules at: type) , (self resolveAll: aSpec gameplayRules).
			aSpec sockets
				ifNotEmpty: [ :socketSpecs | item sockets: (socketSpecs collect: [ :spec | self buildSocket: spec ]) ].
			aSpec overridesTypeTalentSlots
				ifTrue: [ item
						talentSlots: (aSpec talentSlots collect: [ :slot | self buildTalentSlot: slot ]) ].
			aSpec allowedTiers ifNotNil: [ :tiers | item allowedTiers: tiers ].
			aSpec requiredSpecialization
				ifNotNil: [ :name | item requiredSpecialization: (self resolve: name) ].
			aSpec configureDefinition: item ]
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
		configure: [ :pool | aSpec members do: [ :name | pool add: (self resolve: name) ] ]
]

{ #category : 'building' }
CGCatalogBuilder >> buildSocket: aSpec [
	| interface mod socket |
	interface := self resolve: aSpec interface.
	mod := aSpec fixedMod ifNotNil: [ :name | self resolve: name ].
	socket := mod
			ifNil: [ CGItemSocket interface: interface ]
			ifNotNil: [ CGItemSocket interface: interface fixedMod: mod ].
	^ socket
		label: aSpec label;
		yourself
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

{ #category : 'building' }
CGCatalogBuilder >> read: aPragma buildWith: aBlock [
	sources
		do: [ :source | 
			((Pragma allNamed: aPragma in: source class) collect: #methodSelector)
				asSortedCollection
				do: [ :selector | 
					sourceMethod := source class name asString , '>>' , selector asString.
					[ (bindings includesKey: selector)
						ifTrue: [ self error: 'Duplicate definition name #' , selector asString ].
					bindings at: selector put: (aBlock value: (source perform: selector)) ]
						on: Error
						do: [ :error | self error: sourceMethod , ': ' , error messageText ] ] ]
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
