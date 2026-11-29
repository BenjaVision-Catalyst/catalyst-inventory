Class {
	#name : 'CIWorkbookNamedWeaponType',
	#superclass : 'CIWeaponType',
	#instVars : [
		'statisticsReference',
		'namedReference'
	],
	#category : 'BVC-Inventory-TypeCatalog',
	#package : 'BVC-Inventory-TypeCatalog'
}

{ #category : 'instance creation' }
CIWorkbookNamedWeaponType class >> statistics: stats named: named [
	| slot |
	slot := stats weaponClass = #pistol
			ifTrue: [ 'LeftHandWeapon' ]
			ifFalse: [ 'RangedWeapon' ].
	^ self
		statistics: stats
		named: named
		slot: slot
]

{ #category : 'instance creation' }
CIWorkbookNamedWeaponType class >> statistics: stats named: named slot: slot [
	| weapon |
	weapon := self
			id: named itemDefinitionIdentifier
			name: named name
			slot: slot
			core: {{'Damage per hit'.
						(stats fieldAt: #level40Damage) asNumber}.
					{'Fire rate'.
						(stats fieldAt: #rpm) asNumber asInteger asString , ' RPM'}.
					{'Magazine'.
						(stats fieldAt: #baseMagazine) asNumber asInteger asString , ' rounds'}.
					{'Optimal range'.
						(stats fieldAt: #optimalRangeMetres) asNumber}.
					{'Reload time'.
						(stats fieldAt: #emptyReloadSeconds) , ' s'}}
			handling: #()
			sockets: #().
	^ weapon initializeStatistics: stats named: named
]

{ #category : 'instance creation' }
CIWorkbookNamedWeaponType class >> workbookStatistics: stats detail: detail identifier: identifier [
	| source rows weapon |
	source := detail ifNil: [ stats ].
	rows := OrderedCollection new.
	stats
		ifNotNil: [ #(#(level40Damage 'Damage per hit') #(rpm 'Fire rate' ' RPM') #(baseMagazine 'Magazine' ' rounds') #(optimalRangeMetres 'Optimal range') #(emptyReloadSeconds 'Reload time' ' s'))
				do: [ :spec | 
					(stats documentedNumberFor: spec first)
						ifNotNil: [ :value | 
							rows
								add: {spec second.
										spec size = 2
											ifTrue: [ value ]
											ifFalse: [ (value = value asInteger ifTrue: [ value asInteger ] ifFalse: [ value ])
													asString , spec third ]} ] ] ].
	weapon := self
			id: identifier
			name: source name
			slot: (source weaponClass = #pistol
					ifTrue: [ 'LeftHandWeapon' ]
					ifFalse: [ 'RangedWeapon' ])
			core: rows
			handling: #()
			sockets: #().
	^ weapon initializeStatistics: stats named: detail
]

{ #category : 'initialization' }
CIWorkbookNamedWeaponType >> initializeStatistics: stats named: named [
	| source |
	statisticsReference := stats.
	namedReference := named.
	source := stats ifNil: [ named ].
	self
		inspectorIdentity: {'inspectorCategory' -> source weaponClass asString} asDictionary.
	^ self
]

{ #category : 'descriptions' }
CIWorkbookNamedWeaponType >> inspectorSectionsAtUtilityTier: tier item: item [
	(statisticsReference isNil
		or: [ (statisticsReference documentedNumberFor: #level40Damage) isNil ])
		ifTrue: [ ^ #() ].
	^ super inspectorSectionsAtUtilityTier: tier item: item
]

{ #category : 'accessing' }
CIWorkbookNamedWeaponType >> namedReference [
	^ namedReference
]

{ #category : 'descriptions' }
CIWorkbookNamedWeaponType >> namedReferenceDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #namedReference;
		label: 'Workbook named or exotic details';
		classes: {CIWeaponWorkbookReference};
		reference: (MAStringDescription new
				accessor: #name;
				yourself) asContainer;
		priority: 220;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWorkbookNamedWeaponType >> statisticsReference [
	^ statisticsReference
]

{ #category : 'descriptions' }
CIWorkbookNamedWeaponType >> statisticsReferenceDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #statisticsReference;
		label: 'Workbook statistics';
		classes: {CIWeaponWorkbookReference};
		reference: (MAStringDescription new
				accessor: #name;
				yourself) asContainer;
		priority: 210;
		beReadOnly;
		yourself
]
