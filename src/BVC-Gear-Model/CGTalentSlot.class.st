"
An item talent slot supplied by a fixed talent or a reusable talent pool.
"
Class {
	#name : 'CGTalentSlot',
	#superclass : 'CFObject',
	#instVars : [
		'fixedTalent',
		'talentPool'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGTalentSlot class >> fixed: aTalent [
	(aTalent isKindOf: CGTalent) ifFalse: [ self error: 'Expected a Gear talent' ].
	^ self new initializeFixedTalent: aTalent pool: nil
]

{ #category : 'instance creation' }
CGTalentSlot class >> pool: aTalentPool [
	(aTalentPool isKindOf: CGTalentPool)
		ifFalse: [ self error: 'Expected a talent pool' ].
	^ self new initializeFixedTalent: nil pool: aTalentPool
]

{ #category : 'validation' }
CGTalentSlot class >> validatedCopyOf: someSlots [
	(someSlots allSatisfy: [ :slot | slot isKindOf: self ])
		ifFalse: [ self error: 'Expected talent slots' ].
	(IdentitySet withAll: someSlots) size = someSlots size
		ifFalse: [ self error: 'Each talent slot may appear only once in a layout' ].
	^ someSlots asArray copy
]

{ #category : 'testing' }
CGTalentSlot >> acceptsTalent: aTalent [
	^ fixedTalent
		ifNil: [ talentPool notNil and: [ talentPool includes: aTalent ] ]
		ifNotNil: [ fixedTalent == aTalent ]
]

{ #category : 'publishing' }
CGTalentSlot >> catalogDependencies [
	^ {fixedTalent.
		talentPool}
]

{ #category : 'accessing' }
CGTalentSlot >> fixedTalent [
	^ fixedTalent
]

{ #category : 'descriptions' }
CGTalentSlot >> fixedTalentDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #fixedTalent;
		label: 'Fixed talent';
		classes: {CGTalent};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'testing' }
CGTalentSlot >> hasAvailableTalent [
	^ fixedTalent notNil
		or: [ talentPool notNil and: [ talentPool members notEmpty ] ]
]

{ #category : 'initialization' }
CGTalentSlot >> initializeFixedTalent: aTalent pool: aTalentPool [
	fixedTalent := aTalent.
	talentPool := aTalentPool.
	^ self
]

{ #category : 'selection' }
CGTalentSlot >> selectUsing: aRandom requested: aTalent [
	aTalent
		ifNotNil: [ (self acceptsTalent: aTalent)
				ifFalse: [ self error: 'The requested talent is unavailable in this slot' ].
			^ aTalent ].
	^ fixedTalent
		ifNil: [ talentPool drawUsing: [ :size | CGPool randomIndexFor: size using: aRandom ] ]
]

{ #category : 'accessing' }
CGTalentSlot >> talentPool [
	^ talentPool
]

{ #category : 'descriptions' }
CGTalentSlot >> talentPoolDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #talentPool;
		label: 'Talent pool';
		classes: {CGTalentPool};
		priority: 20;
		beReadOnly;
		yourself
]
