Class {
	#name : 'CIManufacturingCatalog',
	#superclass : 'Object',
	#category : 'BVC-Inventory-Runtime',
	#package : 'BVC-Inventory-Runtime'
}

{ #category : 'definitions' }
CIManufacturingCatalog class >> allocationFor: level storage: stock inventory: pack [
	"Quote each ingredient independently. A shortfall rejects the entire bill."
	| bill |
	bill := OrderedCollection new.
	(level at: 'inputs') do: [:input |
		| id count stored carried |
		id := input at: 'id'.
		count := input at: 'count'.
		stored := count min: (stock at: id ifAbsent: [0]).
		carried := count - stored.
		(pack at: id ifAbsent: [0]) < carried ifTrue: [ ^ nil ].
		bill add: {id. stored. carried} ].
	^ bill asArray
]

{ #category : 'definitions' }
CIManufacturingCatalog class >> cycleTerms: level [
	"Keep the original seven-field cycle snapshot readable across catalogue changes."
	^ {level at: 'name'. level at: 'output'. (level at: 'inputs') first at: 'count'.
		level at: 'seconds'. level at: 'energy'. level at: 'wear'. level at: 'abrasive'}
]

{ #category : 'definitions' }
CIManufacturingCatalog class >> level: name output: count seconds: duration energy: energy wear: wear abrasive: abrasive inputs: rows [
	"Inputs are whole units of a named material. Repeated IDs would double count stock."
	| inputs |
	inputs := rows collect: [:row |
		Dictionary newFromPairs: {'id'. row first. 'label'. row second. 'count'. row third}].
	^ Dictionary newFromPairs: {'name'. name. 'output'. count. 'seconds'. duration.
		'energy'. energy. 'wear'. wear. 'abrasive'. abrasive. 'inputs'. inputs}
]

{ #category : 'definitions' }
CIManufacturingCatalog class >> machine: id label: name operations: capabilities queue: slots recipes: recipes [
	| seen |
	seen := Set new.
	self assert: (id notEmpty and: [name notEmpty and: [slots isInteger and: [slots > 0]]]).
	self assert: recipes notEmpty.
	recipes do: [:recipe |
		self assert: (capabilities includes: (recipe at: 'operation')).
		self assert: (seen includes: (recipe at: 'id')) not.
		seen add: (recipe at: 'id').
		self validateRecipe: recipe ].
	^ Dictionary newFromPairs: {'schema'. 1. 'id'. id. 'label'. name. 'operations'. capabilities.
		'queueCapacity'. slots. 'recipes'. recipes}
]

{ #category : 'definitions' }
CIManufacturingCatalog class >> machineNamed: id [
	^ self machines detect: [:machine | (machine at: 'id') = id] ifNone: [nil]
]

{ #category : 'definitions' }
CIManufacturingCatalog class >> machines [
	^ {self machine: 'Finisher' label: 'Finisher' operations: #('Refine' 'Polish') queue: 8 recipes: {self refineGranite. self polishGranite}}
]

{ #category : 'definitions' }
CIManufacturingCatalog class >> offer: token on: machine [
	^ (machine at: 'recipes') detect: [:recipe | (recipe at: 'offer') = token] ifNone: [nil]
]

{ #category : 'definitions' }
CIManufacturingCatalog class >> polishGranite [
	^ self recipe: 'PolishGranite' revision: 2 operation: 'Polish'
		effect: 'Fine abrasive smooths the cut faces. Buffing brings out the grain and leaves a reflective finish.'
		product: 'PolishedGraniteBlock' label: 'Polished Granite Block' levels: {
			self level: 'Single' output: 1 seconds: 12 energy: 120 wear: 40 abrasive: 10 inputs: #(('RefinedGraniteBlock' 'Refined Granite Block' 1)).
			self level: 'Bulk' output: 10 seconds: 120 energy: 1150 wear: 385 abrasive: 97 inputs: #(('RefinedGraniteBlock' 'Refined Granite Block' 10)).
			self level: 'Mass' output: 100 seconds: 1200 energy: 11100 wear: 3720 abrasive: 940 inputs: #(('RefinedGraniteBlock' 'Refined Granite Block' 100))}
]

{ #category : 'definitions' }
CIManufacturingCatalog class >> recipe: id revision: revision operation: operation effect: effect product: product label: name levels: levels [
	^ Dictionary newFromPairs: {'id'. id. 'offer'. id , '.v' , revision asString.
		'operation'. operation. 'effect'. effect. 'product'. product. 'label'. name.
		'proficiency'. 10. 'levels'. levels}
]

{ #category : 'definitions' }
CIManufacturingCatalog class >> recipes [
	"Each progression identity appears once, even when more than one machine supports it."
	| byId |
	byId := OrderedDictionary new.
	self machines do: [:machine |
		(machine at: 'recipes') do: [:recipe |
			byId at: (recipe at: 'id') ifPresent: [:other | self assert: other = recipe] ifAbsentPut: [recipe]]].
	^ byId values asArray
]

{ #category : 'definitions' }
CIManufacturingCatalog class >> refineGranite [
	^ self recipe: 'RefineGranite' revision: 2 operation: 'Refine'
		effect: 'The saw squares each block, trims rough edges and washes away stone dust.'
		product: 'RefinedGraniteBlock' label: 'Refined Granite Block' levels: {
			self level: 'Single' output: 1 seconds: 12 energy: 100 wear: 50 abrasive: 10 inputs: #(('GraniteBlock' 'Rough Granite Block' 1)).
			self level: 'Bulk' output: 10 seconds: 120 energy: 950 wear: 480 abrasive: 96 inputs: #(('GraniteBlock' 'Rough Granite Block' 10)).
			self level: 'Mass' output: 100 seconds: 1200 energy: 9000 wear: 4600 abrasive: 920 inputs: #(('GraniteBlock' 'Rough Granite Block' 100))}
]

{ #category : 'definitions' }
CIManufacturingCatalog class >> validateRecipe: recipe [
	| levels |
	#('id' 'offer' 'label' 'operation' 'effect' 'product') do: [:key | self assert: (recipe at: key) notEmpty].
	self assert: ((recipe at: 'id') includes: $.) not.
	self assert: ((recipe at: 'offer') beginsWith: (recipe at: 'id') , '.v').
	levels := recipe at: 'levels'.
	self assert: (levels collect: [:level | level at: 'name']) = #('Single' 'Bulk' 'Mass').
	self assert: (levels collect: [:level | level at: 'output']) = #(1 10 100).
	levels do: [:level |
		| inputs ids |
		#('output' 'seconds' 'energy' 'wear' 'abrasive') do: [:field |
			| value |
			value := level at: field.
			self assert: (value isInteger and: [value between: 0 and: 2147483647]) ].
		self assert: (level at: 'seconds') > 0.
		inputs := level at: 'inputs'.
		ids := inputs collect: [:each | each at: 'id'].
		self assert: (ids notEmpty and: [ids asSet size = ids size]).
		inputs do: [:each |
			self assert: (each at: 'id') notEmpty.
			self assert: (each at: 'label') notEmpty.
			self assert: ((each at: 'count') isInteger and: [(each at: 'count') between: 1 and: 2147483647]) ] ]
]
