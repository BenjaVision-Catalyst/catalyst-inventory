"
One of the eight named Catalyst Gear item tiers. Its number denotes order. Catalog definitions and carried items refer directly to the tier object.
"
Class {
	#name : 'CGItemTier',
	#superclass : 'CGLabelledCatalogDefinition',
	#instVars : [
		'number'
	],
	#classVars : [
		'Artisan',
		'Exotic',
		'GearSet',
		'HighEnd',
		'Prototype',
		'Specialized',
		'Standard',
		'Superior'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'tiers' }
CGItemTier class >> all [
	^ self progressionTiers
		, {self gearSet.
				self exotic.
				self prototype.
				self artisan}
]

{ #category : 'tiers' }
CGItemTier class >> artisan [
	^ Artisan ifNil: [ Artisan := self new initializeNumber: 8 label: 'Artisan' ]
]

{ #category : 'tiers' }
CGItemTier class >> exotic [
	^ Exotic ifNil: [ Exotic := self new initializeNumber: 6 label: 'Exotic' ]
]

{ #category : 'tiers' }
CGItemTier class >> gearSet [
	^ GearSet ifNil: [ GearSet := self new initializeNumber: 5 label: 'Gear Set' ]
]

{ #category : 'tiers' }
CGItemTier class >> highEnd [
	^ HighEnd ifNil: [ HighEnd := self new initializeNumber: 4 label: 'High-End' ]
]

{ #category : 'tiers' }
CGItemTier class >> progressionTiers [
	^ {self standard.
		self specialized.
		self superior.
		self highEnd}
]

{ #category : 'tiers' }
CGItemTier class >> prototype [
	^ Prototype
		ifNil: [ Prototype := self new initializeNumber: 7 label: 'Prototype' ]
]

{ #category : 'tiers' }
CGItemTier class >> specialized [
	^ Specialized
		ifNil: [ Specialized := self new initializeNumber: 2 label: 'Specialized' ]
]

{ #category : 'tiers' }
CGItemTier class >> standard [
	^ Standard
		ifNil: [ Standard := self new initializeNumber: 1 label: 'Standard' ]
]

{ #category : 'tiers' }
CGItemTier class >> superior [
	^ Superior
		ifNil: [ Superior := self new initializeNumber: 3 label: 'Superior' ]
]

{ #category : 'initialization' }
CGItemTier >> initializeNumber: aNumber label: aLabel [
	self requireCatalogDraft.
	number := aNumber.
	self label: aLabel.
	^ self
]

{ #category : 'accessing' }
CGItemTier >> number [
	^ number
]

{ #category : 'descriptions' }
CGItemTier >> numberDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #number;
		label: 'Tier number';
		beReadOnly;
		yourself
]
