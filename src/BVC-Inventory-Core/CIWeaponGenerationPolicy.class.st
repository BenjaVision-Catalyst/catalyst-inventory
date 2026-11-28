Class {
	#name : 'CIWeaponGenerationPolicy',
	#superclass : 'CFObject',
	#instVars : [
		'damageRollRule',
		'talents',
		'sockets',
		'fixedAttributes'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIWeaponGenerationPolicy class >> damage: rule talents: talentDefinitions sockets: socketDefinitions [
	^ self new
		initializeDamage: rule
		talents: talentDefinitions
		sockets: socketDefinitions
]

{ #category : 'instance creation' }
CIWeaponGenerationPolicy class >> damage: rule talents: talentDefinitions sockets: socketDefinitions fixedAttributes: attributes [
	^ (self
		damage: rule
		talents: talentDefinitions
		sockets: socketDefinitions) initializeFixedAttributes: attributes
]

{ #category : 'accessing' }
CIWeaponGenerationPolicy >> damageRollRule [
	^ damageRollRule
]

{ #category : 'descriptions' }
CIWeaponGenerationPolicy >> damageRollRuleDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #damageRollRule;
		label: 'Weapon damage roll';
		classes: {CIWeaponDamageRollRule};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponGenerationPolicy >> fixedAttributes [
	^ fixedAttributes ifNil: [ #() ] ifNotNil: #copy
]

{ #category : 'descriptions' }
CIWeaponGenerationPolicy >> fixedAttributesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #fixedAttributes;
		label: 'Fixed attributes';
		classes: {CIWeaponFixedAttribute};
		reference: (MAStringDescription new
				accessor: #label;
				yourself) asContainer;
		beOrdered;
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'generation' }
CIWeaponGenerationPolicy >> generateWithDamageRoll: supplied using: randomSample [
	| damage |
	damage := damageRollRule valueFrom: supplied.
	^ CIWeaponGeneration
		damageRoll: damage
		talent: (self rollTalentUsing: randomSample)
]

{ #category : 'initialization' }
CIWeaponGenerationPolicy >> initializeDamage: rule talents: talentDefinitions sockets: socketDefinitions [
	(rule isKindOf: CIWeaponDamageRollRule)
		ifFalse: [ self error: 'Weapon generation requires a damage roll rule' ].
	damageRollRule := rule.
	talents := talentDefinitions collect: #copy as: Array.
	sockets := socketDefinitions asArray copy.
	^ self
]

{ #category : 'initialization' }
CIWeaponGenerationPolicy >> initializeFixedAttributes: attributes [
	(attributes
		allSatisfy: [ :attribute | attribute isKindOf: CIWeaponFixedAttribute ])
		ifFalse: [ self error: 'Expected fixed weapon attribute objects' ].
	fixedAttributes := attributes asArray copy.
	^ self
]

{ #category : 'generation' }
CIWeaponGenerationPolicy >> rollTalentUsing: randomSample [
	| sample |
	talents isEmpty ifTrue: [ ^ nil ].
	talents size = 1 ifTrue: [ ^ talents first copy ].
	sample := randomSample value.
	(sample isNumber and: [ sample >= 0 and: [ sample < 1 ] ])
		ifFalse: [ self error: 'Talent sample must be in [0, 1)' ].
	^ (talents at: (sample * talents size) floor + 1) copy
]

{ #category : 'accessing' }
CIWeaponGenerationPolicy >> sockets [
	^ sockets copy
]

{ #category : 'descriptions' }
CIWeaponGenerationPolicy >> socketsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #sockets;
		label: 'Sockets';
		classes: {CIWeaponSocket};
		reference: (MAStringDescription new
				accessor: #mountKindName;
				yourself) asContainer;
		beOrdered;
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponGenerationPolicy >> talents [
	^ talents collect: #copy
]

{ #category : 'descriptions' }
CIWeaponGenerationPolicy >> talentsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #talents;
		label: 'Talent pool';
		classes: {CIItemTalent};
		reference: (MAStringDescription new
				accessor: #displayName;
				yourself) asContainer;
		beOrdered;
		priority: 20;
		beReadOnly;
		yourself
]
