"
A realized copy that references its authored item definition.
"
Class {
	#name : 'CGItemInstance',
	#superclass : 'CFObject',
	#instVars : [
		'item',
		'majorAttributeRolls',
		'minorAttributeRolls',
		'talents',
		'fittings',
		'fittedTo',
		'itemLevel',
		'tier',
		'normalizedItemLevel',
		'importedWearableProgression',
		'importedBaseArmorMultiplier',
		'importedFalloffType',
		'importedHandlingDefinition',
		'importedWeaponModelAssetPath'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGItemInstance class >> for: anItem [
	^ self
		for: anItem
		using: Random new
		requests: #()
]

{ #category : 'instance creation' }
CGItemInstance class >> for: anItem atLevel: aLevel tier: aTier using: aRandom requests: someRequests [
	| level |
	self validateItemLevel: aLevel.
	(anItem allowsTier: aTier)
		ifFalse: [ self error: 'The item definition does not allow that tier' ].
	level := aTier == CGItemTier exotic ifTrue: [ 100 ] ifFalse: [ aLevel ].
	^ (self new
		initializeFor: anItem
		using: aRandom
		requests: someRequests) initializeItemLevel: level tier: aTier
]

{ #category : 'instance creation' }
CGItemInstance class >> for: anItem atNormalizedLevel: aLevel using: aRandom requests: someRequests [
	| resolved generationLevel instance |
	CGWearableProgression validateLevel: aLevel.
	resolved := anItem tierAtNormalizedLevel: aLevel.
	(resolved notNil and: [ anItem allowsTier: resolved ])
		ifFalse: [ self error: 'The equipment definition does not allow the resolved tier' ].
	(anItem canSatisfyGenerationRequests: someRequests atNormalizedLevel: aLevel)
		ifFalse: [ self error: 'The equipment cannot satisfy the requested rolls at this level' ].
	generationLevel := anItem generationLevelFor: aLevel.
	instance := self new
			initializeFor: anItem
			using: aRandom
			requests: someRequests
			rollLevel: generationLevel.
	^ instance initializeNormalizedItemLevel: generationLevel tier: resolved
]

{ #category : 'instance creation' }
CGItemInstance class >> for: anItem using: aRandom requests: someRequests [
	| fixedLevel |
	fixedLevel := anItem generationLevelFor: nil.
	fixedLevel
		ifNotNil: [ ^ self
				for: anItem
				atNormalizedLevel: fixedLevel
				using: aRandom
				requests: someRequests ].
	^ self new
		initializeFor: anItem
		using: aRandom
		requests: someRequests
]

{ #category : 'validation' }
CGItemInstance class >> validateItemLevel: aLevel [
	(aLevel isInteger and: [ aLevel between: 1 and: 100 ])
		ifFalse: [ self error: 'Item level must be an integer between 1 and 100' ]
]

{ #category : 'migration' }
CGItemInstance >> adoptDamageFalloffFrom: aDefinition [
	((item isKindOf: CGTool)
		and: [ (aDefinition isKindOf: CGTool)
				and: [ item label = aDefinition label
						and: [ self type label = aDefinition type label ] ] ])
		ifFalse: [ self error: 'The migration needs the matching tool definition' ].
	importedFalloffType := aDefinition type.
	^ self
]

{ #category : 'migration' }
CGItemInstance >> adoptWeaponHandlingFrom: aDefinition [
	(item isWeapon
		and: [ aDefinition isWeapon
				and: [ item label = aDefinition label
						and: [ self type label = aDefinition type label ] ] ])
		ifFalse: [ self error: 'The migration needs the matching weapon definition' ].
	importedHandlingDefinition := aDefinition.
	^ self
]

{ #category : 'migration' }
CGItemInstance >> adoptWeaponModelFrom: aDefinition [
	| model |
	(item isWeapon
		and: [ aDefinition isWeapon
				and: [ item label = aDefinition label
						and: [ self type label = aDefinition type label ] ] ])
		ifFalse: [ self error: 'The migration needs the matching weapon definition' ].
	model := aDefinition modelAssetPath.
	model ifNil: [ self error: 'The matching weapon has no model' ].
	importedWeaponModelAssetPath := model.
	^ self
]

{ #category : 'migration' }
CGItemInstance >> adoptWearableArmorProfileFrom: aDefinition [
	self requireMatchingWearableDefinition: aDefinition.
	importedBaseArmorMultiplier := aDefinition baseArmorMultiplier.
	^ self
]

{ #category : 'migration' }
CGItemInstance >> adoptWearableLevel: aLevel usingDefinition: aDefinition [
	| progression realizedTier originalArmor |
	normalizedItemLevel
		ifNotNil: [ self error: 'The realized item level is already set' ].
	self requireMatchingWearableDefinition: aDefinition.
	progression := aDefinition type wearableProgression.
	realizedTier := progression tierFor: aDefinition at: aLevel.
	(aDefinition allowsTier: realizedTier)
		ifFalse: [ self error: 'The item definition does not allow the resolved tier' ].
	originalArmor := self majorAttributeRolls
			detect: [ :roll | progression matchesArmorAttribute: roll value attribute ]
			ifNone: [ nil ].
	importedWearableProgression := originalArmor
			ifNil: [ progression ]
			ifNotNil: [ progression withArmorAttribute: originalArmor value attribute ].
	normalizedItemLevel := aLevel.
	tier := realizedTier.
	self adoptWearableArmorProfileFrom: aDefinition.
	^ self
]

{ #category : 'calculating armor' }
CGItemInstance >> armorAtExpertiseLevel: aGrade [
	| base attribute core bonus |
	base := self baseArmor.
	base ifNil: [ ^ nil ].
	(aGrade isInteger and: [ aGrade between: 0 and: item maximumExpertiseLevel ])
		ifFalse: [ self error: 'The Expertise grade is outside the item definition limits' ].
	attribute := self wearableProgression armorAttribute.
	core := self majorAttributeRolls
			inject: 0
			into: [ :sum :roll | 
				(attribute hasSameStatIdentityAs: roll value attribute)
					ifTrue: [ sum + roll value magnitude ]
					ifFalse: [ sum ] ].
	bonus := (item expertiseArmorBonusAtLevel: aGrade base: base) rounded.
	^ CGWearableArmor
		base: base
		expertise: bonus
		core: core
]

{ #category : 'accessing' }
CGItemInstance >> attributeValues [
	^ self fixedAttributes , (self majorAttributeRolls collect: #value)
		, (self minorAttributeRolls collect: #value)
]

{ #category : 'accessing' }
CGItemInstance >> authoredDamageFalloffForAmmunitionProfile: aProfile [
	(item isKindOf: CGTool) ifFalse: [ ^ nil ].
	item damageFalloffOverride ifNotNil: [ :curve | ^ curve ].
	(item isWeapon and: [ item hasDamageFalloff not ])
		ifTrue: [ ^ CGDamageFalloffCurve fullDamage ].
	^ self falloffType damageFalloffForAmmunitionProfile: aProfile
]

{ #category : 'calculating armor' }
CGItemInstance >> baseArmor [
	| progression level multiplier |
	progression := self wearableProgression.
	level := self normalizedItemLevel.
	(progression isNil or: [ level isNil ]) ifTrue: [ ^ nil ].
	multiplier := importedBaseArmorMultiplier ifNil: [ item baseArmorMultiplier ].
	^ progression baseArmorAt: level multiplier: multiplier
]

{ #category : 'private - fittings' }
CGItemInstance >> factoryFittingAt: aSocket [
	^ CGFittedMod
		host: self
		socket: aSocket
		modification: aSocket fixedMod
]

{ #category : 'private - fittings' }
CGItemInstance >> factoryFittings [
	^ (self sockets select: #isLocked)
		collect: [ :socket | self factoryFittingAt: socket ]
]

{ #category : 'accessing' }
CGItemInstance >> falloffType [
	^ importedFalloffType ifNil: [ self type ]
]

{ #category : 'fittings' }
CGItemInstance >> fit: aModification in: aSocket [
	| current replacement |
	current := self replaceableFittingAt: aSocket.
	(current notNil and: [ current modification == aModification ])
		ifTrue: [ ^ current ].
	replacement := CGFittedMod
			host: self
			socket: aSocket
			modification: aModification.
	self validateReplaceableFitting: replacement.
	current ifNotNil: [ self releaseFitting: current ].
	self installedFittings add: replacement.
	replacement modInstance
		ifNotNil: [ :instance | instance fittedTo: replacement ].
	^ replacement
]

{ #category : 'accessing' }
CGItemInstance >> fittedTo [
	^ fittedTo
]

{ #category : 'private - fittings' }
CGItemInstance >> fittedTo: aFitting [
	fittedTo := aFitting
]

{ #category : 'descriptions' }
CGItemInstance >> fittedToDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #fittedTo;
		label: 'Fitted to';
		classes: {CGFittedMod};
		priority: 80;
		beReadOnly;
		yourself
]

{ #category : 'fittings' }
CGItemInstance >> fittingAt: aSocket [
	self requireSocket: aSocket.
	^ self installedFittings
		detect: [ :each | each socket == aSocket ]
		ifNone: [ nil ]
]

{ #category : 'accessing' }
CGItemInstance >> fittings [
	^ self installedFittings copy
]

{ #category : 'descriptions' }
CGItemInstance >> fittingsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #fittings;
		label: 'Fitted mods';
		classes: {CGFittedMod};
		priority: 70;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> fixedAttributes [
	^ self item attributeLayout fixedValues
]

{ #category : 'descriptions' }
CGItemInstance >> fixedAttributesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #fixedAttributes;
		label: 'Fixed attributes';
		classes: {CGAttributeValue};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'testing' }
CGItemInstance >> hasExoticTier [
	^ self tier
		ifNil: [ false ]
		ifNotNil: [ :realized | realized number = CGItemTier exotic number ]
]

{ #category : 'initialization' }
CGItemInstance >> initializeFor: anItem [
	^ self
		initializeFor: anItem
		using: Random new
		requests: #()
]

{ #category : 'initialization' }
CGItemInstance >> initializeFor: anItem using: aRandom requests: someRequests [
	^ self
		initializeFor: anItem
		using: aRandom
		requests: someRequests
		rollLevel: nil
]

{ #category : 'initialization' }
CGItemInstance >> initializeFor: anItem using: aRandom requests: someRequests rollLevel: aLevel [
	| layout requests attributeRequests talentRequests |
	(anItem isKindOf: CGItem)
		ifFalse: [ self error: 'Expected a Gear item definition' ].
	anItem type
		ifNil: [ self error: 'An item definition needs a type before it can be realized' ].
	layout := anItem attributeLayout.
	requests := anItem partitionGenerationRequests: someRequests.
	attributeRequests := layout indexRequests: requests first.
	talentRequests := anItem indexTalentRequests: requests second.
	majorAttributeRolls := layout majorSlots
			collect: [ :slot |
				slot
					rollFor: (attributeRequests at: slot ifAbsent: [ nil ])
					atNormalizedLevel: aLevel
					using: aRandom ].
	minorAttributeRolls := layout minorSlots
			collect: [ :slot |
				slot
					rollFor: (attributeRequests at: slot ifAbsent: [ nil ])
					atNormalizedLevel: aLevel
					using: aRandom ].
	talents := anItem selectTalentsUsing: aRandom indexedRequests: talentRequests.
	item := anItem.
	^ self
]

{ #category : 'initialization' }
CGItemInstance >> initializeItemLevel: aLevel tier: aTier [
	itemLevel := aLevel.
	tier := aTier.
	^ self
]

{ #category : 'initialization' }
CGItemInstance >> initializeNormalizedItemLevel: aLevel tier: aTier [
	normalizedItemLevel := aLevel.
	tier := aTier.
	^ self
]

{ #category : 'private - fittings' }
CGItemInstance >> installedFittings [
	^ fittings ifNil: [ fittings := self factoryFittings asOrderedCollection ]
]

{ #category : 'private - fittings' }
CGItemInstance >> isFittedAtOrUnder: anItem [
	self == anItem ifTrue: [ ^ true ].
	^ self fittedTo
		ifNil: [ false ]
		ifNotNil: [ :fitting | fitting host isFittedAtOrUnder: anItem ]
]

{ #category : 'accessing' }
CGItemInstance >> item [
	^ item
]

{ #category : 'descriptions' }
CGItemInstance >> itemDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #item;
		label: 'Item definition';
		classes: {CGItem};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> itemLevel [
	(itemLevel notNil and: [ self hasExoticTier ]) ifTrue: [ ^ 100 ].
	^ itemLevel
]

{ #category : 'descriptions' }
CGItemInstance >> itemLevelDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #itemLevel;
		label: 'Item level';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> majorAttributeRolls [
	^ majorAttributeRolls ifNil: [ #() ] ifNotNil: [ majorAttributeRolls copy ]
]

{ #category : 'descriptions' }
CGItemInstance >> majorAttributeRollsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #majorAttributeRolls;
		label: 'Major attributes';
		classes: {CGAttributeRoll};
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> minorAttributeRolls [
	^ minorAttributeRolls ifNil: [ #() ] ifNotNil: [ minorAttributeRolls copy ]
]

{ #category : 'descriptions' }
CGItemInstance >> minorAttributeRollsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #minorAttributeRolls;
		label: 'Minor attributes';
		classes: {CGAttributeRoll};
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> normalizedItemLevel [
	self hasExoticTier ifTrue: [ ^ 1.0 ].
	normalizedItemLevel ifNotNil: [ ^ normalizedItemLevel ].
	^ itemLevel ifNotNil: [ (itemLevel - 1) / 99 ]
]

{ #category : 'accessing' }
CGItemInstance >> normalizedItemLevelDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #normalizedItemLevel;
		label: 'Normalized item level';
		beReadOnly;
		yourself
]

{ #category : 'private - fittings' }
CGItemInstance >> releaseFitting: aFitting [
	self installedFittings remove: aFitting.
	aFitting modInstance ifNotNil: [ :instance | instance fittedTo: nil ]
]

{ #category : 'fittings' }
CGItemInstance >> removeFittingAt: aSocket [
	| current |
	current := self replaceableFittingAt: aSocket.
	current ifNil: [ ^ nil ].
	self releaseFitting: current.
	^ current modification
]

{ #category : 'private - fittings' }
CGItemInstance >> replaceableFittingAt: aSocket [
	| current |
	current := self fittingAt: aSocket.
	aSocket isLocked ifTrue: [ self error: 'A factory fitting is locked' ].
	^ current
]

{ #category : 'migration' }
CGItemInstance >> requireMatchingWearableDefinition: aDefinition [
	(item isGear
		and: [ aDefinition isGear
				and: [ item label = aDefinition label
						and: [ self type label = aDefinition type label ] ] ])
		ifFalse: [ self error: 'The migration needs the matching wearable definition' ]
]

{ #category : 'fittings' }
CGItemInstance >> requireSocket: aSocket [
	(self sockets anySatisfy: [ :each | each == aSocket ])
		ifFalse: [ self error: 'The socket does not belong to this item' ]
]

{ #category : 'accessing' }
CGItemInstance >> setMembership [
	^ self item setMembership
]

{ #category : 'descriptions' }
CGItemInstance >> setMembershipDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #setMembership;
		label: 'Set membership';
		classes: {CGBrandSet.
				CGClassifiedSet};
		priority: 90;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> sockets [
	^ self item sockets
]

{ #category : 'descriptions' }
CGItemInstance >> socketsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #sockets;
		label: 'Sockets';
		classes: {CGItemSocket};
		priority: 60;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> talents [
	^ talents ifNil: [ #() ] ifNotNil: [ talents copy ]
]

{ #category : 'descriptions' }
CGItemInstance >> talentsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #talents;
		label: 'Talents';
		classes: {CGTalent};
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> tier [
	tier ifNotNil: [ ^ tier ].
	^ (item notNil
		and: [ item allowedTiers
				anySatisfy: [ :allowed | allowed number = CGItemTier exotic number ] ])
		ifTrue: [ CGItemTier exotic ]
]

{ #category : 'descriptions' }
CGItemInstance >> tierDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #tier;
		label: 'Item tier';
		classes: {CGItemTier};
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGItemInstance >> type [
	^ self item type
]

{ #category : 'private - fittings' }
CGItemInstance >> validateReplaceableFitting: aFitting [
	| modInstance |
	modInstance := aFitting modInstance.
	aFitting modDefinition reusable
		ifTrue: [ modInstance
				ifNotNil: [ self error: 'Fit a reusable modification by its definition' ].
			^ self ].
	modInstance
		ifNil: [ self error: 'Fit the actual carried modification instance' ].
	modInstance fittedTo
		ifNotNil: [ self error: 'This modification instance is already fitted' ].
	(self isFittedAtOrUnder: modInstance)
		ifTrue: [ self error: 'A modification cannot contain itself' ]
]

{ #category : 'accessing' }
CGItemInstance >> weaponHandlingDefinition [
	item isWeapon ifFalse: [ ^ nil ].
	^ importedHandlingDefinition ifNil: [ item ]
]

{ #category : 'accessing' }
CGItemInstance >> weaponModelAssetPath [
	^ importedWeaponModelAssetPath
		ifNil: [ item isWeapon ifTrue: [ item modelAssetPath ] ]
]

{ #category : 'accessing' }
CGItemInstance >> wearableProgression [
	importedWearableProgression ifNotNil: [ ^ importedWearableProgression ].
	self item isGear ifFalse: [ ^ nil ].
	^ self type wearableProgression
]
