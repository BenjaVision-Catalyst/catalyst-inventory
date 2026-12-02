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
		'typeRules'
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
	#(attributeDefinition calculationGroupDefinition socketInterfaceDefinition specializationDefinition talentDefinition)
		do: [ :pragma | 
			self
				read: pragma
				buildWith: [ :definition | definition registerInCatalog: catalog ] ].
	self read: #statRuleDefinition buildWith: [ :spec | self buildStatRule: spec ].
	self read: #gameplayRuleDefinition buildWith: [ :rule | rule ].
	self
		read: #attributeModifierDefinition
		buildWith: [ :spec | self buildAttributeModifier: spec ].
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
	^ catalog
		define: aSpec itemClass
		named: aSpec label
		configure: [ :item | 
			item
				type: type;
				attributeLayout: (self layoutFor: aSpec inheriting: type attributeLayout);
				gameplayRules: (typeRules at: type) , (self resolveAll: aSpec gameplayRules).
			aSpec sockets
				ifNotEmpty: [ :socketSpecs | item sockets: (socketSpecs collect: [ :spec | self buildSocket: spec ]) ].
			aSpec talentSlots
				ifNotEmpty: [ :slots | item talentSlots: (slots collect: [ :slot | self buildTalentSlot: slot ]) ].
			aSpec requiredSpecialization
				ifNotNil: [ :name | item requiredSpecialization: (self resolve: name) ].
			aSpec configureDefinition: item ]
]

{ #category : 'building' }
CGCatalogBuilder >> buildItemType: aSpec [
	| definition |
	definition := catalog
			define: aSpec typeClass
			named: aSpec label
			configure: [ :type | 
				type attributeLayout: (self layoutFor: aSpec inheriting: CGAttributeLayout new).
				aSpec socketInterfaces
					ifNotEmpty: [ :names | type socketInterfaces: (self resolveAll: names) ].
				aSpec configureDefinition: type ].
	typeRules at: definition put: (self resolveAll: aSpec itemRules).
	^ definition
]

{ #category : 'building' }
CGCatalogBuilder >> buildPool: aSpec [
	^ catalog
		define: aSpec poolClass
		named: aSpec label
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

{ #category : 'building' }
CGCatalogBuilder >> buildTalentSlot: aDeclaration [
	| definition |
	definition := self resolve: aDeclaration value.
	^ aDeclaration key = #fixed
		ifTrue: [ CGTalentSlot fixed: definition ]
		ifFalse: [ CGTalentSlot pool: definition ]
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
CGCatalogBuilder >> read: aPragma buildWith: aBlock [
	sources
		do: [ :source | 
			((Pragma allNamed: aPragma in: source class) collect: #methodSelector)
				asSortedCollection
				do: [ :selector | 
					| sourceMethod |
					sourceMethod := source class name asString , '>>' , selector asString.
					[ (bindings includesKey: selector)
						ifTrue: [ self error: 'Duplicate definition name #' , selector asString ].
					bindings at: selector put: (aBlock value: (source perform: selector)) ]
						on: Error
						do: [ :error | self error: sourceMethod , ': ' , error messageText ] ] ]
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
