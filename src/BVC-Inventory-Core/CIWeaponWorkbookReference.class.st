Class {
	#name : 'CIWeaponWorkbookReference',
	#superclass : 'Object',
	#instVars : [
		'id',
		'name',
		'weaponClass',
		'kind',
		'fields',
		'fieldReferences',
		'itemDefinitionIdentifier',
		'fixedMounts'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIWeaponWorkbookReference class >> fromWorkbookRow: row sheet: title [
	^ self new initializeWorkbookRow: row sheet: title
]

{ #category : 'initialization' }
CIWeaponWorkbookReference >> addFixedMount: mount [
	fixedMounts := (fixedMounts ifNil: [ #() ]) copyWith: mount
]

{ #category : 'accessing' }
CIWeaponWorkbookReference >> documentedNumberFor: field [
	| value |
	value := self fieldAt: field.
	value ifNil: [ ^ nil ].
	value := value trimBoth.
	(field = #baseMagazine and: [ self id = 'Weapons!C97' and: [ value = '100*' ] ])
		ifTrue: [ ^ 100 ].
	(value matchesRegex: '[0-9]+(\.[0-9]+)?') ifFalse: [ ^ nil ].
	^ value asNumber
]

{ #category : 'accessing' }
CIWeaponWorkbookReference >> evidenceForField: key [
	^ (fieldReferences at: key ifAbsent: [ nil ]) ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponWorkbookReference >> fieldAt: key [
	^ (fields at: key ifAbsent: [ nil ]) ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponWorkbookReference >> id [
	^ id copy
]

{ #category : 'initialization' }
CIWeaponWorkbookReference >> initializeWorkbookRow: row sheet: title [
	id := title , '!' , row first.
	name := row second copy.
	weaponClass := row third.
	kind := row fourth.
	itemDefinitionIdentifier := row fifth ifNotNil: #copy.
	fields := Dictionary new.
	fieldReferences := Dictionary new.
	row last
		do: [ :entry | 
			fields at: entry first put: entry second copy.
			fieldReferences at: entry first put: title , '!' , entry third ].
	^ self
]

{ #category : 'accessing' }
CIWeaponWorkbookReference >> itemDefinitionIdentifier [
	^ itemDefinitionIdentifier ifNotNil: #copy
]

{ #category : 'accessing' }
CIWeaponWorkbookReference >> kind [
	^ kind
]

{ #category : 'initialization' }
CIWeaponWorkbookReference >> linkItemDefinition: typeIdentifier [
	(itemDefinitionIdentifier notNil
		and: [ itemDefinitionIdentifier ~= typeIdentifier ])
		ifTrue: [ self error: 'Weapon reference already links to a different item definition' ].
	itemDefinitionIdentifier := typeIdentifier copy
]

{ #category : 'accessing' }
CIWeaponWorkbookReference >> mountLayout [
	^ CIWeaponMountLayout
		fromNotation: (self fieldAt: #socketNotation)
		evidence: (self evidenceForField: #socketNotation)
		fixedMounts: (fixedMounts ifNil: [ #() ])
]

{ #category : 'accessing' }
CIWeaponWorkbookReference >> name [
	^ name copy
]

{ #category : 'accessing' }
CIWeaponWorkbookReference >> weaponClass [
	^ weaponClass
]

{ #category : 'descriptions' }
CIWeaponWorkbookReference >> workbookAcquisitionDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: (MAPluggableAccessor
				read: [ :reference | reference fieldAt: #acquisition ]
				write: nil);
		label: 'Acquisition';
		priority: 70;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponWorkbookReference >> workbookDamageDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: (MAPluggableAccessor
				read: [ :reference | reference documentedNumberFor: #level40Damage ]
				write: nil);
		label: 'Level 40 damage';
		priority: 110;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponWorkbookReference >> workbookExoticModsDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: (MAPluggableAccessor
				read: [ :reference | reference fieldAt: #exoticMods ]
				write: nil);
		label: 'Exotic mods';
		priority: 80;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponWorkbookReference >> workbookKindDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: (MAPluggableAccessor read: [ :reference | reference kind asString ] write: nil);
		label: 'Source row kind';
		priority: 25;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponWorkbookReference >> workbookMagazineDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: (MAPluggableAccessor
				read: [ :reference | reference documentedNumberFor: #baseMagazine ]
				write: nil);
		label: 'Base magazine size';
		priority: 130;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponWorkbookReference >> workbookMinorDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: (MAPluggableAccessor read: [ :reference | reference fieldAt: #minor ] write: nil);
		label: 'Minor attribute';
		priority: 90;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponWorkbookReference >> workbookNameDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #name;
		label: 'Name';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponWorkbookReference >> workbookRangeDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: (MAPluggableAccessor
				read: [ :reference | reference documentedNumberFor: #optimalRangeMetres ]
				write: nil);
		label: 'Optimal range (m)';
		priority: 140;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponWorkbookReference >> workbookReloadDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: (MAPluggableAccessor
				read: [ :reference | reference documentedNumberFor: #emptyReloadSeconds ]
				write: nil);
		label: 'Empty reload (s)';
		priority: 150;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponWorkbookReference >> workbookRowDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #id;
		label: 'Workbook row';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponWorkbookReference >> workbookRpmDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: (MAPluggableAccessor
				read: [ :reference | reference documentedNumberFor: #rpm ]
				write: nil);
		label: 'Rounds per minute';
		priority: 120;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponWorkbookReference >> workbookSocketNotationDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: (MAPluggableAccessor
				read: [ :reference | reference fieldAt: #socketNotation ]
				write: nil);
		label: 'Socket notation';
		priority: 100;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponWorkbookReference >> workbookTalentDescription [
	<magritteDescription>
	^ MAMemoDescription new
		accessor: (MAPluggableAccessor
				read: [ :reference | reference fieldAt: #talentOrAttribute ]
				write: nil);
		label: 'Talent or unique attribute';
		priority: 60;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponWorkbookReference >> workbookVariantDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: (MAPluggableAccessor
				read: [ :reference | reference fieldAt: #variant ]
				write: nil);
		label: 'Variant';
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIWeaponWorkbookReference >> workbookWeaponClassDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: (MAPluggableAccessor
				read: [ :reference | reference weaponClass asString ]
				write: nil);
		label: 'Weapon class';
		priority: 30;
		beReadOnly;
		yourself
]
