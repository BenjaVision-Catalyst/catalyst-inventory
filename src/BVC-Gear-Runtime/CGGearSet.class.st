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
		'gameplayOutcomes',
		'confirmedServerTime',
		'gadgetCooldowns',
		'activeSpecialization',
		'playerProgression',
		'catalogRelease',
		'ruleStates',
		'deployedGadgets',
		'retainedRuleOrigins',
		'gadgetDeploymentTimes',
		'equipmentPeriods',
		'coverObservation',
		'proximityObservation',
		'confirmedCombatMode',
		'activeSpecializationSelection',
		'signatureAmmoPoints'
	],
	#category : 'BVC-Gear-Runtime',
	#package : 'BVC-Gear-Runtime'
}

{ #category : 'instance creation' }
CGGearSet class >> equipmentSlots: someSlots [
	^ self new initializeEquipmentSlots: someSlots
]

{ #category : 'instance creation' }
CGGearSet class >> equipmentSlots: someSlots catalogRelease: aRelease [
	^ (self equipmentSlots: someSlots) initializeCatalogRelease: aRelease
]

{ #category : 'instance creation' }
CGGearSet class >> equippedItems: someItems [
	^ self new
		equippedItems: someItems;
		yourself
]

{ #category : 'instance creation' }
CGGearSet class >> equippedItems: someItems catalogRelease: aRelease [
	^ (self equippedItems: someItems) initializeCatalogRelease: aRelease
]

{ #category : 'instance creation' }
CGGearSet class >> equippedItems: someItems confirmedAt: aTime [
	^ self new
		equippedItems: someItems confirmedAt: aTime;
		yourself
]

{ #category : 'gameplay' }
CGGearSet class >> signatureAmmoPointsPerGrant [
	^ 12
]

{ #category : 'sets' }
CGGearSet >> activationFor: anItemSet [
	^ self activationFor: anItemSet among: self equippedItems
]

{ #category : 'equipment' }
CGGearSet >> activationFor: anItemSet among: equipment [
	| pieces substitutes |
	(CGItemSet isMembership: anItemSet)
		ifFalse: [ self error: 'Expected a brand set or a classified set' ].
	pieces := equipment select: [ :item | item setMembership == anItemSet ].
	substitutes := pieces isEmpty
			ifTrue: [ #() ]
			ifFalse: [ equipment
					select: [ :item | 
						item setMembership ~~ anItemSet
							and: [ self substitutesPiece: item for: anItemSet ] ] ].
	^ CGSetActivation
		itemSet: anItemSet
		equippedPieces: pieces
		substitutingPieces: substitutes
]

{ #category : 'accessing' }
CGGearSet >> activeArmorKitPerk [
	^ self activeSpecializationPerks
		detect: [ :perk | perk category == #armorKit ]
		ifNone: [ nil ]
]

{ #category : 'equipment' }
CGGearSet >> activeFittingAt: aSocket in: anItem [
	(self equippedItems anySatisfy: [ :item | item == anItem ]) ifFalse: [ ^ nil ].
	^ (anItem fittingAt: aSocket)
		ifNotNil: [ :fitting | 
			(fitting isAvailableWithSpecialization: self activeSpecialization)
				ifTrue: [ fitting ] ]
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

{ #category : 'gameplay' }
CGGearSet >> activeRuleGrants [
	^ self activeRuleGrantsInCombatMode: self confirmedCombatMode
]

{ #category : 'gameplay' }
CGGearSet >> activeRuleGrantsInCombatMode: aMode [
	| grants collectGrant |
	grants := OrderedCollection new.
	collectGrant := [ :rule :origin | 
		(rule grantIn: self origin: origin)
			ifNotNil: [ :grant | (grant permitsCombatMode: aMode) ifTrue: [ grants add: grant ] ] ].
	self equippedItems do: [ :item | self gameplayRulesOf: item do: collectGrant ].
	self activeSpecializationPerks
		do: [ :perk | 
			self
				gameplayRulesOf: perk
				origin: perk
				do: collectGrant ].
	^ grants
]

{ #category : 'sets' }
CGGearSet >> activeSetBonuses [
	^ self setActivations flatCollect: #activeBonuses
]

{ #category : 'specialization' }
CGGearSet >> activeSpecialization [
	^ activeSpecialization
]

{ #category : 'descriptions' }
CGGearSet >> activeSpecializationDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #activeSpecialization;
		label: 'Active specialization';
		classes: {CGSpecialization};
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGGearSet >> activeSpecializationPerks [
	^ activeSpecializationSelection
		ifNil: [ #() ]
		ifNotNil: [ :presentValue | presentValue perks ]
]

{ #category : 'gameplay' }
CGGearSet >> activeSpecializationRulesDo: aBlock [
	self activeSpecializationPerks
		do: [ :perk | 
			self
				gameplayRulesOf: perk
				origin: perk
				do: aBlock ]
]

{ #category : 'accessing' }
CGGearSet >> activeSpecializationSelection [
	^ activeSpecializationSelection
]

{ #category : 'private - stats' }
CGGearSet >> activeTimedStatEffects: someEffects for: aRecipient at: time [
	^ self
		activeTimedStatEffects: someEffects
		forContext: (CGStatContext sourceItem: nil recipient: aRecipient)
		at: time
]

{ #category : 'calculating' }
CGGearSet >> activeTimedStatEffects: someEffects forContext: aContext at: time [
	| unique latest seen appliedGroups |
	(someEffects isEmpty or: [ time isNil ]) ifTrue: [ ^ #() ].
	seen := IdentitySet new.
	unique := someEffects
			reject: [ :effect | 
				(seen includes: effect)
					ifTrue: [ true ]
					ifFalse: [ seen add: effect.
						false ] ].
	latest := IdentityDictionary new.
	unique
		do: [ :effect | 
			effect timedStatReplacementKey
				ifNotNil: [ :key | 
					(effect event notNil
						and: [ (effect timedStatReplacementAppliesTo: aContext)
								and: [ effect event time <= time ] ])
						ifTrue: [ | previous |
							previous := latest at: key ifAbsent: [ nil ].
							(previous isNil or: [ effect event time >= previous event time ])
								ifTrue: [ latest at: key put: effect ] ] ] ].
	appliedGroups := IdentitySet new.
	^ unique
		flatCollect: [ :effect | 
			| key bonuses stackingKey |
			key := effect timedStatReplacementKey.
			(key isNil or: [ (latest at: key ifAbsent: [ nil ]) == effect ])
				ifTrue: [ bonuses := effect timedStatContributionsForContext: aContext at: time.
					stackingKey := effect timedStatStackingKey.
					(bonuses isEmpty or: [ appliedGroups includes: stackingKey ])
						ifTrue: [ #() ]
						ifFalse: [ stackingKey ifNotNil: [ appliedGroups add: stackingKey ].
							{effect -> bonuses} ] ]
				ifFalse: [ #() ] ]
]

{ #category : 'private - stats' }
CGGearSet >> addShotStatEffects: someEffects for: anAttribute context: aContext to: contributions [
	| candidates headhunter |
	candidates := someEffects
			select: [ :effect | 
				(#(modifyShotDamage replaceShotStat) includes: effect kind)
					and: [ effect target == aContext sourceItem
							and: [ effect value attribute == anAttribute
									and: [ effect permitsCombatMode: aContext effectiveCombatMode ] ] ] ].
	headhunter := (candidates select: #isHeadhunterDamage)
			ifNotEmpty: [ :bonuses | bonuses detectMax: [ :effect | effect value magnitude ] ].
	candidates
		do: [ :effect | 
			(effect isHeadhunterDamage not or: [ effect == headhunter ])
				ifTrue: [ effect kind == #replaceShotStat
						ifTrue: [ contributions
								removeAll: (contributions
										select: [ :current | current origin == effect origin and: [ current source == effect rule ] ]) ].
					self
						addStatContributions: {effect value}
						for: anAttribute
						context: aContext
						origin: effect origin
						source: effect rule
						to: contributions ] ]
]

{ #category : 'private - stats' }
CGGearSet >> addStatContributions: someContributions for: anAttribute context: aContext origin: anOrigin source: aSource to: applied [
	self
		addStatContributions: someContributions
		for: anAttribute
		context: aContext
		origin: anOrigin
		source: aSource
		to: applied
		matching: [ :attribute | attribute == anAttribute ]
]

{ #category : 'private - stats' }
CGGearSet >> addStatContributions: someContributions for: anAttribute context: aContext origin: anOrigin source: aSource to: applied matching: aBlock [
	| sourceItem |
	sourceItem := self statSourceItemOf: anOrigin.
	someContributions
		do: [ :contribution |
			((aBlock value: contribution attribute)
				and: [ contribution scope includes: aContext sourceItem: sourceItem ])
				ifTrue: [ | matched |
					matched := contribution attribute == anAttribute
							ifTrue: [ contribution ]
							ifFalse: [ CGStatContribution
									attribute: anAttribute
									operation: contribution operation
									group: contribution group
									magnitude: contribution magnitude
									scope: contribution scope ].
					applied add: (matched issuedFrom: anOrigin by: aSource) ] ]
]

{ #category : 'private - stats' }
CGGearSet >> addTimedStatEffects: someEffects for: anAttribute context: aContext to: contributions at: aTime [
	(self
		activeTimedStatEffects: (someEffects
				select: [ :effect | effect permitsCombatMode: aContext effectiveCombatMode ])
		forContext: aContext
		at: aTime)
		do: [ :entry | 
			| effect |
			effect := entry key.
			self
				addStatContributions: entry value
				for: anAttribute
				context: aContext
				origin: effect origin
				source: effect rule
				to: contributions ]
]

{ #category : 'calculating stats' }
CGGearSet >> addWearableArmorFor: anAttribute to: contributions [
	self equippedItems
		do: [ :instance |
			| progression armor amount |
			progression := instance wearableProgression.
			(progression notNil and: [ progression matchesArmorAttribute: anAttribute ])
				ifTrue: [ armor := instance armorAtExpertiseLevel: (self expertiseLevelFor: instance).
					armor
						ifNotNil: [  "The original major roll enters the regular flat rule when its attribute is from this catalog."amount := progression
									armorAttribute == anAttribute
									ifTrue: [ armor identityArmor ]
									ifFalse: [ armor totalArmor ].
							contributions
								add: ((CGStatContribution
										flat: amount
										to: anAttribute
										scope: CGStatScope unrestricted) issuedFrom: instance by: progression) ] ] ]
]

{ #category : 'server time' }
CGGearSet >> advanceConfirmedTimeTo: aTime [
	self validateConfirmedServerTime: aTime.
	self applyConfirmedServerTime: aTime
]

{ #category : 'private - gameplay' }
CGGearSet >> applyConfirmedEnvironment: anEvent [
	self observeCombatModeOf: anEvent.
	anEvent kind == #coverChanged ifTrue: [ coverObservation := anEvent ].
	anEvent kind == #proximityChanged ifTrue: [ proximityObservation := anEvent ]
]

{ #category : 'private - gadgets' }
CGGearSet >> applyConfirmedGadgetDeployment: anEvent [
	| gadget |
	gadget := anEvent source.
	anEvent kind == #gadgetDeployed
		ifTrue: [ deployedGadgets ifNil: [ deployedGadgets := IdentitySet new ].
			gadgetDeploymentTimes
				ifNil: [ gadgetDeploymentTimes := IdentityDictionary new ].
			gadgetDeploymentTimes at: gadget ifAbsentPut: [ anEvent time ].
			deployedGadgets add: gadget ].
	(#(gadgetDeploymentEnded gadgetBroken gadgetDetonated gadgetCancelled)
		includes: anEvent kind)
		ifTrue: [ deployedGadgets ifNotNil: [ deployedGadgets remove: gadget ifAbsent: [  ] ].
			gadgetDeploymentTimes
				ifNotNil: [ gadgetDeploymentTimes removeKey: gadget ifAbsent: [  ] ] ]
]

{ #category : 'private - gameplay' }
CGGearSet >> applyConfirmedServerTime: aTime [
	self gadgetCooldowns values do: [ :timer | timer startAt: aTime ].
	self equipmentPeriods values do: [ :period | period startAt: aTime ].
	confirmedServerTime := aTime
]

{ #category : 'equipment' }
CGGearSet >> applySpecializationSelection: aSelection confirmedAt: aTime [
	| retained previousGrants aSpecialization |
	aSpecialization := aSelection
			ifNotNil: [ :presentValue | presentValue specialization ].
	(catalogRelease notNil
		and: [ aSpecialization notNil
				and: [ (catalogRelease catalog specializations identityIncludes: aSpecialization) not ] ])
		ifTrue: [ self error: 'The specialization is outside the pinned catalog release' ].
	retained := self configuredItems
			reject: [ :item | item item mustUnequipWithSpecialization: aSpecialization ].
	previousGrants := self activeRuleGrants.
	self updateEquipment: retained confirmedAt: aTime.
	self retainConfiguredItems: retained.
	activeSpecialization := aSpecialization.
	activeSpecializationSelection := aSelection.
	activeHandheldSlots := self activeHandheldSlots
			select: [ :slot | (self equippedItemAt: slot) notNil ].
	self discardEndedRuleGrants: previousGrants.
	^ activeSpecialization
]

{ #category : 'progression' }
CGGearSet >> armorExpertiseBonusFor: anItem base: aBase [
	((self equippedItems identityIncludes: anItem) and: [ anItem item isGear ])
		ifFalse: [ ^ 0 ].
	^ anItem item
		expertiseArmorBonusAtLevel: (self expertiseLevelFor: anItem)
		base: aBase
]

{ #category : 'gameplay' }
CGGearSet >> armorKitReplacement [
	self
		gameplayRulesFor: self setActivations
		do: [ :rule :origin | 
			| replacement |
			replacement := rule armorKitReplacementIn: self origin: origin.
			replacement ifNotNil: [ ^ replacement ] ].
	^ nil
]

{ #category : 'equipment' }
CGGearSet >> auxiliaryWeapon [
	| weapons |
	weapons := self equippedItems
			select: [ :item | item item isWeapon and: [ item type auxiliary ] ].
	^ weapons size = 1 ifTrue: [ weapons first ]
]

{ #category : 'stats' }
CGGearSet >> calculateStat: aRule base: aBase context: aContext [
	^ self
		calculateStat: aRule
		base: aBase
		context: aContext
		applyingShotEffects: #()
]

{ #category : 'private - stats' }
CGGearSet >> calculateStat: aRule base: aBase context: aContext applyingShotEffects: someEffects [
	^ self
		calculateStat: aRule
		base: aBase
		context: aContext
		applyingShotEffects: someEffects
		applyingTimedEffects: #()
]

{ #category : 'private - stats' }
CGGearSet >> calculateStat: aRule base: aBase context: aContext applyingShotEffects: shotEffects applyingTimedEffects: timedEffects [
	^ self
		calculateStat: aRule
		base: aBase
		context: aContext
		applyingShotEffects: shotEffects
		applyingTimedEffects: timedEffects
		at: self confirmedServerTime
]

{ #category : 'private - stats' }
CGGearSet >> calculateStat: aRule base: aBase context: aContext applyingShotEffects: shotEffects applyingTimedEffects: timedEffects at: aTime [
	| contributions value context |
	(aRule isKindOf: CGStatRule) ifFalse: [ self error: 'A stat rule is required' ].
	(aContext isKindOf: CGStatContext)
		ifFalse: [ self error: 'A stat context is required' ].
	context := self statContext: aContext defaultingTo: self confirmedCombatMode.
	contributions := self statContributionsFor: aRule attribute context: context.
	self
		addShotStatEffects: shotEffects
		for: aRule attribute
		context: context
		to: contributions.
	self
		addTimedStatEffects: timedEffects
		for: aRule attribute
		context: context
		to: contributions
		at: aTime.
	value := aRule valueFrom: aBase contributions: contributions.
	^ CGStatResult
		rule: aRule
		context: context
		base: aBase
		value: value
		contributions: contributions
]

{ #category : 'stats' }
CGGearSet >> calculateStat: aRule base: aBase context: aContext applyingTimedEffects: someEffects [
	^ self
		calculateStat: aRule
		base: aBase
		context: aContext
		applyingShotEffects: #()
		applyingTimedEffects: someEffects
]

{ #category : 'stats' }
CGGearSet >> calculateStat: aRule base: aBase context: aContext forShot: aShot [
	^ self
		calculateStat: aRule
		base: aBase
		context: aContext
		forShot: aShot
		applyingTimedEffects: #()
]

{ #category : 'stat calculation' }
CGGearSet >> calculateStat: aRule base: aBase context: aContext forShot: aShot applyingTimedEffects: someEffects [
	| laterEvents |
	(aShot kind == #weaponShot and: [ aShot source == aContext sourceItem ])
		ifFalse: [ self error: 'The stat and confirmed shot must refer to the same weapon' ].
	laterEvents := IdentitySet new.
	self recordedGameplayOutcomes
		reverseDo: [ :outcome | 
			laterEvents add: outcome event.
			outcome event == aShot
				ifTrue: [ ^ self
						calculateStat: aRule
						base: aBase
						context: (self
								statContext: aContext
								defaultingTo: (self combatModeAtEvent: aShot))
						applyingShotEffects: outcome effects
						applyingTimedEffects: (someEffects
								reject: [ :effect | laterEvents includes: effect event ])
						at: aShot time ] ].
	self error: 'The shot must have been confirmed in this encounter'
]

{ #category : 'calculating damage' }
CGGearSet >> calculateWeaponHitDamage: aRule base: aBase context: aContext forShot: aShot ammunitionProfile: aProfile [
	| damage |
	(aShot source == aContext sourceItem
		and: [ aShot hit and: [ self includesEquippedWeapon: aShot source ] ])
		ifFalse: [ self error: 'Expected a confirmed hit by the equipped source weapon' ].
	damage := (self
			calculateStat: aRule
			base: aBase
			context: aContext
			forShot: aShot) value.
	^ self
		damageAfterFalloff: damage
		context: aContext
		ammunitionProfile: aProfile
		forShot: aShot
]

{ #category : 'weapon properties' }
CGGearSet >> canFireOnTriggerEdge: anEdge of: aWeapon [
	(#(pull release) includes: anEdge)
		ifFalse: [ self error: 'Expected a trigger pull or release' ].
	(self includesEquippedWeapon: aWeapon) ifFalse: [ ^ false ].
	(equipmentSlots notNil
		and: [ (self activeHandheldItems identityIncludes: aWeapon) not ])
		ifTrue: [ ^ false ].
	self
		gameplayRulesOf: aWeapon
		do: [ :rule :origin | 
			| decision |
			origin == aWeapon
				ifTrue: [ decision := rule
							permitsTriggerEdge: anEdge
							in: self
							origin: aWeapon.
					decision ifNotNil: [ ^ decision ] ] ].
	^ anEdge == #pull
]

{ #category : 'accessing' }
CGGearSet >> catalogRelease [
	^ catalogRelease
]

{ #category : 'descriptions' }
CGGearSet >> catalogReleaseDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #catalogRelease;
		label: 'Pinned catalog release';
		classes: {CGCatalogRelease};
		beReadOnly;
		yourself
]

{ #category : 'gameplay' }
CGGearSet >> combatModeAtEvent: anEvent [
	| reachedEvent |
	reachedEvent := false.
	self recordedGameplayOutcomes
		reverseDo: [ :outcome | 
			| previous |
			previous := outcome event.
			previous == anEvent ifTrue: [ reachedEvent := true ].
			reachedEvent
				ifTrue: [ (previous factAt: #combatMode) ifNotNil: [ :mode | ^ mode ] ] ].
	^ #pve
]

{ #category : 'gameplay' }
CGGearSet >> combatModeForEvent: anEvent [
	^ (anEvent factAt: #combatMode) ifNil: [ self confirmedCombatMode ]
]

{ #category : 'equipment' }
CGGearSet >> configuredItemAt: aSlot [
	self requireEquipmentSlot: aSlot.
	^ equipmentBySlot at: aSlot ifAbsent: [ nil ]
]

{ #category : 'private - equipment' }
CGGearSet >> configuredItems [
	equipmentSlots
		ifNil: [ ^ equippedItems ifNil: [ #() ] ifNotNil: [ equippedItems copy ] ].
	^ (equipmentSlots
		collect: [ :slot | equipmentBySlot at: slot ifAbsent: [ nil ] ])
		reject: #isNil
]

{ #category : 'accessing' }
CGGearSet >> confirmedCombatMode [
	^ confirmedCombatMode ifNil: [ #pve ]
]

{ #category : 'gadget deployment' }
CGGearSet >> confirmedGadgetDeploymentStartedAt: aGadget [
	^ gadgetDeploymentTimes
		ifNotNil: [ gadgetDeploymentTimes at: aGadget ifAbsent: [ nil ] ]
]

{ #category : 'server time' }
CGGearSet >> confirmedServerTime [
	| history |
	confirmedServerTime ifNotNil: [ ^ confirmedServerTime ].
	history := self recordedGameplayOutcomes.
	^ history ifEmpty: [ nil ] ifNotEmpty: [ history last event time ]
]

{ #category : 'gadgets' }
CGGearSet >> coolingGadgetsAt: aTime [
	^ self equippedItems
		select: [ :item | 
			(self gadgetCooldownRemainingFor: item at: aTime)
				ifNil: [ false ]
				ifNotNil: [ :remaining | remaining > 0 ] ]
]

{ #category : 'gameplay observations' }
CGGearSet >> coverObservation [
	^ coverObservation
]

{ #category : 'gameplay' }
CGGearSet >> creditConfirmedSignatureAmmoPoints: anEvent [
	| points weapon grants threshold cause |
	(self combatModeForEvent: anEvent) == #pvp ifTrue: [ ^ #() ].
	points := self signatureAmmoPoints + anEvent points.
	threshold := self class signatureAmmoPointsPerGrant.
	weapon := self signatureWeapon.
	grants := weapon ifNil: [ 0 ] ifNotNil: [ points // threshold ].
	signatureAmmoPoints := points - (grants * threshold).
	grants = 0 ifTrue: [ ^ #() ].
	cause := anEvent cause.
	^ {((CGGameplayEffect
			kind: #grantSignatureAmmo
			target: weapon
			value: grants
			confirms: #signatureAmmoGranted)
			issuedFrom: anEvent
			origin: cause origin
			rule: cause rule)
			combatMode: #pve;
			yourself}
]

{ #category : 'gadget deployment' }
CGGearSet >> currentGadgetCooldownFor: aGadget [
	^ self gadgetCooldowns at: aGadget ifAbsent: [ nil ]
]

{ #category : 'calculating damage' }
CGGearSet >> damageAfterFalloff: anAmount context: aContext ammunitionProfile: aProfile [
	^ self
		damageAfterFalloff: anAmount
		context: aContext
		ammunitionProfile: aProfile
		forShot: nil
]

{ #category : 'calculating damage' }
CGGearSet >> damageAfterFalloff: anAmount context: aContext ammunitionProfile: aProfile forShot: aShot [
	| curve distance |
	CGAttributeValue validateMagnitude: anAmount.
	anAmount < 0 ifTrue: [ self error: 'Expected nonnegative damage' ].
	distance := aContext distanceMetres.
	CGAttributeValue validateMagnitude: distance.
	distance < 0 ifTrue: [ self error: 'Expected nonnegative hit distance' ].
	curve := self
			resolvedDamageFalloffIn: aContext
			ammunitionProfile: aProfile
			forShot: aShot.
	^ curve
		ifNil: [ anAmount ]
		ifNotNil: [ anAmount * (curve multiplierAtMetres: distance) ]
]

{ #category : 'activation' }
CGGearSet >> deactivateHandheldAt: aSlot [
	activeHandheldSlots := self activeHandheldSlots
			reject: [ :each | each == aSlot ]
]

{ #category : 'gameplay' }
CGGearSet >> discardEndedRuleGrants: previousGrants [
	| current |
	previousGrants ifEmpty: [ ^ self ].
	current := self activeRuleGrants.
	previousGrants
		do: [ :ended | 
			(current anySatisfy: [ :active | active sameActivationAs: ended ])
				ifFalse: [ ended
						rulesDo: [ :rule | 
							self
								storeRuleState: nil
								for: rule
								origin: ended recipient ] ] ]
]

{ #category : 'encounter state' }
CGGearSet >> discardInactiveClassifiedRuleStatesAmong: someItems [
	ruleStates ifNil: [ ^ self ].
	(ruleStates keys
		select: [ :owner | (owner respondsTo: #isClassifiedSet) and: [ owner isClassifiedSet ] ])
		do: [ :itemSet | 
			| activeKeys states |
			activeKeys := IdentitySet new.
			self
				gameplayRulesIn: (self activationFor: itemSet among: someItems)
				do: [ :rule :origin | activeKeys add: rule encounterStateKey ].
			states := ruleStates at: itemSet.
			(states keys
				reject: [ :key | 
					(activeKeys includes: key)
						or: [ retainedRuleOrigins notNil
								and: [ retainedRuleOrigins
										anySatisfy: [ :entry | 
											(entry key respondsTo: #itemSet)
												and: [ entry key itemSet == itemSet and: [ entry value encounterStateKey == key ] ] ] ] ] ])
				do: [ :key | states removeKey: key ].
			states ifEmpty: [ ruleStates removeKey: itemSet ] ]
]

{ #category : 'calculating damage' }
CGGearSet >> effectiveFalloffRangeIn: aContext forShot: aShot [
	| item rule canonicalAttribute base |
	item := aContext sourceItem.
	rule := item falloffType falloffRangeRule.
	rule ifNil: [ ^ nil ].
	canonicalAttribute := rule attribute.
	base := item fixedAttributes
			detect: [ :entry |
				entry attribute label = canonicalAttribute label
					and: [ entry attribute unit = canonicalAttribute unit ] ]
			ifNone: [ ^ nil ].
	base attribute == canonicalAttribute
		ifTrue: [ ^ (aShot
				ifNil: [ self
						calculateStat: rule
						base: base magnitude
						context: aContext ]
				ifNotNil: [ self
						calculateStat: rule
						base: base magnitude
						context: aContext
						forShot: aShot ]) value ].
	^ self
		legacyFalloffRangeFrom: base
		rule: rule
		context: aContext
]

{ #category : 'weapon handling' }
CGGearSet >> effectiveWeaponHandlingIn: aContext [
	| item definition base rules shared cap |
	item := aContext sourceItem.
	(item isKindOf: CGItemInstance)
		ifFalse: [ self error: 'Handling requires a carried source item' ].
	definition := item weaponHandlingDefinition.
	definition ifNil: [ ^ nil ].
	base := definition baseHandling.
	base ifNil: [ ^ nil ].
	rules := definition type handlingRules.
	shared := self
			weaponHandlingStat: rules third
			base: 0
			context: aContext.
	cap := CGStatCap
			at: #final
			minimum: 0
			maximum: CGWeaponHandling maximum.
	^ CGWeaponHandling
		accuracy: (cap
				applyTo: (self
						weaponHandlingStat: rules first
						base: base accuracy + shared
						context: aContext))
		stability: (cap
				applyTo: (self
						weaponHandlingStat: rules second
						base: base stability + shared
						context: aContext))
]

{ #category : 'private - gameplay' }
CGGearSet >> effectsForConfirmedEvent: anEvent [
	| effects mode |
	effects := OrderedCollection new.
	mode := self combatModeForEvent: anEvent.
	self
		gameplayRulesFor: self setActivations
		combatMode: mode
		withGrantDo: [ :rule :origin :grant | 
			(rule
				issuedEffectsFor: anEvent
				in: self
				origin: origin)
				do: [ :effect | 
					(effect permitsCombatMode: mode)
						ifTrue: [ (grant notNil and: [ grant combatMode notNil ])
								ifTrue: [ effect combatMode: grant combatMode ].
							effects add: effect ] ] ].
	anEvent cause
		ifNotNil: [ :cause | effects addAll: (cause issuedEffectsForConfirmation: anEvent) ].
	effects addAll: (anEvent encounterEffectsIn: self).
	^ effects
]

{ #category : 'equipment' }
CGGearSet >> equip: anItem in: aSlot [
	^ self
		equip: anItem
		in: aSlot
		confirmedAt: nil
]

{ #category : 'equipment' }
CGGearSet >> equip: anItem in: aSlot confirmedAt: aTime [
	| current updated previousGrants |
	current := self configuredItemAt: aSlot.
	(aSlot acceptsItem: anItem)
		ifFalse: [ self error: 'The item is ineligible for this equipment slot' ].
	self requireEligibleGadget: anItem.
	current == anItem
		ifTrue: [ aTime ifNotNil: [ self advanceConfirmedTimeTo: aTime ].
			^ anItem ].
	(equipmentBySlot values anySatisfy: [ :each | each == anItem ])
		ifTrue: [ self error: 'This item instance is already equipped' ].
	updated := (self configuredItems reject: [ :item | item == current ])
			, {anItem}.
	previousGrants := self activeRuleGrants.
	self updateEquipment: updated confirmedAt: aTime.
	equipmentBySlot at: aSlot put: anItem.
	self deactivateHandheldAt: aSlot.
	self discardEndedRuleGrants: previousGrants.
	^ anItem
]

{ #category : 'equipment' }
CGGearSet >> equipmentPeriodFor: anItem [
	(self equippedItems identityIncludes: anItem) ifFalse: [ ^ nil ].
	^ self equipmentPeriods at: anItem ifAbsent: [ nil ]
]

{ #category : 'private - equipment' }
CGGearSet >> equipmentPeriods [
	^ equipmentPeriods
		ifNil: [ | time |
			time := self confirmedServerTime.
			equipmentPeriods := IdentityDictionary new.
			self configuredItems
				do: [ :item | equipmentPeriods at: item put: (CGEquipmentPeriod startingAt: time) ].
			equipmentPeriods ]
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
CGGearSet >> equippedHandheldInRole: aRole [
	| slot |
	slot := self equipmentSlots
			detect: [ :each | each isHandheld and: [ each role == aRole ] ]
			ifNone: [ ^ nil ].
	^ self equippedItemAt: slot
]

{ #category : 'equipment' }
CGGearSet >> equippedItemAt: aSlot [
	^ (self configuredItemAt: aSlot)
		ifNotNil: [ :instance | 
			(instance item isAvailableWithSpecialization: self activeSpecialization)
				ifTrue: [ instance ] ]
]

{ #category : 'accessing' }
CGGearSet >> equippedItems [
	^ self configuredItems
		select: [ :instance | instance item isAvailableWithSpecialization: self activeSpecialization ]
]

{ #category : 'accessing' }
CGGearSet >> equippedItems: someItems [
	self equippedItems: someItems confirmedAt: nil
]

{ #category : 'equipment' }
CGGearSet >> equippedItems: someItems confirmedAt: aTime [
	equipmentSlots
		ifNotNil: [ self error: 'Use this build''s equipment slots to change its equipped items' ].
	(someItems
		allSatisfy: [ :each | (each isKindOf: CGItemInstance) and: [ each item notNil ] ])
		ifFalse: [ self error: 'Expected equipped item instances' ].
	(IdentitySet withAll: someItems) size = someItems size
		ifFalse: [ self error: 'An item instance can be equipped only once' ].
	someItems do: [ :item | self requireEligibleGadget: item ].
	self updateEquipment: someItems confirmedAt: aTime.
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

{ #category : 'progression' }
CGGearSet >> expertiseLevelFor: anItem [
	^ self playerProgression
		ifNil: [ 0 ]
		ifNotNil: [ :progression | progression expertiseLevelFor: anItem ]
]

{ #category : 'weapon properties' }
CGGearSet >> fittedMagazineCapacityFor: aWeapon rule: aStatRule [
	| base |
	base := (aWeapon fixedAttributes
			detect: [ :entry | entry attribute == aStatRule attribute ]) magnitude.
	^ (self
		calculateStat: aStatRule
		base: base
		context: (CGStatContext sourceItem: aWeapon recipient: nil)) value
]

{ #category : 'private - cooldowns' }
CGGearSet >> gadgetCooldownAfterReduction: anEvent [
	| cause timer seconds |
	cause := anEvent cause.
	seconds := cause
			ifNotNil: [ :presentValue | presentValue cooldownReductionSeconds ].
	(cause notNil
		and: [ cause kind == #reduceGadgetCooldown and: [ seconds notNil ] ])
		ifFalse: [ self error: 'A confirmed cooldown reduction needs an issued reduction effect' ].
	timer := self currentGadgetCooldownFor: anEvent source.
	(timer notNil and: [ timer matchesResetToken: cause value ]) ifFalse: [ ^ nil ].
	^ timer reducedBy: seconds at: anEvent time
]

{ #category : 'private - cooldowns' }
CGGearSet >> gadgetCooldownAfterReset: anEvent [
	| cause cooldown |
	cause := anEvent cause.
	(cause notNil and: [ cause kind == #resetGadgetCooldown ])
		ifFalse: [ self error: 'A confirmed cooldown reset needs an issued reset effect' ].
	cooldown := (self currentGadgetCooldownFor: anEvent source) ifNil: [ ^ nil ].
	(cooldown matchesResetToken: cause value) ifFalse: [ ^ nil ].
	^ CGGadgetCooldown duration: 0
]

{ #category : 'private - gadgets' }
CGGearSet >> gadgetCooldownForEvent: anEvent [
	| remaining |
	anEvent kind == #gadgetDetonated
		ifTrue: [ ((self includesEquippedGadget: anEvent source)
				and: [ self isGadgetDeployed: anEvent source ])
				ifFalse: [ self error: 'Detonation needs an equipped and deployed gadget' ].
			^ nil ].
	anEvent kind == #gadgetCooldownReduced
		ifTrue: [ ^ self gadgetCooldownAfterReduction: anEvent ].
	anEvent kind == #gadgetCooldownReset
		ifTrue: [ ^ self gadgetCooldownAfterReset: anEvent ].
	(#(gadgetDeployed gadgetCooldownStarted) includes: anEvent kind)
		ifFalse: [ ^ nil ].
	remaining := self gadgetCooldownRemainingFor: anEvent source at: anEvent time.
	remaining
		ifNil: [ self error: 'The confirmed action needs an equipped gadget' ].
	remaining > 0 ifTrue: [ self error: 'The equipped gadget is on cooldown' ].
	anEvent kind == #gadgetDeployed ifTrue: [ ^ nil ].
	^ self gadgetCooldownStartingOn: anEvent
]

{ #category : 'gadgets' }
CGGearSet >> gadgetCooldownRemainingFor: anItem [
	^ self gadgetCooldownRemainingFor: anItem at: self confirmedServerTime
]

{ #category : 'private - gadgets' }
CGGearSet >> gadgetCooldownRemainingFor: anItem at: aTime [
	^ (self gadgetCooldowns at: anItem ifAbsent: [ ^ nil ]) remainingAt: aTime
]

{ #category : 'private - gadgets' }
CGGearSet >> gadgetCooldownStartingOn: anEvent [
	| tier haste timer duration |
	tier := anEvent factAt: #gadgetTier.
	haste := ((anEvent factAt: #gadgetHaste) ifNil: [ 0 ])
			+ self specializationGadgetHaste.
	timer := (tier isNil and: [ haste = 0 ])
			ifTrue: [ self newGadgetCooldownFor: anEvent source ]
			ifFalse: [ duration := anEvent source item
						cooldownDurationAtTier: (tier ifNil: [ 0 ])
						additionalHaste: haste.
				CGGadgetCooldown duration: duration ].
	^ timer startedBy: anEvent
]

{ #category : 'private - gadgets' }
CGGearSet >> gadgetCooldowns [
	^ gadgetCooldowns
		ifNil: [ | timers |
			timers := IdentityDictionary new.
			self equippedItems
				do: [ :item | 
					(item item isGadget and: [ item item cooldownDuration notNil ])
						ifTrue: [ timers at: item put: (self newGadgetCooldownFor: item) ] ].
			gadgetCooldowns := timers ]
]

{ #category : 'gadget stats' }
CGGearSet >> gadgetDamageTakenMultiplierFor: anItem atTier: aTier [
	((self includesEquippedGadget: anItem) and: [ self isGadgetDeployed: anItem ])
		ifFalse: [ ^ 1 ].
	^ (anItem item overchargeRuleAtTier: aTier)
		ifNil: [ 1 ]
		ifNotNil: [ :presentValue | presentValue damageTakenMultiplier ]
]

{ #category : 'gadget stats' }
CGGearSet >> gadgetStat: aTrack atTier: aTier for: anItem [
	| activeFittings |
	(self includesEquippedGadget: anItem) ifFalse: [ ^ nil ].
	activeFittings := anItem fittings
			select: [ :fitting | fitting isAvailableWithSpecialization: self activeSpecialization ].
	^ anItem item
		magnitudeOf: aTrack
		atTier: aTier
		withFittings: activeFittings
		expertiseLevel: (self expertiseLevelFor: anItem)
]

{ #category : 'gadget stats' }
CGGearSet >> gadgetStatusImmunitiesFor: anActor [
	| immunities |
	immunities := Set new.
	self
		activeSpecializationRulesDo: [ :rule :origin | 
			immunities
				addAll: (rule
						statusImmunitiesFor: anActor
						in: self
						origin: origin) ].
	^ immunities asSortedCollection asArray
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

{ #category : 'private - rules' }
CGGearSet >> gameplayRule: aRule retainedFrom: anOrigin among: equipment do: aBlock [
	| activation active |
	(anOrigin respondsTo: #itemSet)
		ifFalse: [ (equipment identityIncludes: anOrigin)
				ifFalse: [ aBlock value: aRule value: anOrigin ].
			^ self ].
	activation := self activationFor: anOrigin itemSet among: equipment.
	active := false.
	self
		gameplayRulesIn: activation
		do: [ :each :origin | each == aRule ifTrue: [ active := true ] ].
	active ifFalse: [ aBlock value: aRule value: activation ]
]

{ #category : 'gameplay' }
CGGearSet >> gameplayRulesFor: activations combatMode: aMode do: aBlock [
	self
		gameplayRulesFor: activations
		combatMode: aMode
		withGrantDo: [ :rule :origin :grant | aBlock value: rule value: origin ]
]

{ #category : 'gameplay' }
CGGearSet >> gameplayRulesFor: activations combatMode: aMode withGrantDo: aBlock [
	| equipped directRule |
	equipped := self equippedItems.
	directRule := [ :rule :origin | 
		aBlock
			value: rule
			value: origin
			value: nil ].
	equipped do: [ :item | self gameplayRulesOf: item do: directRule ].
	self activeSpecializationPerks
		do: [ :perk | 
			self
				gameplayRulesOf: perk
				origin: perk
				do: directRule ].
	(self activeRuleGrantsInCombatMode: aMode)
		do: [ :grant | 
			grant
				rulesDo: [ :rule | 
					aBlock
						value: rule
						value: grant recipient
						value: grant ] ].
	retainedRuleOrigins
		ifNotNil: [ retainedRuleOrigins
				do: [ :entry | 
					self
						gameplayRule: entry value
						retainedFrom: entry key
						among: equipped
						do: directRule ] ].
	activations
		do: [ :activation | self gameplayRulesIn: activation do: directRule ]
]

{ #category : 'private - gameplay' }
CGGearSet >> gameplayRulesFor: activations do: aBlock [
	^ self
		gameplayRulesFor: activations
		combatMode: self confirmedCombatMode
		do: aBlock
]

{ #category : 'private - gameplay' }
CGGearSet >> gameplayRulesIn: anActivation do: aBlock [
	anActivation activeTalents
		do: [ :talent | 
			self
				gameplayRulesOf: talent
				origin: anActivation
				do: aBlock ]
]

{ #category : 'private - gameplay' }
CGGearSet >> gameplayRulesOf: anItem do: aBlock [
	self
		gameplayRulesOf: anItem item
		origin: anItem
		do: aBlock.
	anItem talents
		do: [ :talent | 
			self
				gameplayRulesOf: talent
				origin: anItem
				do: aBlock ].
	anItem fittings
		do: [ :fitting | 
			(fitting isAvailableWithSpecialization: self activeSpecialization)
				ifTrue: [ self
						gameplayRulesOf: fitting modDefinition
						origin: fitting
						do: aBlock ] ]
]

{ #category : 'private - gameplay' }
CGGearSet >> gameplayRulesOf: aDefinition origin: anOrigin do: aBlock [
	aDefinition gameplayRules do: [ :rule | aBlock value: rule value: anOrigin ]
]

{ #category : 'gadgets' }
CGGearSet >> hasDeployedOrCoolingGadget [
	| time |
	(deployedGadgets notNil and: [ deployedGadgets notEmpty ]) ifTrue: [ ^ true ].
	time := self confirmedServerTime.
	^ self gadgetCooldowns values
		anySatisfy: [ :timer | (timer remainingAt: time) > 0 ]
]

{ #category : 'gameplay' }
CGGearSet >> headhunterDamageFor: anEvent [
	| resolved |
	self
		gameplayRulesFor: self setActivations
		combatMode: (self combatModeForEvent: anEvent)
		do: [ :rule :origin | 
			(rule
				headhunterDamageFor: anEvent
				in: self
				origin: origin)
				ifNotNil: [ :amount | resolved := resolved ifNil: [ amount ] ifNotNil: [ resolved max: amount ] ] ].
	^ resolved ifNil: [ (anEvent factAt: #headhunterBonus) ifNil: [ 0 ] ]
]

{ #category : 'sets' }
CGGearSet >> includeMembershipOf: anItem in: sets [
	| membership |
	membership := anItem setMembership.
	membership ifNil: [ ^ self ].
	(sets anySatisfy: [ :each | each == membership ])
		ifFalse: [ sets add: membership ]
]

{ #category : 'equipment' }
CGGearSet >> includesEquippedGadget: anItem [
	^ (self equippedItems identityIncludes: anItem) and: [ anItem item isGadget ]
]

{ #category : 'equipment' }
CGGearSet >> includesEquippedWeapon: anItem [
	^ (self equippedItems identityIncludes: anItem) and: [ anItem item isWeapon ]
]

{ #category : 'equipment' }
CGGearSet >> includesPrimarySecondaryWeaponsInSwap: aSwap [
	| slots primary secondary |
	(self includesWeaponsInSwap: aSwap) ifFalse: [ ^ false ].
	slots := self equipmentSlots.
	primary := slots detect: [ :slot | slot role == #primary ] ifNone: [ ^ false ].
	secondary := slots
			detect: [ :slot | slot role == #secondary ]
			ifNone: [ ^ false ].
	^ ((self equippedItemAt: primary) == aSwap source
		and: [ (self equippedItemAt: secondary) == aSwap target ])
		or: [ (self equippedItemAt: secondary) == aSwap source
				and: [ (self equippedItemAt: primary) == aSwap target ] ]
]

{ #category : 'equipment' }
CGGearSet >> includesWeaponsInSwap: aSwap [
	^ (self includesEquippedWeapon: aSwap source)
		and: [ self includesEquippedWeapon: aSwap target ]
]

{ #category : 'initialization' }
CGGearSet >> initializeCatalogRelease: aRelease [
	| publishedCatalog |
	catalogRelease
		ifNotNil: [ self error: 'The encounter already has a pinned catalog release' ].
	publishedCatalog := aRelease ifNotNil: [ :presentValue | presentValue catalog ].
	(publishedCatalog isNil or: [ publishedCatalog isCatalogSealed not ])
		ifTrue: [ self error: 'An encounter needs a published catalog release' ].
	catalogRelease := aRelease.
	^ self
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

{ #category : 'gadgets' }
CGGearSet >> isGadgetDeployed: anItem [
	^ deployedGadgets notNil and: [ deployedGadgets includes: anItem ]
]

{ #category : 'gadgets' }
CGGearSet >> isGadgetReady: anItem [
	| remaining |
	remaining := self gadgetCooldownRemainingFor: anItem.
	^ remaining notNil and: [ remaining = 0 ]
]

{ #category : 'calculating damage' }
CGGearSet >> legacyFalloffRangeFrom: aBase rule: aRule context: aContext [
	| mapped |
	mapped := OrderedCollection new.
	(self statContributionsFor: aBase attribute context: aContext)
		do: [ :contribution |
			| originalGroup group |
			originalGroup := contribution group.
			group := originalGroup
					ifNotNil: [ aRule groups
							detect: [ :each | each label = originalGroup label ]
							ifNone: [ nil ] ].
			(originalGroup isNil or: [ group notNil ])
				ifTrue: [ mapped
						add: (CGStatContribution
								attribute: aRule attribute
								operation: contribution operation
								group: group
								magnitude: contribution magnitude
								scope: contribution scope) ] ].
	^ aRule valueFrom: aBase magnitude contributions: mapped
]

{ #category : 'gadget stats' }
CGGearSet >> markedHitMultiplierFor: anItem hitMarkedZone: aBoolean [
	(self includesEquippedGadget: anItem) ifFalse: [ ^ 1 ].
	^ anItem item
		markedHitMultiplierAtLevel: (self expertiseLevelFor: anItem)
		whenMarked: aBoolean
]

{ #category : 'private - gadgets' }
CGGearSet >> newGadgetCooldownFor: anItem [
	| duration |
	duration := anItem item cooldownDuration.
	duration ifNil: [ self error: 'An equipped gadget needs a cooldown duration' ].
	^ CGGadgetCooldown duration: duration
]

{ #category : 'gameplay' }
CGGearSet >> observeCombatModeOf: anEvent [
	| mode previousGrants |
	mode := self combatModeForEvent: anEvent.
	mode == self confirmedCombatMode ifTrue: [ ^ self ].
	previousGrants := self activeRuleGrants.
	confirmedCombatMode := mode.
	self discardEndedRuleGrants: previousGrants
]

{ #category : 'progression' }
CGGearSet >> playerProgression [
	^ playerProgression
]

{ #category : 'progression' }
CGGearSet >> playerProgression: aProgression [
	playerProgression := aProgression
]

{ #category : 'descriptions' }
CGGearSet >> playerProgressionDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #playerProgression;
		label: 'Player gear progression';
		classes: {CGPlayerGearProgression};
		yourself
]

{ #category : 'gameplay observations' }
CGGearSet >> proximityObservation [
	^ proximityObservation
]

{ #category : 'gadget stats' }
CGGearSet >> pulseDamageMultiplierFor: anItem atTier: aTier targetPulsed: isPulsed ownerOrAlly: isEligible [
	(self includesEquippedGadget: anItem) ifFalse: [ ^ 1 ].
	^ (anItem item overchargeRuleAtTier: aTier)
		ifNil: [ 1 ]
		ifNotNil: [ :rule | rule damageMultiplierForPulsedTarget: isPulsed ownerOrAlly: isEligible ]
]

{ #category : 'gameplay' }
CGGearSet >> receiveConfirmedEvent: anEvent [
	^ self receiveConfirmedEvent: anEvent creditingSignatureAmmoTo: self
]

{ #category : 'gameplay' }
CGGearSet >> receiveConfirmedEvent: anEvent creditingSignatureAmmoTo: aRecipientBuild [
	| effects outcome newCooldown stateChanges |
	((anEvent respondsTo: #settleSignatureAmmoIn:) and: [ anEvent kind isSymbol ])
		ifFalse: [ self error: 'Expected a confirmed gameplay event' ].
	(self recordedGameplayOutcomes anySatisfy: [ :entry | entry event == anEvent ])
		ifTrue: [ ^ #() ].
	self validateConfirmedServerTime: anEvent time.
	self validateCauseOf: anEvent.
	self validateConfirmedUse: anEvent.
	newCooldown := self gadgetCooldownForEvent: anEvent.
	effects := self effectsForConfirmedEvent: anEvent.
	stateChanges := self ruleStateChangesFor: anEvent.
	anEvent itemUseAmount
		ifNotNil: [ self playerProgression recordConfirmedUse: anEvent ].
	newCooldown
		ifNotNil: [ self gadgetCooldowns at: anEvent source put: newCooldown ].
	self applyConfirmedGadgetDeployment: anEvent.
	self applyConfirmedEnvironment: anEvent.
	self applyConfirmedServerTime: anEvent time.
	stateChanges do: #value.
	effects addAll: (anEvent settleSignatureAmmoIn: aRecipientBuild).
	outcome := CGGameplayOutcome event: anEvent effects: effects.
	self recordedGameplayOutcomes add: outcome.
	^ outcome effects
]

{ #category : 'gameplay' }
CGGearSet >> receiveConfirmedTimeTickAt: aTime [
	^ self
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #encounterTick
				source: nil
				target: nil
				at: aTime)
]

{ #category : 'private - gameplay' }
CGGearSet >> recordedGameplayOutcomes [
	^ gameplayOutcomes ifNil: [ gameplayOutcomes := OrderedCollection new ]
]

{ #category : 'equipment' }
CGGearSet >> replaceEquipmentAssignments: someAssignments confirmedAt: aTime [
	| updated previous previousGrants |
	equipmentSlots
		ifNil: [ self error: 'Use a slotted build for equipment assignments' ].
	updated := IdentityDictionary new.
	someAssignments
		keysAndValuesDo: [ :slot :item | 
			self requireEquipmentSlot: slot.
			(slot acceptsItem: item)
				ifFalse: [ self error: 'The item is ineligible for this equipment slot' ].
			self requireEligibleGadget: item.
			updated at: slot put: item ].
	(IdentitySet withAll: updated values) size = updated size
		ifFalse: [ self error: 'An item instance can be equipped only once' ].
	previousGrants := self activeRuleGrants.
	self updateEquipment: updated values confirmedAt: aTime.
	previous := equipmentBySlot.
	equipmentBySlot := updated.
	activeHandheldSlots := self activeHandheldSlots
			select: [ :slot | (updated at: slot ifAbsent: [ nil ]) == (previous at: slot ifAbsent: [ nil ]) ].
	self discardEndedRuleGrants: previousGrants
]

{ #category : 'private - specialization' }
CGGearSet >> requireEligibleGadget: anItem [
	(anItem item mustUnequipWithSpecialization: self activeSpecialization)
		ifTrue: [ self error: 'The gadget needs its required specialization to be equipped' ]
]

{ #category : 'equipment' }
CGGearSet >> requireEquipmentSlot: aSlot [
	(equipmentSlots notNil
		and: [ equipmentSlots anySatisfy: [ :each | each == aSlot ] ])
		ifFalse: [ self error: 'The slot does not belong to this equipped build' ]
]

{ #category : 'calculating damage' }
CGGearSet >> resolvedDamageFalloffIn: aContext ammunitionProfile: aProfile [
	^ self
		resolvedDamageFalloffIn: aContext
		ammunitionProfile: aProfile
		forShot: nil
]

{ #category : 'calculating damage' }
CGGearSet >> resolvedDamageFalloffIn: aContext ammunitionProfile: aProfile forShot: aShot [
	| item curve |
	item := aContext sourceItem.
	(item isKindOf: CGItemInstance)
		ifFalse: [ self error: 'Falloff requires a carried source item' ].
	(aProfile isNil or: [ aProfile isSymbol ])
		ifFalse: [ self error: 'Expected an ammunition profile identifier' ].
	curve := item authoredDamageFalloffForAmmunitionProfile: aProfile.
	(curve isNil or: [ curve isRelative not ]) ifTrue: [ ^ curve ].
	^ curve
		resolvedForOptimalRange: (self effectiveFalloffRangeIn: aContext forShot: aShot)
]

{ #category : 'private - specialization' }
CGGearSet >> retainConfiguredItems: someItems [
	| retained |
	equipmentSlots
		ifNil: [ equippedItems := someItems asArray.
			^ self ].
	retained := IdentitySet withAll: someItems.
	equipmentSlots
		do: [ :slot | 
			(self configuredItemAt: slot)
				ifNotNil: [ :item | (retained includes: item) ifFalse: [ equipmentBySlot removeKey: slot ] ] ]
]

{ #category : 'private - gameplay' }
CGGearSet >> retainRule: aRule origin: anOrigin whileState: aState [
	| entry |
	retainedRuleOrigins ifNil: [ retainedRuleOrigins := OrderedCollection new ].
	entry := retainedRuleOrigins
			detect: [ :each | each value == aRule and: [ self retainedOrigin: each key matches: anOrigin ] ]
			ifNone: [ nil ].
	aState
		ifNil: [ entry ifNotNil: [ retainedRuleOrigins remove: entry ].
			^ self ].
	entry ifNil: [ retainedRuleOrigins add: anOrigin -> aRule ]
]

{ #category : 'private - rules' }
CGGearSet >> retainedOrigin: retained matches: current [
	^ retained == current
		or: [ (retained respondsTo: #itemSet)
				and: [ (current respondsTo: #itemSet) and: [ retained itemSet == current itemSet ] ] ]
]

{ #category : 'encounter state' }
CGGearSet >> ruleStateChangesFor: anEvent [
	| changes |
	changes := OrderedCollection new.
	self
		gameplayRulesFor: self setActivations
		combatMode: (self combatModeForEvent: anEvent)
		do: [ :rule :origin | 
			| before after |
			before := self ruleStateFor: rule origin: origin.
			after := rule
					nextStateAfter: anEvent
					state: before
					in: self
					origin: origin.
			after == before
				ifFalse: [ changes
						add: [ self
								storeRuleState: after
								for: rule
								origin: origin ] ] ].
	^ changes
]

{ #category : 'encounter state' }
CGGearSet >> ruleStateFor: aRule origin: anOrigin [
	| owner states |
	ruleStates ifNil: [ ^ nil ].
	owner := aRule encounterStateOwnerIn: self origin: anOrigin.
	states := ruleStates at: owner ifAbsent: [ ^ nil ].
	^ states at: aRule encounterStateKey ifAbsent: [ nil ]
]

{ #category : 'specialization' }
CGGearSet >> selectSpecialization: aSpecialization confirmedAt: aTime [
	^ self
		selectSpecialization: aSpecialization
		perks: #()
		confirmedAt: aTime
]

{ #category : 'equipment' }
CGGearSet >> selectSpecialization: aSpecialization perks: chosenPerks confirmedAt: aTime [
	| selection |
	aSpecialization
		ifNil: [ chosenPerks
				ifNotEmpty: [ self error: 'Choose a specialization for these perks' ] ].
	selection := aSpecialization
			ifNotNil: [ CGSpecializationSelection
					specialization: aSpecialization
					perks: chosenPerks
					confirmedAt: (aTime ifNil: [ self confirmedServerTime ]) ].
	^ self applySpecializationSelection: selection confirmedAt: aTime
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

{ #category : 'accessing' }
CGGearSet >> signatureAmmoPoints [
	^ signatureAmmoPoints ifNil: [ 0 ]
]

{ #category : 'equipment' }
CGGearSet >> signatureWeapon [
	| definition |
	definition := self activeSpecialization
			ifNotNil: [ :specialization | specialization signatureWeapon ].
	definition ifNil: [ ^ nil ].
	^ self equippedItems
		detect: [ :instance | instance item == definition ]
		ifNone: [ nil ]
]

{ #category : 'gadget stats' }
CGGearSet >> specializationGadgetHaste [
	| haste |
	haste := 0.
	self
		activeSpecializationRulesDo: [ :rule :origin | haste := haste + (rule gadgetHasteIn: self) ].
	^ haste
]

{ #category : 'stats' }
CGGearSet >> statContext: aContext defaultingTo: aMode [
	aContext combatMode ifNotNil: [ ^ aContext ].
	(aMode == #pve and: [ self confirmedCombatMode == #pve ])
		ifTrue: [ ^ aContext ].
	^ aContext copy
		combatMode: aMode;
		yourself
]

{ #category : 'private - stats' }
CGGearSet >> statContributionsFor: anAttribute context: aContext [
	^ self
		statContributionsFor: anAttribute
		context: aContext
		matching: [ :attribute | attribute == anAttribute ]
]

{ #category : 'private - stats' }
CGGearSet >> statContributionsFor: anAttribute context: aContext matching: aBlock [
	| applied activations context |
	context := self statContext: aContext defaultingTo: self confirmedCombatMode.
	applied := OrderedCollection new.
	activations := self setActivations.
	self
		gameplayRulesFor: activations
		combatMode: context effectiveCombatMode
		do: [ :rule :origin |
			self
				addStatContributions: (rule
						statContributionsFor: context
						in: self
						origin: origin)
				for: anAttribute
				context: context
				origin: origin
				source: rule
				to: applied
				matching: aBlock ].
	activations
		do: [ :activation |
			activation activeBonuses
				do: [ :bonus |
					self
						addStatContributions: bonus statContributions
						for: anAttribute
						context: context
						origin: activation
						source: bonus
						to: applied
						matching: aBlock ] ].
	self addWearableArmorFor: anAttribute to: applied.
	^ applied
]

{ #category : 'private - stats' }
CGGearSet >> statSourceItemOf: anOrigin [
	(anOrigin isKindOf: CGItemInstance) ifTrue: [ ^ anOrigin ].
	(anOrigin isKindOf: CGFittedMod) ifTrue: [ ^ anOrigin host ].
	^ nil
]

{ #category : 'encounter state' }
CGGearSet >> storeRuleState: aState for: aRule origin: anOrigin [
	| owner key states |
	aRule receivesEventsWhileUnequipped
		ifTrue: [ self
				retainRule: aRule
				origin: anOrigin
				whileState: aState ].
	owner := aRule encounterStateOwnerIn: self origin: anOrigin.
	key := aRule encounterStateKey.
	aState
		ifNil: [ ruleStates ifNil: [ ^ self ].
			states := ruleStates at: owner ifAbsent: [ ^ self ].
			states removeKey: key ifAbsent: [  ].
			states ifEmpty: [ ruleStates removeKey: owner ].
			^ self ].
	ruleStates ifNil: [ ruleStates := IdentityDictionary new ].
	states := ruleStates at: owner ifAbsentPut: [ IdentityDictionary new ].
	states at: key put: aState
]

{ #category : 'gameplay' }
CGGearSet >> substitutesPiece: anItem for: anItemSet [
	self
		gameplayRulesOf: anItem
		do: [ :rule :origin | 
			(rule
				substitutesPieceFor: anItemSet
				in: self
				origin: origin) ifTrue: [ ^ true ] ].
	^ false
]

{ #category : 'equipment' }
CGGearSet >> unequipAt: aSlot [
	^ self unequipAt: aSlot confirmedAt: nil
]

{ #category : 'equipment' }
CGGearSet >> unequipAt: aSlot confirmedAt: aTime [
	| previous previousGrants |
	previous := self configuredItemAt: aSlot.
	previousGrants := self activeRuleGrants.
	self
		updateEquipment: (self configuredItems reject: [ :item | item == previous ])
		confirmedAt: aTime.
	equipmentBySlot removeKey: aSlot ifAbsent: [ nil ].
	self deactivateHandheldAt: aSlot.
	self discardEndedRuleGrants: previousGrants.
	^ previous
]

{ #category : 'private - equipment' }
CGGearSet >> updateEquipment: someItems confirmedAt: aTime [
	| current updated |
	aTime ifNotNil: [ self validateConfirmedServerTime: aTime ].
	current := self gadgetCooldowns.
	updated := IdentityDictionary new.
	someItems
		do: [ :item | 
			item item isGadget
				ifTrue: [ updated
						at: item
						put: (current at: item ifAbsent: [ self newGadgetCooldownFor: item ]) ] ].
	gadgetCooldowns := updated.
	deployedGadgets
		ifNotNil: [ deployedGadgets := deployedGadgets
					select: [ :item | updated includesKey: item ] ].
	gadgetDeploymentTimes
		ifNotNil: [ gadgetDeploymentTimes keys
				do: [ :item | (updated includesKey: item) ifFalse: [ gadgetDeploymentTimes removeKey: item ] ] ].
	self updateEquipmentPeriodsFor: someItems confirmedAt: aTime.
	self discardInactiveClassifiedRuleStatesAmong: someItems.
	aTime ifNotNil: [ self applyConfirmedServerTime: aTime ]
]

{ #category : 'private - equipment' }
CGGearSet >> updateEquipmentPeriodsFor: someItems confirmedAt: aTime [
	| previous updated time |
	previous := self equipmentPeriods.
	updated := IdentityDictionary new.
	time := aTime ifNil: [ self confirmedServerTime ].
	someItems
		do: [ :item | 
			updated
				at: item
				put: (previous at: item ifAbsent: [ CGEquipmentPeriod startingAt: time ]) ].
	equipmentPeriods := updated
]

{ #category : 'weapon properties' }
CGGearSet >> usesMagazineFor: aWeapon [
	(aWeapon notNil and: [ aWeapon item isWeapon ])
		ifFalse: [ self error: 'Expected a carried weapon' ].
	self
		gameplayRulesOf: aWeapon
		do: [ :rule :origin | (origin == aWeapon and: [ rule usesMagazine not ]) ifTrue: [ ^ false ] ].
	^ true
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

{ #category : 'validation' }
CGGearSet >> validateArmorKitAction: anEvent [
	| replacement snapshot |
	replacement := self armorKitReplacement.
	anEvent kind == #armorKitUsed
		ifTrue: [ replacement
				ifNotNil: [ self error: 'An equipped ability replaces the armor kit' ].
			^ self ].
	replacement ifNil: [ self error: 'No armor kit replacement is equipped' ].
	(replacement remainingAt: anEvent time) > 0
		ifTrue: [ self error: 'The armor kit replacement is on cooldown' ].
	snapshot := anEvent factAt: #wearerArmor.
	(snapshot notNil and: [ snapshot wearer == anEvent source ])
		ifFalse: [ self error: 'Expected confirmed armor for the ability wearer' ]
]

{ #category : 'private - gameplay' }
CGGearSet >> validateCauseOf: anEvent [
	| cause history |
	cause := anEvent cause.
	anEvent kind == #signatureAmmoPointsGranted
		ifTrue: [ (cause notNil and: [ anEvent isSignatureAmmoPoints ])
				ifFalse: [ self
						error: 'A signature ammo points confirmation needs an issued award and the applied point count' ] ].
	cause ifNil: [ ^ self ].
	history := self recordedGameplayOutcomes.
	(history anySatisfy: [ :entry | entry issuedEffect: cause ])
		ifFalse: [ self error: 'The follow-on cause was not issued by this equipped build' ].
	(cause permitsCombatMode: (self combatModeForEvent: anEvent))
		ifFalse: [ self error: 'The issued effect belongs to another combat mode' ].
	anEvent kind == cause confirmationKind
		ifFalse: [ self error: 'The confirmed action does not match its cause' ].
	(cause target notNil and: [ anEvent confirmationTarget ~~ cause target ])
		ifTrue: [ self error: 'The confirmed action identifies the wrong effect target' ].
	(history anySatisfy: [ :entry | entry event cause == cause ])
		ifTrue: [ self error: 'The follow-on effect has already been confirmed' ]
]

{ #category : 'private - gameplay' }
CGGearSet >> validateConfirmedServerTime: aTime [
	| previous |
	CGGameplayEvent validateTime: aTime.
	previous := self confirmedServerTime.
	(previous notNil and: [ aTime < previous ])
		ifTrue: [ self
				error: 'Confirmed gameplay events and equipment must arrive in server time order' ]
]

{ #category : 'private - progression' }
CGGearSet >> validateConfirmedUse: anEvent [
	(#(armorKitUsed armorKitAbilityUsed) includes: anEvent kind)
		ifTrue: [ self validateArmorKitAction: anEvent ].
	anEvent itemUseAmount ifNil: [ ^ self ].
	(self equippedItems anySatisfy: [ :item | item == anEvent source ])
		ifFalse: [ self error: 'Confirmed use needs the instance to be equipped' ].
	anEvent source type ifNil: [ self error: 'Confirmed use needs an item type' ].
	self playerProgression
		ifNil: [ self error: 'Confirmed use needs the player gear progression' ]
]

{ #category : 'weapon handling' }
CGGearSet >> weaponAimStateFor: anItem [
	| definition |
	(anItem isKindOf: CGItemInstance)
		ifFalse: [ self error: 'Aim requires a carried source item' ].
	definition := anItem weaponHandlingDefinition.
	^ definition
		ifNotNil: [ definition type aimProfile
				ifNotNil: [ :profile | CGWeaponAimState profile: profile ] ]
]

{ #category : 'private - stats' }
CGGearSet >> weaponHandlingStat: aRule base: aRating context: aContext [
	| attribute contributions |
	attribute := aRule attribute.	"Saved weapon definitions and their fittings may refer to different catalog copies."
	contributions := self
			statContributionsFor: attribute
			context: aContext
			matching: [ :other |
				other == attribute
					or: [ other label = attribute label and: [ other unit = attribute unit ] ] ].
	^ aRule valueFrom: aRating contributions: contributions
]
