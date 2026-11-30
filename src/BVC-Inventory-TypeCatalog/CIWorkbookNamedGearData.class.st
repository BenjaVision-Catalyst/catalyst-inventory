Class {
	#name : 'CIWorkbookNamedGearData',
	#superclass : 'Object',
	#category : 'BVC-Inventory-TypeCatalog',
	#package : 'BVC-Inventory-TypeCatalog'
}

{ #category : 'registration' }
CIWorkbookNamedGearData class >> additionalExoticBackpackCoresIn: catalog [
	| attributes |
	attributes := catalog attributeCatalogue.
	^ {CIGearAttributeSlot
			id: 'armorCore'
			role: #core
			choices: {attributes definitionAt: 'gear.core.armor'}
			fixed: nil
			minimum: 16594
			maximum: 170000.
		CIGearAttributeSlot
			id: 'utilityCore'
			role: #core
			choices: {attributes definitionAt: 'gear.core.skillTier'}
			fixed: 1
			minimum: nil
			maximum: nil}
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> basicMinorSlotsIn: catalog [
	^ #('minor1' 'minor2')
		collect: [ :id | 
			CIGearAttributeSlot
				id: id
				role: #minor
				choices: (catalog attributeCatalogue definitionsIn: #gearMinor)
				fixed: nil
				minimum: nil
				maximum: nil ]
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> coreSlotFor: reference in: catalog [
	| attributeData text definition |
	text := reference fieldAt: #core.
	text
		= 'This item can feature any Core Attribute. This item features a third random Attribute instead of having a Gear Mod Slot.'
		ifTrue: [ ^ CIGearAttributeSlot
				id: 'core'
				role: #core
				choices: (catalog attributeCatalogue definitionsIn: #gearCore)
				fixed: nil
				minimum: nil
				maximum: nil ].
	attributeData := #(#('Weapon damage / 1.5% - 15%' 'gear.core.weaponDamage' nil 0.015 0.15) #('Armour / 16,594 - 170.000' 'gear.core.armor' nil 16594 170000) #('Armour / 16,594 - 170,000' 'gear.core.armor' nil 16594 170000) #('>+1< / Skill tier' 'gear.core.skillTier' 1 nil nil) #('15% Weapon Damage' 'gear.core.weaponDamage' 0.15 nil nil))
			detect: [ :spec | spec first = text ]
			ifNone: [ self error: 'Unresolved named gear core: ' , reference name ].
	definition := catalog attributeCatalogue definitionAt: attributeData second.
	^ CIGearAttributeSlot
		id: 'core'
		role: #core
		choices: {definition}
		fixed: attributeData third
		minimum: attributeData fourth
		maximum: attributeData fifth
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerAcostaGoBagIn: catalog [
	| reference attributes rule |
	reference := catalog namedGearReferenceAt: 'Acosta''s Go-Bag'.
	attributes := catalog attributeCatalogue.
	rule := reference gadgetTalentRule.
	self
		registerFixedTalentGear: reference
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.skillDamage'}
					fixed: nil
					minimum: 0.013
					maximum: 0.10.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.skillHaste'}
					fixed: nil
					minimum: 0.06
					maximum: 0.12}
		sockets: {CIItemSocket id: 'gearMod1' interface: #gearMod}
		talentId: 'oneInTheHandTwoInTheBag'
		parameters: rule passiveBonuses
		in: catalog.
	(catalog talentAt: 'oneInTheHandTwoInTheBag') gadgetTalentRule: rule
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerAcostaKneepadsIn: catalog [
	| basic |
	basic := catalog attributeCatalogue definitionsIn: #gearMinor.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Acosta Kneepads')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: (basic
							select: [ :attribute | attribute group beginsWith: 'Offensive' ])
					fixed: nil
					minimum: nil
					maximum: nil.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: (basic
							select: [ :attribute | attribute group beginsWith: 'Defensive' ])
					fixed: nil
					minimum: nil
					maximum: nil}
		sockets: #()
		talentId: 'escapePlan'
		parameters: {#vaultMovementSpeedBonus -> 0.10.
				#vaultBonusSeconds -> 3.
				#stationaryActivationSeconds -> 5.
				#stationaryMovementSpeedBonus -> 0.20.
				#stationaryBonusSeconds -> 5.
				#statusAppliedMovementSpeedBonus -> 0.10.
				#statusAppliedBonusSeconds -> 5.
				#maximumMovementSpeedBonus -> 0.20.
				#stacksWithOtherMovementSpeedSources -> false.
				#statusMovementImpairmentPenaltyReduction -> 0.50} asDictionary
		in: catalog.
	(catalog talentAt: 'escapePlan')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#flatMovementSpeedBonus -> 0.06.
						#statusMovementImpairmentPenaltyReduction -> 0.30} asDictionary
				sources: {'Ubisoft TUY8S3.2 PvP rebalance p. 3'
							-> 'Revised Escape Plan: 6% Movement Speed and 30% status impairment penalty reduction.'}
						asDictionary)
		for: #pvp
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerAdditionalIn: catalog [
	self registerPunchDrunkIn: catalog.
	self registerChillOutIn: catalog.
	#(#('The Courier' 'perfectCreepingDeath') #('Force Multiplier' 'perfectCombinedArms') #('Bulldog' 'perfectComposure') #('Zero F’s' 'perfectUnbreakable') #('Ferocious Calm' 'perfectOverwatch') #('Equalizer' 'perfectObliterate') #('Proxy' 'perfectlyTamperProof') #('Percussive Maintenance' 'perfectTechSupport') #('Hermano' 'perfectOverclock'))
		do: [ :spec | 
			| reference |
			reference := catalog namedGearReferenceAt: spec first.
			self
				registerReference: reference
				minorSlots: (self basicMinorSlotsIn: catalog)
				sockets: #('gearMod1')
				talent: spec second
				in: catalog ].
	self registerFixedMinorGlovesIn: catalog.
	self registerFixedMinorMasksIn: catalog.
	self registerFixedMinorGlovesAndKneesIn: catalog.
	self registerEventKneepadsIn: catalog.
	self registerFixedTalentBackpacksIn: catalog.
	self registerFixedTalentChestsIn: catalog.
	self registerExoticMasksIn: catalog.
	self registerAcostaGoBagIn: catalog.
	self registerBirdieQuickFixPackIn: catalog.
	self registerMementoIn: catalog.
	self registerNinjaBikeMessengerBackpackIn: catalog.
	self registerHarrierPrideIn: catalog.
	self registerCollectorIn: catalog.
	self registerProvocatorIn: catalog.
	self registerBeaconIn: catalog.
	self registerTardigradeArmorSystemIn: catalog.
	self registerRidgewaysPrideIn: catalog.
	self registerBloodyKnucklesIn: catalog.
	self registerBTSUDataglovesIn: catalog.
	self registerExodusGlovesIn: catalog.
	self registerOverdogsIn: catalog.
	self registerRuggedGauntletsIn: catalog.
	self registerSawyersKneepadsIn: catalog.
	self registerAcostaKneepadsIn: catalog.
	self registerBlacklistersIn: catalog.
	self registerNursesKneepadsIn: catalog.
	self registerNinjaBikeMessengerKneepadsIn: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerBTSUDataglovesIn: catalog [
	| reference attributes rule |
	reference := catalog namedGearReferenceAt: 'BTSU Datagloves'.
	attributes := catalog attributeCatalogue.
	rule := reference gadgetTalentRule.
	self
		registerFixedTalentGear: reference
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.skillHaste'}
					fixed: nil
					minimum: 0.06
					maximum: 0.12.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.repairSkills'}
					fixed: nil
					minimum: 0.078
					maximum: 0.20}
		sockets: #()
		talentId: 'transferenceOverclock'
		parameters: {#hiveHastePerUtility -> (rule hiveHasteAtGadgetTier: 1)}
				asDictionary
		in: catalog.
	(catalog talentAt: 'transferenceOverclock') gadgetTalentRule: rule
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerBeaconIn: catalog [
	| attributes |
	attributes := catalog attributeCatalogue.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Beacon')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitChance'}
					fixed: nil
					minimum: 0.012
					maximum: 0.06.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitDamage'}
					fixed: nil
					minimum: 0.06
					maximum: 0.12}
		sockets: {CIItemSocket id: 'gearMod1' interface: #gearMod}
		talentId: 'bond'
		parameters: {#allyRadiusMetres -> 10.
				#allyGroupRecipients -> #wearerAndAllies.
				#allyGroupCriticalHitDamage -> 0.30.
				#allyGroupGadgetEfficiency -> 0.15.
				#allyGroupArmorRegeneration -> 0.02.
				#ownedGadgetRadiusMetres -> 10.
				#gadgetGroupRecipients -> #wearer.
				#gadgetGroupCriticalHitDamage -> 0.15.
				#gadgetGroupGadgetEfficiency -> 0.075.
				#gadgetGroupArmorRegeneration -> 0.01.
				#buffGroupPolicy -> #highestOnly} asDictionary
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerBirdieQuickFixPackIn: catalog [
	| reference attributes rule |
	reference := catalog namedGearReferenceAt: 'Birdie''s Quick Fix Pack'.
	attributes := catalog attributeCatalogue.
	rule := reference gadgetTalentRule.
	self
		registerFixedTalentGear: reference
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.skillHaste'}
					fixed: nil
					minimum: 0.06
					maximum: 0.12.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.repairSkills'}
					fixed: nil
					minimum: 0.078
					maximum: 0.20}
		sockets: {CIItemSocket id: 'gearMod1' interface: #gearMod}
		talentId: 'combatMedic'
		parameters: {#manualReviveSpeedBonus -> rule manualReviveSpeedBonus.
				#weakenedDurationReduction -> rule weakenedDurationReduction.
				#hiveEfficiencyBonus -> rule hiveEfficiencyBonus} asDictionary
		in: catalog.
	(catalog talentAt: 'combatMedic') gadgetTalentRule: rule
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerBlacklistersIn: catalog [
	| attributes |
	attributes := catalog attributeCatalogue.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Blacklisters')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitChance'}
					fixed: nil
					minimum: 0.012
					maximum: 0.06.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitDamage'}
					fixed: nil
					minimum: 0.06
					maximum: 0.12}
		sockets: #()
		talentId: 'ostracize'
		parameters: {#markTrigger -> #enemyShot.
				#maximumActiveMarks -> 1.
				#markDurationSeconds -> 15.
				#clearsOnMarkedEnemyDeath -> true.
				#markedEnemyIncomingDamageAmplification -> 6.0.
				#unmarkedEnemyOutgoingDamageAmplification -> 0.20.
				#clearsAndBlocksMarkWithOneEnemyRemaining -> true} asDictionary
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerBloodyKnucklesIn: catalog [
	| attributes |
	attributes := catalog attributeCatalogue.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Bloody Knuckles')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitChance'}
					fixed: nil
					minimum: 0.012
					maximum: 0.06.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitDamage'}
					fixed: nil
					minimum: 0.06
					maximum: 0.12}
		sockets: #()
		talentId: 'overTheTop'
		parameters: {#activationTriggers -> #(grenadeDamageToEnemy meleeHitOnEnemy).
				#buff -> #seeingRed.
				#totalWeaponDamage -> 0.25.
				#meleeDamage -> 1.0.
				#durationSeconds -> 20.
				#cooldownSeconds -> 60.
				#cooldownStartsOn -> #buffExpired.
				#cooldownEndTriggers -> #(meleeDamageToEnemy grenadeEffectHitOnEnemy)}
				asDictionary
		in: catalog.
	(catalog talentAt: 'overTheTop')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#totalWeaponDamage -> 0.20.
						#meleeDamage -> 0.60.
						#durationSeconds -> 10.
						#cooldownSeconds -> 40.
						#cooldownEndTriggers -> #(meleeHitOnEnemy grenadeEffectHitOnEnemy)}
						asDictionary
				sources: {'Ubisoft TUY8S3.1 PvP breakdown p. 7'
							-> 'Revised Seeing Red: 20% total Weapon Damage, 60% melee damage, ten-second buff and 40-second cooldown. https://ubi.li/xhDwf'}
						asDictionary)
		for: #pvp
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerChillOutIn: catalog [
	| reference layout minor information |
	reference := catalog namedGearReferenceAt: 'Chill Out'.
	minor := CIGearAttributeSlot
			id: 'minor1'
			role: #minor
			choices: (catalog attributeCatalogue definitionsIn: #gearMinor)
			fixed: nil
			minimum: nil
			maximum: nil.
	layout := CIGearGenerationLayout
			slots: {self coreSlotFor: reference in: catalog.
					minor}
			modSockets: {CIItemSocket id: 'gearMod1' interface: #gearMod.
					CIItemSocket id: 'gearMod2' interface: #gearMod}
			evidence: 'Gear Named + Exotics!H4:K4, Attribute Info!E23'.
	information := {#brand -> (reference fieldAt: #brand).
			#description -> (reference fieldAt: #description).
			#acquisition -> (reference fieldAt: #acquisition).
			#flavour -> 'Revenge is a dish best served cold.'.
			#note -> 'Someone who remembers you'.
			#evidence -> 'Gear Named + Exotics!C4:N4'} asDictionary.
	self
		registerTypedLayout: layout
		forReference: reference
		information: information
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerCollectorIn: catalog [
	| attributes |
	attributes := catalog attributeCatalogue.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Collector')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitChance'}
					fixed: nil
					minimum: 0.012
					maximum: 0.06.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitDamage'}
					fixed: nil
					minimum: 0.06
					maximum: 0.12}
		sockets: {CIItemSocket id: 'gearMod1' interface: #gearMod}
		talentId: 'hoarder'
		parameters: {#grenadeCapacityBonus -> 3.
				#grenadeRadiusIncrease -> 0.50.
				#grenadeDamageIncrease -> 0.35.
				#grenadeDamageIncreasePerExtraEnemy -> 0.25.
				#regenerationIntervalSeconds -> 30.
				#regenerationBelowGrenadeCount -> 2} asDictionary
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerEventKneepadsIn: catalog [
	| basic attributes snow turmoil |
	attributes := catalog attributeCatalogue.
	basic := attributes definitionsIn: #gearMinor.
	snow := (1 to: 3)
			collect: [ :index | 
				CIGearAttributeSlot
					id: 'minor' , index asString
					role: #minor
					choices: basic
					fixed: nil
					minimum: nil
					maximum: nil ].
	turmoil := {CIGearAttributeSlot
				id: 'minor1'
				role: #minor
				choices: {attributes definitionAt: 'gear.minor.criticalHitDamage'}
				fixed: 0.12
				minimum: nil
				maximum: nil.
			CIGearAttributeSlot
				id: 'minor2'
				role: #minor
				choices: {attributes definitionAt: 'gear.minor.criticalHitChance'}
				fixed: 0.06
				minimum: nil
				maximum: nil}.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Snow Machine')
		minors: snow
		sockets: #()
		talentId: 'flurry'
		parameters: {#trigger -> #statusEffectApplied.
				#effect -> #snowfall} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Turmoil')
		minors: turmoil
		sockets: #()
		talentId: 'bewildered'
		parameters: {#trigger -> #weaponDamage.
				#redirectFraction -> 0.50.
				#maximumDistanceMetres -> 30.
				#otherEnemyCount -> 1.
				#withoutOtherEnemy -> #normalDamage.
				#excludesArmorPlates -> true} asDictionary
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerExodusGlovesIn: catalog [
	| attributes |
	attributes := catalog attributeCatalogue.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Exodus Gloves')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitChance'}
					fixed: nil
					minimum: 0.012
					maximum: 0.06.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitDamage'}
					fixed: nil
					minimum: 0.06
					maximum: 0.12}
		sockets: #()
		talentId: 'smokeScreen'
		parameters: {#trigger -> #wearerArmorBreak.
				#effect -> #smokeBomb.
				#placement -> #wearerFeet.
				#concealsFrom -> #enemies.
				#concealmentDurationSeconds -> 3.
				#cooldownSeconds -> 40} asDictionary
		in: catalog.
	(catalog talentAt: 'smokeScreen')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#pulseResistance -> 1.
						#concealmentDurationSeconds -> 5.
						#cooldownSeconds -> 35} asDictionary
				sources: {'Ubisoft TUY8S3.1 PvP breakdown p. 8'
							-> 'Revised Smoke Screen: 100% Pulse Resistance and hidden nameplate for five seconds, 35-second cooldown. https://ubi.li/xhDwf'}
						asDictionary)
		for: #pvp
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerExoticMasksIn: catalog [
	| attributes catharsis incomingRepair sockets |
	attributes := catalog attributeCatalogue.
	catharsis := catalog namedGearReferenceAt: 'Catharsis'.
	incomingRepair := attributes
			register: (CIAttributeDefinition
					id: 'gear.exotic.catharsis.incomingRepair'
					label: 'Incoming Repair'
					context: #exoticGearMinor
					group: 'Defensive'
					values: {#standardMaximum
								-> (CIAttributeValue
										status: #documented
										raw: '20%'
										magnitude: 0.20
										unit: #fraction
										evidence: (catharsis evidenceForField: #minor1))} asDictionary
					notes: #()).
	sockets := {CIItemSocket id: 'gearMod1' interface: #gearMod}.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Vile')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.statusEffects'}
					fixed: nil
					minimum: 0.05
					maximum: 0.10.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.hazardProtection'}
					fixed: nil
					minimum: 0.05
					maximum: 0.10}
		sockets: sockets
		talentId: 'toxicDelivery'
		parameters: {#trigger -> #statusEffectApplied.
				#durationSeconds -> 10.
				#damageBasis -> #concussionGrenade.
				#totalDamageFraction -> 0.50.
				#scalesWithStatusEffects -> true} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: catharsis
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {incomingRepair}
					fixed: nil
					minimum: 0.078
					maximum: 0.20.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.armorRegeneration'}
					fixed: nil
					minimum: 1689
					maximum: 4925}
		sockets: sockets
		talentId: 'viciousCycle'
		parameters: {#trigger -> #damageTaken.
				#maximumStacks -> 30.
				#weaponDamagePerStack -> 0.015.
				#purgeTrigger -> #damageTakenAtMaximumStacks.
				#purgesStacks -> true.
				#purgesStatusEffects -> true.
				#healingCloudMaxArmorFraction -> 0.05.
				#healingCloudDurationSeconds -> 10.
				#healingCloudRecipients -> #alliesInCloud} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Coyote’s Mask')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitChance'}
					fixed: nil
					minimum: 0.012
					maximum: 0.06.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitDamage'}
					fixed: nil
					minimum: 0.06
					maximum: 0.12}
		sockets: sockets
		talentId: 'packInstincts'
		parameters: {#distanceBasis -> #lastEnemyHit.
				#recipients -> #wearerAndAllAllies.
				#closeDistanceMetres -> #(0 15).
				#closeCriticalHitDamage -> 0.25.
				#midDistanceMetres -> #(15 25).
				#midCriticalHitChance -> 0.10.
				#midCriticalHitDamage -> 0.10.
				#farDistanceMetres -> 25.
				#farCriticalHitChance -> 0.25} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Catalyst')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.hazardProtection'}
					fixed: nil
					minimum: 0.05
					maximum: 0.10.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.statusEffects'}
					fixed: nil
					minimum: 0.05
					maximum: 0.10}
		sockets: sockets
		talentId: 'chemicalAgent'
		parameters: {#eligibleStatuses
					-> #(burn bleed shock emp disrupt poison blind disorient).
				#maximumStacks -> 12.
				#weaponDamagePerStack -> 0.02.
				#statusEffectsPerStack -> 0.02.
				#enemyRadiusMetres -> 25.
				#stacksPerEnemyPerSecond -> 1.
				#stacksWhileAffectedPerSecond -> 2.
				#decayDelaySeconds -> 5.
				#decayStacksPerSecond -> 1.
				#reactantTrigger -> #statusAffectedEnemyKilledAtMaximumStacks.
				#reactantDurationSeconds -> 5.
				#reactantBonusArmor -> 0.25.
				#reactantReloadSpeed -> 0.20.
				#maintainsAimDownSightsWhileBurning -> true} asDictionary
		in: catalog.
	(catalog talentAt: 'chemicalAgent')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#weaponDamagePerStack -> 0.012.
						#statusEffectsPerStack -> 0.008.
						#reactantBonusArmor -> 0.20.
						#reactantReloadSpeed -> 0.20.
						#reactantDurationSeconds -> 4} asDictionary
				sources: {'Ubisoft TUY8S3.1 PvP breakdown pp. 7–8'
							-> 'Revised Catalysis and Reactant values. https://ubi.li/xhDwf'}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Tinkerer')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitChance'}
					fixed: nil
					minimum: 0.012
					maximum: 0.06.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitDamage'}
					fixed: nil
					minimum: 0.06
					maximum: 0.12}
		sockets: sockets
		talentId: 'abridged'
		parameters: {#sourceWeaponSlot -> #secondary.
				#recipientWeaponSlot -> #primary.
				#requiresMatchingWeaponType -> true.
				#excludedWeaponKinds -> #(exotic named).
				#excludesWeaponSwapTalents -> true} asDictionary
		in: catalog.
	self registerInvestorIn: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerFixedMinorGear: reference attribute: attribute value: amount sockets: sockets in: catalog [
	| fixedMinor remainingMinor layout information choices |
	fixedMinor := CIGearAttributeSlot
			id: 'minor1'
			role: #minor
			choices: {attribute}
			fixed: amount
			minimum: nil
			maximum: nil.
	choices := catalog attributeCatalogue definitionsIn: #gearMinor.
	(reference fieldAt: #minor2) = 'Any Basic'
		ifFalse: [ choices := choices reject: [ :each | each id = attribute id ] ].
	remainingMinor := CIGearAttributeSlot
			id: 'minor2'
			role: #minor
			choices: choices
			fixed: nil
			minimum: nil
			maximum: nil.
	layout := CIGearGenerationLayout
			slots: {self coreSlotFor: reference in: catalog.
					fixedMinor.
					remainingMinor}
			modSockets: sockets
			evidence: (', '
					join: (#(core minor1 minor2 minor3)
							collect: [ :field | reference evidenceForField: field ])
							, (sockets ifEmpty: [ '' ] ifNotEmpty: [ ', Attribute Info!A66' ])).
	information := Dictionary new.
	#(brand description acquisition flavour)
		do: [ :field | 
			(reference fieldAt: field)
				ifNotNil: [ :value | information at: field put: value ] ].
	self
		registerTypedLayout: layout
		forReference: reference
		information: information
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerFixedMinorGlovesAndKneesIn: catalog [
	self
		registerNamedFixedMinorSpecs: #(#('Contractor’s Gloves' 'gear.named.contractorsGloves.damageToArmor' 'Damage to Armor' 'Offensive' '8%' 0.08) #('Motherly Love' 'gear.named.motherlyLove.gadgetHealth' 'Gadget Health' 'Utility' '25%' 0.25) #('Fox’s Prayer' 'gear.named.foxsPrayer.damageToTargetsOutOfCover' 'Damage to Targets Out of Cover' 'Offensive' '8%' 0.08) #('Emperor’s Guard' 'gear.named.emperorsGuard.armorRegenerationPercent' 'Armor Regeneration' 'Defensive' '1%' 0.01) #('Cloak' 'gear.named.cloak.reducedThreat' 'Reduced Threat' 'Defensive' '50%' 0.50))
		sockets: #()
		in: catalog.
	self
		registerFixedMinorGear: (catalog namedGearReferenceAt: 'Grease')
		attribute: (catalog attributeCatalogue
				definitionAt: 'gear.minor.statusEffects')
		value: 0.16
		sockets: #()
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerFixedMinorGlovesIn: catalog [
	| attributes deathgrips armorOnKill |
	attributes := catalog attributeCatalogue.
	self
		registerFixedMinorGear: (catalog namedGearReferenceAt: 'Eagles Grasp')
		attribute: (attributes definitionAt: 'gear.minor.weaponHandling')
		value: 0.15
		sockets: #()
		in: catalog.
	self
		registerFixedMinorGear: (catalog namedGearReferenceAt: 'Firm Handshake')
		attribute: (attributes definitionAt: 'gear.minor.statusEffects')
		value: 0.16
		sockets: #()
		in: catalog.
	deathgrips := catalog namedGearReferenceAt: 'Deathgrips'.
	armorOnKill := CIAttributeValue
			status: #documented
			raw: '10%'
			magnitude: 0.10
			unit: #fraction
			evidence: (deathgrips evidenceForField: #minor1).
	self
		registerFixedMinorGear: deathgrips
		attribute: (attributes
				register: (CIAttributeDefinition
						id: 'gear.named.deathgrips.armorOnKill'
						label: 'Armor on Kill'
						context: #namedGearMinor
						group: 'Defensive'
						values: {#standardMaximum -> armorOnKill} asDictionary
						notes: #()))
		value: armorOnKill magnitude
		sockets: #()
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerFixedMinorMasksIn: catalog [
	self
		registerNamedFixedMinorSpecs: #(#('Nightwatcher' 'gear.named.nightwatcher.scannerPulseHaste' 'Scanner Pulse Haste' 'Utility' '100%' 1) #('Visionario' 'gear.named.visionario.optimalRange' 'Optimal Range' 'Offensive' '50%' 0.50) #('The Hollow Man' 'gear.named.theHollowMan.damageToHealth' 'Damage to Health' 'Offensive' '14%' 0.14))
		sockets: {CIItemSocket id: 'gearMod1' interface: #gearMod}
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerFixedTalentBackpacksIn: catalog [
	| minors sockets |
	minors := self basicMinorSlotsIn: catalog.
	sockets := {CIItemSocket id: 'gearMod1' interface: #gearMod}.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Liquid Engineer')
		minors: minors
		sockets: sockets
		talentId: 'perfectBloodsucker'
		parameters: {#trigger -> #enemyKill.
				#bonusArmorPerStack -> 0.12.
				#durationSeconds -> 10.
				#maximumStacks -> 10.
				#refreshesStackDuration -> true} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectBloodsucker')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#bonusArmorPerStack -> 0.25.
						#maximumStacks -> 2} asDictionary
				sources: {'Ubisoft TUY8S3.1 PvP breakdown p. 4'
							-> 'New PvP Changes: 15% standard and 25% Perfect Bonus Armor per stack for ten seconds, maximum two stacks. https://ubi.li/xhDwf'}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Backbone')
		minors: minors
		sockets: sockets
		talentId: 'perfectlyUnstoppableForce'
		parameters: {#trigger -> #enemyKill.
				#totalWeaponDamagePerStack -> 0.07.
				#durationSeconds -> 15.
				#maximumStacks -> 5.
				#stacksPerGrenadeKill -> 2} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectlyUnstoppableForce')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#totalWeaponDamagePerStack -> 0.18.
						#durationSeconds -> 10.
						#maximumStacks -> 2} asDictionary
				sources: {'Ubisoft TUY8S3.2 PvP rebalance p. 5'
							-> 'Revised Perfect profile: 18% per stack for 10 seconds, two stacks. Grenade kills add two stacks.'}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog
				namedGearReferenceAt: 'Anarchist''s Cookbook')
		minors: minors
		sockets: sockets
		talentId: 'perfectlyWicked'
		parameters: {#trigger -> #statusEffectApplied.
				#totalWeaponDamage -> 0.18.
				#durationSeconds -> 27} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Strategic Alignment')
		minors: minors
		sockets: sockets
		talentId: 'perfectShockAndAwe'
		parameters: {#trigger -> #statusEffectAppliedToEnemy.
				#totalGadgetDamage -> 0.20.
				#totalGadgetRepair -> 0.20.
				#durationSeconds -> 27} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectShockAndAwe')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#durationSeconds -> 20.
						#totalGadgetDamage -> 0.12.
						#totalGadgetRepair -> 0.12} asDictionary
				sources: {'Ubisoft TUY8S3.1 PvP breakdown p. 4'
							-> 'New PvP Changes: 8% for 15 seconds standard and 12% for 20 seconds Perfect. https://ubi.li/xhDwf'}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Lavoisier')
		minors: minors
		sockets: sockets
		talentId: 'perfectGalvanize'
		parameters: {#trigger -> #statusEffectAppliedToEnemy.
				#eligibleStatuses -> #(blind ensnare confuse shock).
				#bonusArmorFractionOfWearerArmor -> 0.50.
				#includesWearer -> true.
				#allyRadiusFromEnemyMetres -> 30.
				#durationSeconds -> 10} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectGalvanize')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#bonusArmorFractionOfWearerArmor -> 0.30.
						#allyRadiusFromEnemyMetres -> 14.
						#durationSeconds -> 3.
						#cooldownSeconds -> 3} asDictionary
				sources: {'Gear Talents!H43'
							-> ((catalog talentReferenceAt: 'Gear Talents!D43') fieldAt: #pvpModifier).
						'Ubisoft TUY8S3.2 PvP rebalance p. 5'
							-> 'Revised profile: 25% standard within 8m and 30% Perfect within 14m, for three seconds with a three-second cooldown.'}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Matador')
		minors: minors
		sockets: sockets
		talentId: 'perfectAdrenalineRush'
		parameters: {#trigger -> #enemyProximity.
				#radiusMetres -> 10.
				#bonusArmorPerStack -> 0.23.
				#durationSeconds -> 5.
				#maximumStacks -> 3.
				#cooldownSeconds -> 5} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectAdrenalineRush')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#bonusArmorPerStack -> 0.10.
						#durationSeconds -> 4.
						#maximumStacks -> 2.
						#cooldownSeconds -> 4} asDictionary
				sources: {'Gear Talents!H42'
							-> ((catalog talentReferenceAt: 'Gear Talents!D42') fieldAt: #pvpModifier).
						'Ubisoft TUY8S3.1 PvP breakdown p. 4'
							-> 'New PvP Changes: standard 8 metres and 6%, Perfect 10 metres and 10%. Four-second duration and cooldown, two stacks. https://ubi.li/xhDwf'}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'The Gift')
		minors: minors
		sockets: sockets
		talentId: 'perfectVigilance'
		parameters: {#totalWeaponDamage -> 0.25.
				#suppressionTrigger -> #damageTaken.
				#suppressionSeconds -> 3} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Vigil')
		minors: minors
		sockets: sockets
		talentId: 'perfectVersatile'
		parameters: {#trigger -> #primarySecondarySwap.
				#requiresDifferentWeapons -> true.
				#durationSeconds -> 10.
				#cooldownPerWeaponTypeSeconds -> 5.
				#closeWeaponClasses -> #(shotgun smg).
				#closeDistanceMetres -> 15.
				#closeAmplification -> 0.45.
				#farWeaponClasses -> #(rifle marksmanRifle).
				#farDistanceMetres -> 25.
				#farAmplification -> 0.45.
				#midWeaponClasses -> #(lmg assaultRifle).
				#midDistanceMetres -> #(15 25).
				#midAmplification -> 0.20} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Devil''s Due')
		minors: minors
		sockets: sockets
		talentId: 'perfectClutch'
		parameters: {#repairTrigger -> #criticalHit.
				#armorFractionBelow -> 0.20.
				#missingArmorRepairFraction -> 0.025.
				#minimumArmorFraction -> 0.
				#durationTrigger -> #kill.
				#baseDurationSeconds -> 4.
				#secondsPerRedCore -> 1.
				#maximumDurationSeconds -> 10} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectClutch')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#armorFractionBelow -> 0.25.
						#missingArmorRepairFraction -> 0.04.
						#baseDurationSeconds -> 6.
						#secondsPerRedCore -> 0.
						#maximumDurationSeconds -> 6} asDictionary
				sources: {'Ubisoft TUY8S3.1 PvP breakdown p. 4'
							-> 'New PvP Changes: below 15% standard or 25% Perfect, critical hits repair 4% of missing armor. Post-kill windows are 8 and 6 seconds. https://ubi.li/xhDwf'}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Battery Pack')
		minors: minors
		sockets: sockets
		talentId: 'perfectlyCalculated'
		parameters: Dictionary new
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'The Setup')
		minors: minors
		sockets: sockets
		talentId: 'perfectlyOpportunistic'
		parameters: {#trigger -> #weaponHit.
				#weaponClasses -> #(shotgun marksmanRifle).
				#damageTakenAmplification -> 0.15.
				#allDamageSources -> true.
				#durationSeconds -> 5} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Axel')
		minors: minors
		sockets: sockets
		talentId: 'perfectEnergize'
		parameters: {#trigger -> #armorKitUsed.
				#gadgetTierIncrease -> 1.
				#durationSeconds -> 15.
				#overchargeAtTier -> 6.
				#cooldownSeconds -> 30} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Cap''n')
		minors: minors
		sockets: sockets
		talentId: 'perfectLeadership'
		parameters: {#trigger -> #coverToCover.
				#bonusArmorFractionOfWearerArmor -> 0.20.
				#includesWearer -> true.
				#includesAllAllies -> true.
				#durationSeconds -> 10.
				#enemyRadiusAtDestinationMetres -> 10.
				#nearEnemyMultiplier -> 3.
				#cooldownSeconds -> 10} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Momma Badger')
		minors: minors
		sockets: sockets
		talentId: 'perfectSafeguard'
		parameters: {#condition -> #fullArmor.
				#totalGadgetRepairIncrease -> 1.60} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Festive Delivery')
		minors: minors
		sockets: sockets
		talentId: 'fireworksShow'
		parameters: {#replacesGrenade -> #concussionGrenade.
				#replacementGrenade -> #festiveGrenade.
				#trigger -> #festiveGrenadeEnemyHit.
				#otherEnemyCount -> 2.
				#radiusMetres -> 20.
				#pvpRadiusMetres -> 10.
				#pvpDamageFraction -> 0.15} asDictionary
		in: catalog.
	(catalog talentAt: 'fireworksShow')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#radiusMetres -> 10.
						#explosionDamageFraction -> 0.15} asDictionary
				sources: {'Gear Named + Exotics!G27'
							-> 'PvP radius ten metres and 15% explosion damage.'} asDictionary)
		for: #pvp
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerFixedTalentChestsIn: catalog [
	| minors sockets |
	minors := self basicMinorSlotsIn: catalog.
	sockets := {CIItemSocket id: 'gearMod1' interface: #gearMod}.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Henri')
		minors: minors
		sockets: sockets
		talentId: 'perfectCompanion'
		parameters: {#condition -> #allyOrGadgetProximity.
				#radiusMetres -> 10.
				#totalWeaponDamage -> 0.20} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Hunter-Killer')
		minors: minors
		sockets: sockets
		talentId: 'perfectIntimidate'
		parameters: {#condition -> #hasBonusArmor.
				#stacksPerSecond -> 3.
				#maximumStacks -> 10.
				#weaponDamageAmplificationPerStack -> 0.04.
				#enemyRadiusMetres -> 10.
				#clearStacksOnBonusArmorLoss -> true} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectIntimidate')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#weaponDamageAmplificationPerStack -> 0.02.
						#maximumStacks -> 12} asDictionary
				sources: {'Gear Talents!K8'
							-> ((catalog talentReferenceAt: 'Gear Talents!D8') fieldAt: #dzPvpDescription)}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Everyday Carrier')
		minors: minors
		sockets: sockets
		talentId: 'perfectlyEfficient'
		parameters: {#trigger -> #armorKitUsed.
				#kitRetentionChance -> 0.75.
				#specializationArmorKitBonusIncrease -> 1.0.
				#armingSeconds -> 10} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectlyEfficient')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#armingSeconds -> 14.
						#kitRetentionChance -> 0.50.
						#specializationArmorKitBonusIncrease -> 0.40} asDictionary
				sources: {'Gear Talents!H18'
							-> ((catalog talentReferenceAt: 'Gear Talents!D18') fieldAt: #pvpModifier).
						'Gear Talents!K18'
							-> ((catalog talentReferenceAt: 'Gear Talents!D18') fieldAt: #dzPvpDescription)}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Chainkiller')
		minors: minors
		sockets: sockets
		talentId: 'perfectHeadhunter'
		parameters: {#trigger -> #headshotKill.
				#appliesTo -> #nextWeaponHit.
				#windowSeconds -> 30.
				#killingBlowDamageMultiplier -> 1.50.
				#weaponDamageCapMultiplier -> 8.
				#highHeadshotDamageThreshold -> 1.50.
				#highHeadshotWeaponDamageCapMultiplier -> 12.50} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectHeadhunter')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#windowSeconds -> 8.
						#killingBlowDamageMultiplier -> 0.50.
						#weaponDamageCapMultiplier -> 3.
						#highHeadshotWeaponDamageCapMultiplier -> 4.5} asDictionary
				sources: {'Gear Talents!K9'
							-> ((catalog talentReferenceAt: 'Gear Talents!D9') fieldAt: #dzPvpDescription)}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Pointman')
		minors: minors
		sockets: sockets
		talentId: 'perfectVanguard'
		parameters: {#trigger -> #shieldDeployed.
				#shieldInvulnerabilitySeconds -> 5.
				#bonusArmorFractionOfWearerArmor -> 0.50.
				#recipients -> #allOtherAllies.
				#bonusArmorDurationSeconds -> 20.
				#cooldownSeconds -> 25} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectVanguard')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#shieldInvulnerabilitySeconds -> 3.
						#bonusArmorFractionOfWearerArmor -> 0.40.
						#bonusArmorDurationSeconds -> 5.
						#cooldownSeconds -> 30} asDictionary
				sources: {'Gear Talents!K15'
							-> ((catalog talentReferenceAt: 'Gear Talents!D15') fieldAt: #dzPvpDescription)}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Vedmedytsya Vest')
		minors: minors
		sockets: sockets
		talentId: 'perfectBraced'
		parameters: {#condition -> #inCover.
				#weaponHandlingIncrease -> 0.50} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'The Sacrifice')
		minors: minors
		sockets: sockets
		talentId: 'perfectGlassCannon'
		parameters: {#allDamageDealtAmplification -> 0.30.
				#allDamageTakenAmplification -> 0.60} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Door-Kicker’s Knock')
		minors: minors
		sockets: sockets
		talentId: 'perfectSpark'
		parameters: {#trigger -> #enemyDamagedByGadget.
				#totalWeaponDamage -> 0.18.
				#durationSeconds -> 20} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectSpark')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#totalWeaponDamage -> 0.18.
						#durationSeconds -> 12} asDictionary
				sources: {'Gear Talents!K6'
							-> ((catalog talentReferenceAt: 'Gear Talents!D6') fieldAt: #dzPvpDescription)}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Caesar''s Guard')
		minors: minors
		sockets: sockets
		talentId: 'perfectlySkilled'
		parameters: Dictionary new
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Closer')
		minors: minors
		sockets: sockets
		talentId: 'perfectSpotter'
		parameters: {#targetCondition -> #pulsed.
				#totalWeaponDamageAmplification -> 0.20.
				#totalGadgetDamageAmplification -> 0.20} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Cherished')
		minors: minors
		sockets: sockets
		talentId: 'perfectTrauma'
		parameters: {#headHitStatus -> #blind.
				#headHitCooldownSeconds -> 20.
				#chestHitStatus -> #bleed.
				#chestHitCooldownSeconds -> 20} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectTrauma')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#headHitCooldownSeconds -> 25.
						#chestHitCooldownSeconds -> 25} asDictionary
				sources: {'Gear Talents!K23'
							-> ((catalog talentReferenceAt: 'Gear Talents!D23') fieldAt: #dzPvpDescription)}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Carpenter')
		minors: minors
		sockets: sockets
		talentId: 'perfectlyMadBomber'
		parameters: {#grenadeRadiusIncrease -> 0.75.
				#refundOnGrenadeKill -> true.
				#cookInput -> #holdFire.
				#bonusArmorWhileAimingGrenade -> 0.15} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectlyMadBomber')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: Dictionary new
				sources: {'Gear Talents!K19'
							-> ((catalog talentReferenceAt: 'Gear Talents!D19') fieldAt: #dzPvpDescription)}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Bober')
		minors: minors
		sockets: sockets
		talentId: 'perfectEntrench'
		parameters: {#trigger -> #headshotFromCover.
				#armorFractionBelow -> 0.30.
				#armorRepairFraction -> 0.30.
				#cooldownSeconds -> 2} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectEntrench')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#armorFractionBelow -> 0.40.
						#armorRepairFraction -> 0.40.
						#cooldownSeconds -> 5} asDictionary
				sources: {'Gear Talents!K17'
							-> ((catalog talentReferenceAt: 'Gear Talents!D17') fieldAt: #dzPvpDescription)}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Pristine Example')
		minors: minors
		sockets: sockets
		talentId: 'perfectFocus'
		parameters: {#condition -> #aimingThroughScope.
				#minimumMagnification -> 8.
				#totalWeaponDamagePerSecond -> 0.06.
				#maximumTotalWeaponDamageBonus -> 0.60} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectFocus')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#totalWeaponDamagePerSecond -> 0.10} asDictionary
				sources: {'Gear Talents!K5'
							-> ((catalog talentReferenceAt: 'Gear Talents!D5') fieldAt: #dzPvpDescription)}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Sleight')
		minors: minors
		sockets: sockets
		talentId: 'perfectProtectedReload'
		parameters: {#condition -> #wearerReloading.
				#selfBonusArmorFraction -> 0.40.
				#allyCondition -> #otherAllyReloading.
				#allyBonusArmorFractionRange -> #(0 0.30).
				#allyBonusArmorBasis -> #wearerArmor.
				#allyBonusArmorScalingCore -> #armor} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectProtectedReload')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#selfBonusArmorFraction -> 0.15.
						#allyBonusArmorFractionRange -> #(0 0.12)} asDictionary
				sources: {'Gear Talents!H16'
							-> ((catalog talentReferenceAt: 'Gear Talents!D16') fieldAt: #pvpModifier).
						'Gear Talents!K16'
							-> ((catalog talentReferenceAt: 'Gear Talents!D16') fieldAt: #dzPvpDescription).
						'Ubisoft TUY8S3.1 PvP breakdown p. 4'
							-> '15% self, 0-12% ally based on Armor cores. https://ubi.li/xhDwf'}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Combustor')
		minors: minors
		sockets: sockets
		talentId: 'perfectlyExplosiveDelivery'
		parameters: {#trigger -> #thrownGadgetLanded.
				#initialDelaySeconds -> 1.5.
				#repeatSeconds -> 5.
				#radiusMetres -> 5.
				#damageBasis -> #concussionGrenade.
				#damageFractionRange -> #(0.25 1.0).
				#damageScalesWithUtility -> true.
				#eligibleGadgets
					-> #(remotePulse allTurrets allHives explosiveSeeker clusterSeeker menderSeeker decoy allTraps)}
				asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Impetus')
		minors: minors
		sockets: sockets
		talentId: 'perfectKineticMomentum'
		parameters: {#requiresCombat -> true.
				#gadgetCondition -> #activeOrOffCooldown.
				#totalGadgetDamagePerStack -> 0.015.
				#totalGadgetRepairPerStack -> 0.02.
				#maximumStacksPerGadget -> 18.
				#clearStacksOnCooldown -> true} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectlyExplosiveDelivery')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#initialDelaySeconds -> 2.5.
						#repeatSeconds -> 8.
						#radiusMetres -> 3.
						#damageFractionRange -> #(0.20 0.80)} asDictionary
				sources: {'Gear Talents!K2'
							-> ((catalog talentReferenceAt: 'Gear Talents!D2') fieldAt: #dzPvpDescription)}
						asDictionary)
		for: #pvp.
	(catalog talentAt: 'perfectKineticMomentum')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#totalGadgetDamagePerStack -> 0.008.
						#totalGadgetRepairPerStack -> 0.025} asDictionary
				sources: {'Gear Talents!K3'
							-> ((catalog talentReferenceAt: 'Gear Talents!D3') fieldAt: #dzPvpDescription)}
						asDictionary)
		for: #pvp.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Robin')
		minors: minors
		sockets: sockets
		talentId: 'perfectGunslinger'
		parameters: {#trigger -> #weaponSwap.
				#totalWeaponDamage -> 0.28.
				#durationSeconds -> 5.
				#suppressionTrigger -> #weaponSwapWhileActive.
				#suppressionSeconds -> 5} asDictionary
		in: catalog.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Benefactor')
		minors: minors
		sockets: sockets
		talentId: 'perfectEmpathicResolve'
		parameters: {#trigger -> #repair.
				#affectedDamage -> #(totalWeaponDamage totalGadgetDamage).
				#allyDamageBonusRange -> #(0.03 0.20).
				#selfDamageBonusRange -> #(0.01 0.15).
				#scalesWithUtility -> true.
				#durationSeconds -> 10} asDictionary
		in: catalog.
	(catalog talentAt: 'perfectGunslinger')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#totalWeaponDamage -> 0.20.
						#durationSeconds -> 4.
						#suppressionSeconds -> 4} asDictionary
				sources: {'Gear Talents!K4'
							-> ((catalog talentReferenceAt: 'Gear Talents!D4') fieldAt: #dzPvpDescription)}
						asDictionary)
		for: #pvp.
	(catalog talentAt: 'perfectEmpathicResolve')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#allyDamageBonusRange -> #(0.03 0.15).
						#selfDamageBonusRange -> #(0.01 0.10).
						#durationSeconds -> 7} asDictionary
				sources: {'Gear Talents!K10'
							-> ((catalog talentReferenceAt: 'Gear Talents!D10') fieldAt: #dzPvpDescription)}
						asDictionary)
		for: #pvp
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerFixedTalentGear: reference minors: minors sockets: sockets talentId: talentId parameters: parameters in: catalog [
	| layout information type talent |
	layout := CIGearGenerationLayout
			slots: {self coreSlotFor: reference in: catalog} , minors
			modSockets: sockets
			evidence: (', '
					join: (#(talent description core minor1 minor2 minor3)
							collect: [ :field | reference evidenceForField: field ])).
	information := Dictionary new.
	#(brand description acquisition flavour release)
		do: [ :field | 
			(reference fieldAt: field)
				ifNotNil: [ :value | information at: field put: value ] ].
	type := self
			registerTypedLayout: layout
			forReference: reference
			information: information
			in: catalog.
	talent := catalog
			talentAt: talentId
			ifAbsent: [ catalog
					registerTalent: (CIItemTalent
							id: talentId
							name: (reference fieldAt: #talent)
							eligibility: type talentEligibility
							parameters: parameters
							comment: (reference fieldAt: #description)) ].
	type fixedTalent: talent.
	catalog talentPool: {talent id} for: type id
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerHarrierPrideIn: catalog [
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Harrier Pride')
		minors: (self additionalExoticBackpackCoresIn: catalog)
		sockets: {CIItemSocket id: 'gearMod1' interface: #gearMod}
		talentId: 'harrierPride'
		parameters: {#redStackTriggers -> #(enemyKill enemyHit).
				#enemyHitsForRedStack -> 3.
				#hitsTakenForBlueStack -> 3.
				#weaponDamagePerRedStack -> 0.005.
				#damageResistancePerBlueStack -> 0.005.
				#combinedStackThreshold -> 80.
				#thresholdDamageResistancePerRedStack -> 0.005.
				#thresholdWeaponDamagePerBlueStack -> 0.005.
				#thresholdBonusEndsAt -> #nextStackThresholdReached} asDictionary
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerInvestorIn: catalog [
	| eligible minors |
	eligible := (catalog attributeCatalogue definitionsIn: #gearMinor)
			reject: [ :attribute | 
				#('gear.minor.headshotDamage' 'gear.minor.health' 'gear.minor.repairSkills')
					includes: attribute id ].
	minors := #('minor1' 'minor2' 'minor3')
			collect: [ :id | 
				CIGearAttributeSlot
					id: id
					role: #minor
					choices: eligible
					fixed: nil
					minimum: nil
					maximum: nil ].
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Investor')
		minors: minors
		sockets: #()
		talentId: 'slotted'
		parameters: {#appliesPer -> #nonCoreAttribute.
				#redCriticalHitDamage -> 0.10.
				#yellowGadgetEfficiency -> 0.05.
				#blueArmorRegeneration -> 0.01} asDictionary
		in: catalog.
	(catalog talentAt: 'slotted')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#blueArmorRegeneration -> 0.005} asDictionary
				sources: {'Gear Named + Exotics!G78' -> 'PvP Only: 0.5% Armor Regen'}
						asDictionary)
		for: #pvp
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerMementoIn: catalog [
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Memento')
		minors: (self additionalExoticBackpackCoresIn: catalog)
		sockets: {CIItemSocket id: 'gearMod1' interface: #gearMod}
		talentId: 'killConfirmed'
		parameters: {#trophyDropTrigger -> #enemyKill.
				#buffTrigger -> #trophyCollected.
				#shortBuffDurationSeconds -> 10.
				#shortBuffWeaponDamagePerRedCore -> 0.05.
				#shortBuffBonusArmorPerBlueCore -> 0.10.
				#shortBuffGadgetEfficiencyPerYellowCore -> 0.05.
				#longBuffDurationSeconds -> 300.
				#longBuffMaximumStacks -> 30.
				#longBuffWeaponDamagePerStack -> 0.01.
				#longBuffGadgetEfficiencyPerStack -> 0.01.
				#longBuffArmorRegenerationPerStack -> 0.001} asDictionary
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerNamedFixedMinorSpecs: specs sockets: sockets in: catalog [
	specs
		do: [ :spec | 
			| reference value attribute |
			reference := catalog namedGearReferenceAt: spec first.
			value := CIAttributeValue
					status: #documented
					raw: spec fifth
					magnitude: spec sixth
					unit: #fraction
					evidence: (reference evidenceForField: #minor1).
			attribute := catalog attributeCatalogue
					register: (CIAttributeDefinition
							id: spec second
							label: spec third
							context: #namedGearMinor
							group: spec fourth
							values: {#standardMaximum -> value} asDictionary
							notes: #()).
			self
				registerFixedMinorGear: reference
				attribute: attribute
				value: value magnitude
				sockets: sockets
				in: catalog ]
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerNinjaBikeMessengerBackpackIn: catalog [
	self
		registerFixedTalentGear: (catalog
				namedGearReferenceAt: 'NinjaBike Messenger Backpack')
		minors: (self additionalExoticBackpackCoresIn: catalog)
		sockets: {CIItemSocket id: 'gearMod1' interface: #gearMod}
		talentId: 'resourceful'
		parameters: {#eligibleSetKinds -> #(gearSet brandSet).
				#requiresEquippedSetItem -> true.
				#setRequirementContribution -> 1.
				#supportsMultipleSetsSimultaneously -> true} asDictionary
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerNinjaBikeMessengerKneepadsIn: catalog [
	| attributes |
	attributes := catalog attributeCatalogue.
	self
		registerFixedTalentGear: (catalog
				namedGearReferenceAt: 'NinjaBike Messenger Kneepads')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitChance'}
					fixed: nil
					minimum: 0.012
					maximum: 0.06.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitDamage'}
					fixed: nil
					minimum: 0.06
					maximum: 0.12}
		sockets: #()
		talentId: 'parkour'
		parameters: {#triggers -> #(coverToCover vault).
				#reloadWeapon -> #drawnWeapon.
				#bonusArmor -> 0.25.
				#durationSeconds -> 5} asDictionary
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerNursesKneepadsIn: catalog [
	| attributes |
	attributes := catalog attributeCatalogue.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Nurse''s Kneepads')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitChance'}
					fixed: nil
					minimum: 0.012
					maximum: 0.06.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitDamage'}
					fixed: nil
					minimum: 0.06
					maximum: 0.12}
		sockets: #()
		talentId: 'impervious'
		parameters: {#wearerReceivesBonus -> true.
				#allyRadiusMetres -> 10.
				#hazardProtectionBonus -> 0.40} asDictionary
		in: catalog.
	(catalog talentAt: 'impervious')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#allyRadiusMetres -> 30} asDictionary
				sources: {'Ubisoft TUY8S3.1 PvP breakdown p. 6'
							-> 'Revised Impervious: 40% Hazard Protection within 30 metres. https://ubi.li/xhDwf'}
						asDictionary)
		for: #pvp
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerOverdogsIn: catalog [
	| attributes |
	attributes := catalog attributeCatalogue.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Overdogs')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitChance'}
					fixed: nil
					minimum: 0.012
					maximum: 0.06.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitDamage'}
					fixed: nil
					minimum: 0.06
					maximum: 0.12}
		sockets: #()
		talentId: 'weakestLink'
		parameters: {#weaponDamageAmplification -> 0.30.
				#targetSelection -> #lowestRankAmongEnemiesInCombat.
				#tiersFromLowestToHighest -> #(3 2 1).
				#tier1EnemyRoles
					-> #(hunter rogue leader tank shield heavyWeapons rpg medic controller warhound marauder).
				#tier2EnemyRoles
					-> #(support engineer bodyguard immobilizer bomber miniTank droneOperator).
				#tier3Fallback -> #otherEnemyOrGadgetProxy} asDictionary
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerProvocatorIn: catalog [
	| attributes |
	attributes := catalog attributeCatalogue.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Provocator')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.armorRegeneration'}
					fixed: nil
					minimum: 1689
					maximum: 4925.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.hazardProtection'}
					fixed: nil
					minimum: 0.05
					maximum: 0.10}
		sockets: {CIItemSocket id: 'gearMod1' interface: #gearMod}
		talentId: 'challenger'
		parameters: {#damageSource -> #enemy.
				#enemyRadiusMetres -> 20.
				#damageResistance -> 0.25} asDictionary
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerPunchDrunkIn: catalog [
	| reference attributes headshot fixedMinor remainingMinor layout information |
	reference := catalog namedGearReferenceAt: 'Punch Drunk'.
	attributes := catalog attributeCatalogue.
	headshot := attributes definitionAt: 'gear.minor.headshotDamage'.
	fixedMinor := CIGearAttributeSlot
			id: 'minor1'
			role: #minor
			choices: {headshot}
			fixed: 0.20
			minimum: nil
			maximum: nil.
	remainingMinor := CIGearAttributeSlot
			id: 'minor2'
			role: #minor
			choices: ((attributes definitionsIn: #gearMinor)
					reject: [ :attribute | attribute id = headshot id ])
			fixed: nil
			minimum: nil
			maximum: nil.
	layout := CIGearGenerationLayout
			slots: {self coreSlotFor: reference in: catalog.
					fixedMinor.
					remainingMinor}
			modSockets: {CIItemSocket id: 'gearMod1' interface: #gearMod}
			evidence: 'Gear Named + Exotics!H2:J2, Attribute Info!A66'.
	information := {#brand -> (reference fieldAt: #brand).
			#description -> (reference fieldAt: #description).
			#acquisition -> (reference fieldAt: #acquisition).
			#flavour
				-> 'If the first shot doesn''t drop ''em, the second one will. Or the third, third''s usually good.'.
			#evidence -> 'Gear Named + Exotics!C2:N2'.
			#layoutEvidence -> layout evidence} asDictionary.
	self
		registerTypedLayout: layout
		forReference: reference
		information: information
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerReference: reference minorSlots: minorSlots sockets: sockets talent: talentId in: catalog [
	| identifier information layout |
	identifier := reference itemDefinitionIdentifier.
	information := Dictionary new.
	#(brand description acquisition flavour release)
		do: [ :key | (reference fieldAt: key) ifNotNil: [ :value | information at: key put: value ] ].
	layout := CIGearGenerationLayout
			slots: {self coreSlotFor: reference in: catalog} , minorSlots
			evidence: (reference evidenceForField: #core).
	catalog
		register: (CIWorkbookNamedGearType
				id: identifier
				name: reference name
				slot: reference slot
				layout: layout
				sockets: sockets
				information: information).
	sockets
		do: [ :socket | 
			catalog modCatalogue
				registerSocket: (CIItemSocket id: socket interface: #gearMod)
				forItem: identifier ].
	talentId ifNotNil: [ catalog talentPool: {talentId} for: identifier ]
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerRidgewaysPrideIn: catalog [
	| attributes |
	attributes := catalog attributeCatalogue.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Ridgeway''s Pride')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitChance'}
					fixed: nil
					minimum: 0.012
					maximum: 0.06.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitDamage'}
					fixed: nil
					minimum: 0.06
					maximum: 0.12}
		sockets: {CIItemSocket id: 'gearMod1' interface: #gearMod}
		talentId: 'bleedingEdge'
		parameters: {#bleedTrigger -> #enemyShot.
				#bleedRadiusMetres -> 15.
				#repairRadiusMetres -> 15.
				#repairArmorFractionPerSecondByBleedingEnemyCount
					-> {1 -> 0.03.
							2 -> 0.06.
							3 -> 0.12.
							4 -> 0.24.
							5 -> 0.48} asDictionary} asDictionary
		in: catalog.
	(catalog talentAt: 'bleedingEdge')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#bleedRadiusMetres -> 12.
						#repairRadiusMetres -> 12.
						#repairArmorFractionPerSecondByBleedingEnemyCount
							-> {1 -> 0.02.
									2 -> 0.04.
									3 -> 0.08.
									4 -> 0.16.
									5 -> 0.32} asDictionary} asDictionary
				sources: {'Ubisoft TUY8S3.2 PvP rebalance p. 7'
							-> 'Revised Bleeding Edge: twelve metres, 2% to 32% repair per second.'}
						asDictionary)
		for: #pvp
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerRuggedGauntletsIn: catalog [
	| attributes |
	attributes := catalog attributeCatalogue.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Rugged Gauntlets')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitChance'}
					fixed: nil
					minimum: 0.012
					maximum: 0.06.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.criticalHitDamage'}
					fixed: nil
					minimum: 0.06
					maximum: 0.12}
		sockets: #()
		talentId: 'ironGrip'
		parameters: {#hipFireRecoilPenaltyReduction -> 0.50.
				#blindFireFromCoverRecoilPenaltyReduction -> 0.50} asDictionary
		in: catalog.
	(catalog talentAt: 'ironGrip')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#hipFireRecoilPenaltyReduction -> 0.
						#blindFireFromCoverRecoilPenaltyReduction -> 0.
						#weaponHandlingBonus -> 0.20} asDictionary
				sources: {'Ubisoft TUY8S3.2 PvP rebalance p. 3'
							-> 'Revised Iron Grip: 20% Weapon Handling.'} asDictionary)
		for: #pvp
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerSawyersKneepadsIn: catalog [
	| attributes |
	attributes := catalog attributeCatalogue.
	self
		registerFixedTalentGear: (catalog namedGearReferenceAt: 'Sawyer''s Kneepads')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.explosiveResistance'}
					fixed: nil
					minimum: 0.01
					maximum: 0.10.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.health'}
					fixed: nil
					minimum: 8405
					maximum: 18935}
		sockets: #()
		talentId: 'standYourGround'
		parameters: {#preventsExplosionStagger -> true.
				#ignoresMorozovaMortars -> false.
				#stackCondition -> #stationary.
				#stackIntervalSeconds -> 1.
				#totalWeaponDamagePerStack -> 0.03.
				#maximumStacks -> 10.
				#stackClearDelayAfterMovingSeconds -> 10} asDictionary
		in: catalog
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerTardigradeArmorSystemIn: catalog [
	| attributes |
	attributes := catalog attributeCatalogue.
	self
		registerFixedTalentGear: (catalog
				namedGearReferenceAt: 'Tardigrade Armor System')
		minors: {CIGearAttributeSlot
					id: 'minor1'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.armorRegeneration'}
					fixed: nil
					minimum: 1689
					maximum: 4925.
				CIGearAttributeSlot
					id: 'minor2'
					role: #minor
					choices: {attributes definitionAt: 'gear.minor.explosiveResistance'}
					fixed: nil
					minimum: 0.01
					maximum: 0.10}
		sockets: {CIItemSocket id: 'gearMod1' interface: #gearMod}
		talentId: 'ablativeNanoPlating'
		parameters: {#trigger -> #wearerOrAllyArmorBreak.
				#recipient -> #agentWhoseArmorBroke.
				#bonusArmorFractionOfWearerArmor -> 0.80.
				#durationSeconds -> 10.
				#cooldownPerAllySeconds -> 45.
				#cooldownResetTrigger -> #specializationWeaponKill.
				#cooldownResetRecipients -> #allAllies} asDictionary
		in: catalog.
	(catalog talentAt: 'ablativeNanoPlating')
		modeProfile: (CITalentModeProfile
				status: #documented
				parameters: {#bonusArmorFractionOfWearerArmor -> 0.30.
						#durationSeconds -> 5.
						#cooldownPerAllySeconds -> 30} asDictionary
				sources: {'Ubisoft TUY8S3.1 PvP breakdown p. 6'
							-> 'Revised Ablative Nano-Plating: 30% for five seconds, 30-second per-ally cooldown. https://ubi.li/xhDwf'}
						asDictionary)
		for: #pvp
]

{ #category : 'registration' }
CIWorkbookNamedGearData class >> registerTypedLayout: layout forReference: reference information: information in: catalog [
	| identifier type |
	identifier := reference itemDefinitionIdentifier.
	type := CIWorkbookNamedGearType
			id: identifier
			name: reference name
			slot: reference slot
			layout: layout
			sockets: #()
			information: information.
	catalog register: type.
	layout modSockets
		do: [ :socket | catalog modCatalogue registerSocket: socket forItem: identifier ].
	^ type
]
