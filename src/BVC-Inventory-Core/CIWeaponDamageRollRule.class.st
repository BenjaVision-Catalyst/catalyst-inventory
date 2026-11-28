Class {
	#name : 'CIWeaponDamageRollRule',
	#superclass : 'CFObject',
	#instVars : [
		'minimum',
		'maximum'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIWeaponDamageRollRule class >> minimum: lower maximum: upper [
	^ self new initializeMinimum: lower maximum: upper
]

{ #category : 'instance creation' }
CIWeaponDamageRollRule class >> pathfinderBaseline [
	^ self minimum: 0.0 maximum: 0.15
]

{ #category : 'accessing' }
CIWeaponDamageRollRule >> fixedValue [
	^ minimum = maximum ifTrue: [ minimum ]
]

{ #category : 'descriptions' }
CIWeaponDamageRollRule >> fixedValueDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #fixedValue;
		label: 'Fixed damage fraction';
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIWeaponDamageRollRule >> initializeMinimum: lower maximum: upper [
	((lower isNumber and: [ lower asFloat isFinite and: [ lower >= 0 ] ])
		and: [ upper isNumber and: [ upper asFloat isFinite and: [ upper >= lower ] ] ])
		ifFalse: [ self error: 'Invalid weapon damage roll bounds' ].
	minimum := lower.
	maximum := upper.
	^ self
]

{ #category : 'accessing' }
CIWeaponDamageRollRule >> maximum [
	^ maximum
]

{ #category : 'descriptions' }
CIWeaponDamageRollRule >> maximumDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #maximum;
		label: 'Maximum damage fraction';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponDamageRollRule >> minimum [
	^ minimum
]

{ #category : 'descriptions' }
CIWeaponDamageRollRule >> minimumDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #minimum;
		label: 'Minimum damage fraction';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'generation' }
CIWeaponDamageRollRule >> valueFrom: supplied [
	| value |
	value := supplied ifNil: [ self fixedValue ].
	value ifNil: [ self error: 'A weapon damage roll is required' ].
	(value isNumber
		and: [ value asFloat isFinite and: [ value between: minimum and: maximum ] ])
		ifFalse: [ self error: 'Weapon damage roll is outside the allowed bounds' ].
	^ value
]
