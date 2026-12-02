"
An equipped build that tracks active roles and set bonuses, evaluates confirmed gameplay events and records the resulting effects.
"
Class {
	#name : 'CGGearSet',
	#superclass : 'CFObject',
	#instVars : [
		'equippedItems',
		'equipmentSlots',
		'equipmentBySlot',
		'activeHandheldSlots',
		'gameplayOutcomes'
	],
	#category : 'BVC-Gear-Runtime',
	#package : 'BVC-Gear-Runtime'
}

{ #category : 'instance creation' }
CGGearSet class >> equipmentSlots: someSlots [
	^ self new initializeEquipmentSlots: someSlots
]

{ #category : 'instance creation' }
CGGearSet class >> equippedItems: someItems [
	^ self new
		equippedItems: someItems;
		yourself
]

{ #category : 'sets' }
CGGearSet >> activationFor: anItemSet [
	| pieces |
	(CGItemSet isMembership: anItemSet)
		ifFalse: [ self error: 'Expected a brand set or a classified set' ].
	pieces := self equippedItems
			select: [ :each | each setMembership == anItemSet ].
	^ CGSetActivation itemSet: anItemSet equippedPieces: pieces
]

{ #category : 'activation' }
CGGearSet >> activeHandheldItems [
	^ self activeHandheldSlots collect: [ :slot | self equippedItemAt: slot ]
]

{ #category : 'descriptions' }
CGGearSet >> activeHandheldItemsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #activeHandheldItems;
		label: 'Active handheld items';
		classes: {CGItemInstance};
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'activation' }
CGGearSet >> activeHandheldSlots [
	^ activeHandheldSlots ifNil: [ #() ] ifNotNil: [ activeHandheldSlots copy ]
]

{ #category : 'activation' }
CGGearSet >> activeHandheldSlots: someSlots [
	| slots |
	slots := someSlots asArray copy.
	slots size > 2
		ifTrue: [ self error: 'At most two handheld slots can be active' ].
	(IdentitySet withAll: slots) size = slots size
		ifFalse: [ self error: 'An active slot may appear only once' ].
	slots do: [ :slot | self validateActiveSlot: slot ].
	slots size = 2 ifTrue: [ self validateActivePair: slots ].
	activeHandheldSlots := slots
]

{ #category : 'descriptions' }
CGGearSet >> activeHandheldSlotsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #activeHandheldSlots;
		label: 'Active handheld slots';
		classes: {CGEquipmentSlot};
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'sets' }
CGGearSet >> activeSetBonuses [
	^ self setActivations flatCollect: #activeBonuses
]

{ #category : 'private - gameplay' }
CGGearSet >> collectEffectsFor: anEvent activation: anActivation into: effects [
	| talents |
	talents := anActivation activeBonuses flatCollect: #talents.
	talents
		do: [ :talent | 
			self
				collectEffectsFor: anEvent
				definition: talent
				origin: anActivation
				into: effects ]
]

{ #category : 'private - gameplay' }
CGGearSet >> collectEffectsFor: anEvent definition: aDefinition origin: anOrigin into: effects [
	aDefinition gameplayRules
		do: [ :rule | 
			effects
				addAll: (rule
						issuedEffectsFor: anEvent
						in: self
						origin: anOrigin) ]
]

{ #category : 'private - gameplay' }
CGGearSet >> collectEffectsFor: anEvent equipped: anInstance into: effects [
	self
		collectEffectsFor: anEvent
		definition: anInstance item
		origin: anInstance
		into: effects.
	anInstance talents
		do: [ :talent | 
			self
				collectEffectsFor: anEvent
				definition: talent
				origin: anInstance
				into: effects ].
	anInstance fittings
		do: [ :fitting | 
			self
				collectEffectsFor: anEvent
				fitting: fitting
				into: effects ]
]

{ #category : 'private - gameplay' }
CGGearSet >> collectEffectsFor: anEvent fitting: aFitting into: effects [
	self
		collectEffectsFor: anEvent
		definition: aFitting modDefinition
		origin: aFitting
		into: effects
]

{ #category : 'activation' }
CGGearSet >> deactivateHandheldAt: aSlot [
	activeHandheldSlots := self activeHandheldSlots
			reject: [ :each | each == aSlot ]
]

{ #category : 'private - gameplay' }
CGGearSet >> effectsForConfirmedEvent: anEvent [
	| effects |
	effects := OrderedCollection new.
	self equippedItems
		do: [ :instance | 
			self
				collectEffectsFor: anEvent
				equipped: instance
				into: effects ].
	self setActivations
		do: [ :activation | 
			self
				collectEffectsFor: anEvent
				activation: activation
				into: effects ].
	^ effects
]

{ #category : 'equipment' }
CGGearSet >> equip: anItem in: aSlot [
	| current |
	current := self equippedItemAt: aSlot.
	(aSlot acceptsItem: anItem)
		ifFalse: [ self error: 'The item is ineligible for this equipment slot' ].
	current == anItem ifTrue: [ ^ anItem ].
	(equipmentBySlot values anySatisfy: [ :each | each == anItem ])
		ifTrue: [ self error: 'This item instance is already equipped' ].
	equipmentBySlot at: aSlot put: anItem.
	self deactivateHandheldAt: aSlot.
	^ anItem
]

{ #category : 'accessing' }
CGGearSet >> equipmentSlots [
	^ equipmentSlots ifNil: [ #() ] ifNotNil: [ equipmentSlots copy ]
]

{ #category : 'descriptions' }
CGGearSet >> equipmentSlotsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #equipmentSlots;
		label: 'Equipment slots';
		classes: {CGEquipmentSlot};
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'equipment' }
CGGearSet >> equippedItemAt: aSlot [
	self requireEquipmentSlot: aSlot.
	^ equipmentBySlot at: aSlot ifAbsent: [ nil ]
]

{ #category : 'accessing' }
CGGearSet >> equippedItems [
	equipmentSlots
		ifNil: [ ^ equippedItems ifNil: [ #() ] ifNotNil: [ equippedItems copy ] ].
	^ (equipmentSlots
		collect: [ :slot | equipmentBySlot at: slot ifAbsent: [ nil ] ])
		reject: #isNil
]

{ #category : 'accessing' }
CGGearSet >> equippedItems: someItems [
	equipmentSlots
		ifNotNil: [ self error: 'Use this build''s equipment slots to change its equipped items' ].
	(someItems
		allSatisfy: [ :each | (each isKindOf: CGItemInstance) and: [ each item notNil ] ])
		ifFalse: [ self error: 'Expected equipped item instances' ].
	(IdentitySet withAll: someItems) size = someItems size
		ifFalse: [ self error: 'An item instance can be equipped only once' ].
	equippedItems := someItems asArray copy
]

{ #category : 'descriptions' }
CGGearSet >> equippedItemsDescription [
	<magritteDescription>
	| description |
	description := MAToManyRelationDescription new
			accessor: #equippedItems;
			label: 'Equipped items';
			classes: {CGItemInstance};
			priority: 10;
			yourself.
	equipmentSlots ifNotNil: [ description beReadOnly ].
	^ description
]

{ #category : 'gameplay' }
CGGearSet >> gameplayOutcomes [
	^ self recordedGameplayOutcomes copy
]

{ #category : 'descriptions' }
CGGearSet >> gameplayOutcomesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #gameplayOutcomes;
		label: 'Gameplay outcomes';
		classes: {CGGameplayOutcome};
		priority: 60;
		beReadOnly;
		yourself
]

{ #category : 'sets' }
CGGearSet >> includeMembershipOf: anItem in: sets [
	| membership |
	membership := anItem setMembership.
	membership ifNil: [ ^ self ].
	(sets anySatisfy: [ :each | each == membership ])
		ifFalse: [ sets add: membership ]
]

{ #category : 'initialization' }
CGGearSet >> initializeEquipmentSlots: someSlots [
	| roles |
	(someSlots
		allSatisfy: [ :slot | (slot isKindOf: CGEquipmentSlot) and: [ slot itemTypeClass notNil ] ])
		ifFalse: [ self error: 'Expected configured equipment slots' ].
	(IdentitySet withAll: someSlots) size = someSlots size
		ifFalse: [ self error: 'An equipment slot may appear only once in a layout' ].
	roles := (someSlots select: #isHandheld) collect: #role.
	roles asSet size = roles size
		ifFalse: [ self error: 'Each handheld role can have only one equipment slot' ].
	equipmentSlots := someSlots asArray copy.
	equipmentBySlot := IdentityDictionary new.
	activeHandheldSlots := #().
	^ self
]

{ #category : 'gameplay' }
CGGearSet >> receiveConfirmedEvent: anEvent [
	| outcome |
	((anEvent isKindOf: CGGameplayEvent) and: [ anEvent kind isSymbol ])
		ifFalse: [ self error: 'Expected a confirmed gameplay event' ].
	(self recordedGameplayOutcomes anySatisfy: [ :entry | entry event == anEvent ])
		ifTrue: [ ^ #() ].
	self validateOrderOf: anEvent.
	self validateCauseOf: anEvent.
	outcome := CGGameplayOutcome
			event: anEvent
			effects: (self effectsForConfirmedEvent: anEvent).
	self recordedGameplayOutcomes add: outcome.
	^ outcome effects
]

{ #category : 'private - gameplay' }
CGGearSet >> recordedGameplayOutcomes [
	^ gameplayOutcomes ifNil: [ gameplayOutcomes := OrderedCollection new ]
]

{ #category : 'equipment' }
CGGearSet >> requireEquipmentSlot: aSlot [
	(equipmentSlots notNil
		and: [ equipmentSlots anySatisfy: [ :each | each == aSlot ] ])
		ifFalse: [ self error: 'The slot does not belong to this equipped build' ]
]

{ #category : 'sets' }
CGGearSet >> setActivations [
	| sets |
	sets := OrderedCollection new.
	self equippedItems do: [ :each | self includeMembershipOf: each in: sets ].
	^ sets collect: [ :each | self activationFor: each ]
]

{ #category : 'descriptions' }
CGGearSet >> setActivationsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #setActivations;
		label: 'Set activations';
		classes: {CGSetActivation};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'equipment' }
CGGearSet >> unequipAt: aSlot [
	| previous |
	self requireEquipmentSlot: aSlot.
	previous := equipmentBySlot removeKey: aSlot ifAbsent: [ nil ].
	self deactivateHandheldAt: aSlot.
	^ previous
]

{ #category : 'activation' }
CGGearSet >> validateActivePair: slots [
	| firstType secondType |
	(slots collect: #role) asSet = #(primary secondary) asSet
		ifFalse: [ self error: 'Only Primary and Secondary can be active together' ].
	firstType := (self equippedItemAt: slots first) type.
	secondType := (self equippedItemAt: slots second) type.
	((firstType canPairWith: secondType) and: [ secondType canPairWith: firstType ])
		ifFalse: [ self error: 'These handheld items cannot be used as a pair' ]
]

{ #category : 'activation' }
CGGearSet >> validateActiveSlot: aSlot [
	| item |
	item := self equippedItemAt: aSlot.
	(aSlot isHandheld and: [ aSlot acceptsItem: item ])
		ifFalse: [ self error: 'An active slot needs an eligible equipped handheld item' ]
]

{ #category : 'private - gameplay' }
CGGearSet >> validateCauseOf: anEvent [
	| cause history |
	cause := anEvent cause.
	cause ifNil: [ ^ self ].
	history := self recordedGameplayOutcomes.
	(history anySatisfy: [ :entry | entry issuedEffect: cause ])
		ifFalse: [ self error: 'The follow-on cause was not issued by this equipped build' ].
	anEvent kind == cause confirmationKind
		ifFalse: [ self error: 'The confirmed action does not match its cause' ].
	(cause target notNil and: [ anEvent source ~~ cause target ])
		ifTrue: [ self error: 'The confirmed action identifies the wrong effect target' ].
	(history anySatisfy: [ :entry | entry event cause == cause ])
		ifTrue: [ self error: 'The follow-on effect has already been confirmed' ]
]

{ #category : 'private - gameplay' }
CGGearSet >> validateOrderOf: anEvent [
	| history |
	history := self recordedGameplayOutcomes.
	(history notEmpty and: [ anEvent time < history last event time ])
		ifTrue: [ self error: 'Confirmed gameplay events must arrive in server time order' ]
]
