Class {
	#name : 'CIInventoryMagritte',
	#superclass : 'Object',
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'gt' }
CIInventoryMagritte class >> for: object otherwise: fallback [
	^ Smalltalk
		at: #CFMaViewModel
		ifPresent: [ :renderer | 
			(renderer forObject: object)
				elementBuilderDo: [ (Smalltalk at: #CFMaDetailPresentation) new ];
				yourself ]
		ifAbsent: fallback
]

{ #category : 'descriptions' }
CIInventoryMagritte class >> many: selector label: aLabel class: relatedClass display: display [
	^ MAToManyRelationDescription new
		accessor: selector;
		label: aLabel;
		classes: {relatedClass};
		display: display;
		reference: (self relationReferenceFor: display);
		beOrdered;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIInventoryMagritte class >> one: selector label: aLabel class: relatedClass display: display [
	^ MAToOneRelationDescription new
		accessor: selector;
		label: aLabel;
		classes: {relatedClass};
		display: display;
		reference: (self relationReferenceFor: display);
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIInventoryMagritte class >> parameterDescriptionsFor: parameters [
	^ parameters keys sorted
		collect: [ :key | 
			| value field |
			value := parameters at: key.
			field := value isNumber
					ifTrue: [ MANumberDescription new ]
					ifFalse: [ (#(true false) includes: value)
							ifTrue: [ MABooleanDescription new ]
							ifFalse: [ MAStringDescription new ] ].
			field
				accessor: (MAPluggableAccessor
						read: [ :object | 
							value isSymbol
								ifTrue: [ value asString ]
								ifFalse: [ (value isNumber or: [ value isString or: [ #(true false) includes: value ] ])
										ifTrue: [ value ]
										ifFalse: [ value printString ] ] ]
						write: [ :object :newValue | self error: 'Talent parameters are read only' ]);
				label: key asString;
				beReadOnly;
				yourself ]
]

{ #category : 'descriptions' }
CIInventoryMagritte class >> relationReferenceFor: display [
	^ (MAStringDescription new
		accessor: (MAPluggableAccessor
				read: [ :related | (display value: related) asString ]
				write: [ :related :value | self error: 'Relation captions are read only' ]);
		beReadOnly;
		yourself) asContainer
]
