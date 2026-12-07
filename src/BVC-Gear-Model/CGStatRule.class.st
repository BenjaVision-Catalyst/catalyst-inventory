"
Combines the applicable contributions and caps for a Gear stat.
"
Class {
	#name : 'CGStatRule',
	#superclass : 'CFObject',
	#instVars : [
		'attribute',
		'groups',
		'caps'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGStatRule class >> attribute: anAttribute groups: someGroups [
	^ self
		attribute: anAttribute
		groups: someGroups
		caps: #()
]

{ #category : 'instance creation' }
CGStatRule class >> attribute: anAttribute groups: someGroups caps: someCaps [
	^ self new
		initializeAttribute: anAttribute
		groups: someGroups
		caps: someCaps
]

{ #category : 'validation' }
CGStatRule >> acceptsCap: aCap [
	| stage |
	(aCap isKindOf: CGStatCap) ifFalse: [ ^ false ].
	stage := aCap stage.
	^ (#(afterFlat final) includes: stage)
		or: [ groups anySatisfy: [ :group | group == stage ] ]
]

{ #category : 'validation' }
CGStatRule >> acceptsContribution: aContribution [
	^ (aContribution isKindOf: CGStatContribution)
		and: [ (attribute hasSameStatIdentityAs: aContribution attribute)
				and: [ aContribution group isNil
						or: [ groups
								anySatisfy: [ :group | group hasSameStatIdentityAs: aContribution group ] ] ] ]
]

{ #category : 'evaluation' }
CGStatRule >> amplify: aValue contributions: someContributions [
	| amplifiers |
	amplifiers := someContributions
			select: [ :contribution | contribution operation == #amplifier ].
	^ amplifiers
		inject: aValue
		into: [ :running :contribution | running * contribution magnitude ]
]

{ #category : 'evaluation' }
CGStatRule >> applyCapAt: aStage to: aValue [
	| cap |
	cap := caps detect: [ :each | each stage == aStage ] ifNone: [ ^ aValue ].
	^ cap applyTo: aValue
]

{ #category : 'evaluation' }
CGStatRule >> applyGroup: aGroup to: aValue contributions: someContributions [
	| groupContributions factor |
	groupContributions := someContributions
			select: [ :contribution | aGroup hasSameStatIdentityAs: contribution group ].
	factor := 1
			+ (groupContributions inject: 0 into: [ :total :bonus | total + bonus magnitude ]).
	^ self applyCapAt: aGroup to: aValue * factor
]

{ #category : 'accessing' }
CGStatRule >> attribute [
	^ attribute
]

{ #category : 'descriptions' }
CGStatRule >> attributeDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #attribute;
		label: 'Calculated attribute';
		classes: {CGAttribute};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGStatRule >> caps [
	^ caps copy
]

{ #category : 'descriptions' }
CGStatRule >> capsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #caps;
		label: 'Stat caps';
		classes: {CGStatCap};
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'publishing' }
CGStatRule >> catalogDependencies [
	^ {attribute} , self groups , self caps
]

{ #category : 'accessing' }
CGStatRule >> groups [
	^ groups copy
]

{ #category : 'descriptions' }
CGStatRule >> groupsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #groups;
		label: 'Calculation groups in order';
		classes: {CGCalculationGroup};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CGStatRule >> initializeAttribute: anAttribute groups: someGroups caps: someCaps [
	(anAttribute isKindOf: CGAttribute)
		ifFalse: [ self error: 'Expected the attribute calculated by the stat rule' ].
	(someGroups allSatisfy: [ :group | group isKindOf: CGCalculationGroup ])
		ifFalse: [ self error: 'Expected calculation groups' ].
	(IdentitySet withAll: someGroups) size = someGroups size
		ifFalse: [ self error: 'A calculation group can be applied only once' ].
	attribute := anAttribute.
	groups := someGroups asArray copy.
	self validateCaps: someCaps.
	caps := someCaps asArray copy.
	^ self
]

{ #category : 'validation' }
CGStatRule >> validateCaps: someCaps [
	(someCaps allSatisfy: [ :cap | self acceptsCap: cap ])
		ifFalse: [ self error: 'A cap must refer to a stage of this stat rule' ].
	(IdentitySet withAll: (someCaps collect: #stage)) size = someCaps size
		ifFalse: [ self error: 'Use one cap per calculation stage' ]
]

{ #category : 'evaluation' }
CGStatRule >> valueFrom: aBase contributions: someContributions [
	| value flat resolved |
	CGAttributeValue validateMagnitude: aBase.
	(someContributions
		allSatisfy: [ :contribution | self acceptsContribution: contribution ])
		ifFalse: [ self
				error: 'A contribution refers to an attribute or calculation group outside this stat rule' ].
	flat := someContributions
			select: [ :contribution | contribution operation == #flat ].
	value := self
			applyCapAt: #afterFlat
			to: aBase + (flat inject: 0 into: [ :total :bonus | total + bonus magnitude ]).
	groups
		do: [ :group | 
			value := self
					applyGroup: group
					to: value
					contributions: someContributions ].
	value := self amplify: value contributions: someContributions.
	resolved := someContributions
			select: [ :contribution | contribution operation == #flatAfterAmplifiers ].
	^ self
		applyCapAt: #final
		to: value + (resolved inject: 0 into: [ :total :bonus | total + bonus magnitude ])
]
