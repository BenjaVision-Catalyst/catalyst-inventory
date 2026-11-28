Class {
	#name : 'CIWeaponAttachmentEffect',
	#superclass : 'CFObject',
	#instVars : [
		'stat',
		'unit',
		'magnitude'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIWeaponAttachmentEffect class >> stat: aStat unit: aUnit magnitude: value [
	^ self new
		initializeStat: aStat
		unit: aUnit
		magnitude: value
]

{ #category : 'initialization' }
CIWeaponAttachmentEffect >> initializeStat: aStat unit: aUnit magnitude: value [
	stat := aStat.
	unit := aUnit.
	magnitude := value.
	^ self
]

{ #category : 'accessing' }
CIWeaponAttachmentEffect >> magnitude [
	^ magnitude
]

{ #category : 'descriptions' }
CIWeaponAttachmentEffect >> magnitudeDescription [
	<magritteDescription>
	^ (MANumberDescription new
		accessor: #magnitude;
		label: 'Magnitude';
		yourself)
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponAttachmentEffect >> stat [
	^ stat
]

{ #category : 'descriptions' }
CIWeaponAttachmentEffect >> statDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: (MAPluggableAccessor
				read: [ :object | object stat ifNotNil: #asString ]
				write: nil);
		label: 'Stat';
		yourself)
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWeaponAttachmentEffect >> unit [
	^ unit
]

{ #category : 'descriptions' }
CIWeaponAttachmentEffect >> unitDescription [
	<magritteDescription>
	^ (MAStringDescription new
		accessor: (MAPluggableAccessor
				read: [ :object | object unit ifNotNil: #asString ]
				write: nil);
		label: 'Unit';
		yourself)
		priority: 20;
		beReadOnly;
		yourself
]
