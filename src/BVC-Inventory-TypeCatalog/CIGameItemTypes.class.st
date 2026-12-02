Class {
	#name : 'CIGameItemTypes',
	#superclass : 'Object',
	#category : 'BVC-Inventory-TypeCatalog',
	#package : 'BVC-Inventory-TypeCatalog'
}

{ #category : 'catalog' }
CIGameItemTypes class >> buildCatalog [
	| catalog |
	catalog := CIItemTypeCatalog new.
	catalog register: self scoutDrone.
	catalog register: self scannerPulse.
	catalog register: self fieldBlade.
	catalog register: self relaySidearm.
	self registerTalentDefinitionsIn: catalog.
	self
		configureTalentPoolFor: 'weapon.sidearm.relay'
		profile: #pistol
		in: catalog.
	catalog registerWeaponRevision: (self pathfinderDraftIn: catalog) asBaseline.
	CIThatGameLaunchCatalog registerIn: catalog.
	self registerLootIn: catalog.
	self registerModsIn: catalog.
	self registerLaunchGearFamiliesIn: catalog.
	CIWorkbookGadgetData registerIn: catalog.
	CIWorkbookGadgetData registerItemTypesIn: catalog.
	CIWorkbookAttributeData registerIn: catalog attributeCatalogue.
	CIWorkbookNamedGearReferences registerIn: catalog.
	CIWorkbookWeaponData registerIn: catalog.
	CIWorkbookFamilyData registerIn: catalog.
	CIWorkbookTalentData registerIn: catalog.
	CIWorkbookNamedGearData registerAdditionalIn: catalog.
	CIWorkbookFamilyData registerGilaAndEclipseGearIn: catalog.
	CIWorkbookFamilyData registerGolanAndEmberGearIn: catalog.
	CIWorkbookFamilyData registerHabsburgAndFoundryGearIn: catalog.
	CIWorkbookFamilyData registerLengmoAndFutureInitiativeGearIn: catalog.
	CIWorkbookFamilyData registerPalisadeAndHardWiredGearIn: catalog.
	CIWorkbookFamilyData registerUzinaAndHeartbreakerGearIn: catalog.
	CIWorkbookFamilyData registerYaahlAndHotshotGearIn: catalog.
	CIWorkbookFamilyData registerAlpsAndHuntersFuryGearIn: catalog.
	CIWorkbookFamilyData registerChinaLightAndMeasuredAssemblyGearIn: catalog.
	CIWorkbookFamilyData registerElectriqueAndNegotiatorsDilemmaGearIn: catalog.
	CIWorkbookFamilyData registerEmpressAndOngoingDirectiveGearIn: catalog.
	CIWorkbookFamilyData registerHanaUAndOrtizExuroGearIn: catalog.
	CIWorkbookFamilyData registerMurakamiAndOrtizReficereGearIn: catalog.
	CIWorkbookFamilyData registerRichterKaiserAndRefactorGearIn: catalog.
	CIWorkbookFamilyData registerWyvernAndSystemCorruptionGearIn: catalog.
	CIWorkbookFamilyData registerAiraldiAndTipOfTheSpearGearIn: catalog.
	CIWorkbookFamilyData registerUnitAlloysAndTruePatriotGearIn: catalog.
	CIWorkbookFamilyData registerTacticalAndTippingScalesGearIn: catalog.
	CIWorkbookFamilyData registerBadgerAndUmbraGearIn: catalog.
	CIWorkbookFamilyData registerBelstoneAndVirtuosoGearIn: catalog.
	CIWorkbookFamilyData registerBrazosAndAcesGearIn: catalog.
	CIWorkbookFamilyData registerCeskaAndAegisGearIn: catalog.
	CIWorkbookFamilyData registerDouglasAndBreakingPointGearIn: catalog.
	CIWorkbookFamilyData registerFenrisAndCavalierGearIn: catalog.
	CIWorkbookFamilyData registerGrupoAndConcentratedCompanyGearIn: catalog.
	CIWorkbookFamilyData registerImminenceAndCoreStrengthGearIn: catalog.
	CIWorkbookFamilyData registerLegatusGearIn: catalog.
	CIWorkbookFamilyData registerOverlordGearIn: catalog.
	CIWorkbookFamilyData registerPetrovGearIn: catalog.
	CIWorkbookFamilyData registerProvidenceGearIn: catalog.
	CIWorkbookFamilyData registerRoyalWorksGearIn: catalog.
	CIWorkbookFamilyData registerSokolovGearIn: catalog.
	CIWorkbookFamilyData registerUrbanLookoutGearIn: catalog.
	CIWorkbookFamilyData registerWalkerHarrisGearIn: catalog.
	CIWorkbookFamilyData registerZwiadowkaGearIn: catalog.
	CIWorkbookFamilyData registerShinyMonkeyAndRiggerGearIn: catalog.
	CIWorkbookFamilyData registerEdelweissAndStrikersBattlegearGearIn: catalog.
	CIWorkbookSpecializationData registerIn: catalog.
	CIWorkbookGadgetData registerExpertiseRulesIn: catalog.
	CIWorkbookAttributeData linkWeaponClassGenerationRulesIn: catalog.
	CIWorkbookWeaponData registerVariantGenerationRulesIn: catalog.
	CIWorkbookWeaponData registerStandardCombatTalentsIn: catalog.
	CIWorkbookWeaponData registerRemainingWeaponDefinitionsIn: catalog.
	CIWorkbookModData registerConfirmedLongUnderbarrelRailsIn: catalog.
	CIWorkbookAttributeData linkImportedBaseWeaponClassRulesIn: catalog.
	^ catalog
]

{ #category : 'talents' }
CIGameItemTypes class >> configureTalentPoolFor: aTypeIdentifier profile: aProfile in: catalog [
	| profile |
	profile := self talentPoolProfiles
			detect: [ :entry | entry first = aProfile ]
			ifNone: [ self error: 'Unknown talent pool profile: ' , aProfile asString ].
	catalog talentPool: profile allButFirst for: aTypeIdentifier
]

{ #category : 'catalog' }
CIGameItemTypes class >> fieldBlade [
	^ (CIWeaponType
		id: 'weapon.melee.fieldBlade'
		name: 'Field Blade'
		slot: 'MeleeWeapon'
		core: #(#('Damage per hit' 48) #('Reach' '2 m'))
		handling: #()
		sockets: #())
		inspectorIdentity: {'inspectorManufacturer' -> 'Bastion Fabrication'.
				'inspectorCategory' -> 'Melee weapon'} asDictionary;
		yourself
]

{ #category : 'families' }
CIGameItemTypes class >> launchFamilyModifiersFrom: specs [
	^ specs
		collect: [ :spec | 
			CIGearModifier
				stat: spec first
				operation: #add
				magnitude: spec second
				targetClass: nil
				duration: #whileEquipped ]
]

{ #category : 'families' }
CIGameItemTypes class >> launchFamilyTierFrom: spec [
	| tier |
	tier := CIGearFamilyTier
			pieces: spec first
			modifiers: (self launchFamilyModifiersFrom: spec second)
			trigger: nil
			consumeOn: nil
			limit: 1.
	tier
		pvpModifiers: (spec third ifNotNil: [ :values | self launchFamilyModifiersFrom: values ])
		evidence: spec fourth.
	^ tier
]

{ #category : 'catalog' }
CIGameItemTypes class >> pathfinderCarbine [
	^ self buildCatalog typeAt: 'weapon.ranged.pathfinder'
]

{ #category : 'catalog' }
CIGameItemTypes class >> pathfinderDraftIn: catalog [
	^ (CIWeaponDefinitionRevision id: 'weapon.ranged.pathfinder' revision: 1)
		displayName: 'Pathfinder Carbine';
		manufacturer: 'Meridian Range';
		ammunitionName: 'Carbine ammunition';
		weaponDamage: 25;
		weaponDamageRollRule: CIWeaponDamageRollRule pathfinderBaseline;
		roundsPerMinute: 600;
		magazineCapacity: 30;
		optimalRangeMetres: 32;
		reloadSeconds: 2.1;
		accuracy: 82;
		stability: 68;
		falloffPoints: {CIWeaponFalloffPoint distanceMetres: 72 damageFraction: 0.65.
				CIWeaponFalloffPoint distanceMetres: 100 damageFraction: 0.65};
		sockets: {CIWeaponSocket id: 'optic' mountKind: #optics.
				CIWeaponSocket id: 'magazine' mountKind: #magazine.
				CIWeaponSocket id: 'muzzle' mountKind: #muzzle};
		talents: {catalog talentAt: 'optimist'.
				catalog talentAt: 'fastHands'.
				catalog talentAt: 'preservation'.
				catalog talentAt: 'inSync'};
		provenance: #('Pathfinder base stats, handling, falloff and sockets: ThatGame Pathfinder catalog definition, inventory commits 001783d8 and 2e91c0ee (2026-11-27). No external Division 2 weapon mapping established.' 'Optimist: Weapon Talents!B5:D5, 3.5% per 10% missing for standard and 4.5% for Perfect. TU22 (2024-10-29) superseded 3% and 4%. Rechecked against the published Spearfall changes (2026-11-26).' 'https://docs.google.com/spreadsheets/d/1JTLivI7FDB0HeHIX0GePMLJd4bD-xarH3ZpNxPCX218/edit' 'https://canopy.ubisoft.com/AssetLink/q717ot55m3eb6d360764v05ho2gxm871.pdf');
		yourself
]

{ #category : 'talents' }
CIGameItemTypes class >> perfectTalentDefinitions [
	^ #(#('concussion' 'perfectConcussion' 'Perfect Concussion' #(#(headshotWeaponDamage 0.20)) 'Headshots and headshot kills grant independent total weapon damage bonuses.') #('glassCannon' 'perfectGlassCannon' 'Perfect Glass Cannon' #(#(allDamageDealtAmplification 0.3) #(allDamageTakenAmplification 0.6)) 'Amplifies damage dealt and received.') #('spotter' 'perfectSpotter' 'Perfect Spotter' #(#(totalWeaponDamageAmplification 0.2) #(totalGadgetDamageAmplification 0.2)) 'Amplifies weapon and Gadget damage against pulsed enemies.') #('braced' 'perfectBraced' 'Perfect Braced' #(#(weaponHandlingIncrease 0.5)) 'Increases weapon handling while in cover.') #('optimist' 'perfectOptimist' 'Perfect Optimist' #(#(damagePerStep 0.045)) 'Gain 4.5% weapon damage for every 10% ammo missing from the magazine.') #('fastHands' 'perfectFastHands' 'Perfect Fast Hands' #(#(reloadSpeedPerCriticalHit 0.05)) 'Each critical hit adds a 5% reload speed stack, up to 40 stacks.') #('ranger' 'perfectRanger' 'Perfect Ranger' #(#(distanceStepMetres 3)) 'Amplifies weapon damage by 2% per 3 m between you and the target.') #('preservation' 'perfectPreservation' 'Perfect Preservation' #(#(armorRepairOnKill 0.15) #(extraArmorRepairOnHeadshotKill 0.15)) 'A kill repairs 15% armor over 5 seconds. A headshot kill adds another 15% repair.') #('inSync' 'perfectInSync' 'Perfectly In Sync' #(#(skillDamageOnWeaponHit 0.20) #(weaponDamageOnSkillUseOrHit 0.20)) 'Weapon hits grant +20% skill damage for 5 seconds. Using a skill or hitting with one grants +20% weapon damage for 5 seconds. Both bonuses double while active together.') #('obliterate' 'perfectObliterate' 'Perfect Obliterate' #(#(maxStacks 24)) 'Each critical hit grants 1% total weapon damage for 10 seconds, up to 24 stacks.') #('unbreakable' 'perfectUnbreakable' 'Perfect Unbreakable' #(#(armorRepairOnDepletion 1.0) #(cooldownSeconds 55)) 'When armor is depleted, restore 100% armor. Cooldown is 55 seconds.') #('overwatch' 'perfectOverwatch' 'Perfect Overwatch' #(#(coverSeconds 8) #(squadWeaponDamage 0.14) #(squadSkillDamage 0.14)) 'After 8 seconds in cover, you and your squad gain 14% total weapon and skill damage while in cover or moving from cover to cover.') #('composure' 'perfectComposure' 'Perfect Composure' #(#(inCoverWeaponDamage 0.20)) 'While in cover, gain 20% total weapon damage.') #('combinedArms' 'perfectCombinedArms' 'Perfect Combined Arms' #(#(skillDamageOnWeaponHit 0.30)) 'Hitting an enemy with a weapon grants 30% total skill damage for 3 seconds.') #('creepingDeath' 'perfectCreepingDeath' 'Perfect Creeping Death' #(#(statusSpreadRadiusMetres 10) #(cooldownSeconds 10)) 'Applying a status effect also applies it to enemies within 10 m of the target. Cooldown is 10 seconds.'))
]

{ #category : 'families' }
CIGameItemTypes class >> registerClassifiedFamilyEffectsIn: catalog [
	#(#('redLotusAssault' 'strikersGamble' 'Striker''s Gamble' 'Weapon hits build stacks of 0.65% weapon damage, up to 100. Lose one stack per second up to 50 stacks and two per second above 50.' #(#(requiredPieces 4) #(trigger weaponHit) #(damagePerStack 0.0065) #(damageOperation amplifier) #(maxStacks 100) #(firstDecayThreshold 50) #(firstDecayPerSecond 1) #(secondDecayPerSecond 2)) 'pressTheAdvantage' 'riskManagement') #('jupiterTechnologies' 'indirectTransmission' 'Indirect Transmission' 'On a kill, spread status effects from that enemy to enemies within 10 m and refresh 50% of their duration.' #(#(requiredPieces 4) #(trigger kill) #(spreadRadiusMetres 10) #(durationRefreshFraction 0.50)) 'proliferation' 'symptomAggravator'))
		do: [ :spec | 
			| parameters talent |
			parameters := Dictionary new.
			spec fifth do: [ :pair | parameters at: pair first put: pair second ].
			talent := catalog
					registerTalent: (CIItemTalent
							id: spec second
							name: spec third
							eligibility: #set
							parameters: parameters
							comment: spec fourth).
			(catalog gearFamilyAt: spec first)
				setTalent: talent
				slotUpgrades: (Dictionary new
						at: 'Chest' put: (catalog talentAt: (spec at: 6));
						at: 'Backpack' put: (catalog talentAt: (spec at: 7));
						yourself) ]
]

{ #category : 'talents' }
CIGameItemTypes class >> registerGadgetOverchargeTalentsIn: catalog [
	#(#('futurePerfect' 'Future Perfect' 15 3 'Weapon kills grant +1 Skill Tier for 15 seconds, up to three stacks. A weapon kill at Skill Tier 6 grants Overcharge for 15 seconds with a 90-second cooldown.') #('futurePerfection' 'Future Perfection' 19 4 'Weapon kills grant +1 Skill Tier for 19 seconds, up to four stacks. A weapon kill at Skill Tier 6 grants Overcharge for 15 seconds with a 90-second cooldown.'))
		do: [ :spec | 
			catalog
				registerTalent: (CIItemTalent
						id: spec first
						name: spec second
						eligibility: #weapon
						parameters: (Dictionary new
								at: #evidence put: 'Weapon Talents!B18:D18';
								at: #trigger put: #weaponKill;
								at: #tierDurationSeconds put: spec third;
								at: #maxTierStacks put: spec fourth;
								at: #overchargeRequiredTier put: 6;
								at: #overchargeSeconds put: 15;
								at: #overchargeCooldownSeconds put: 90;
								yourself)
						comment: spec fifth) ]
]

{ #category : 'families' }
CIGameItemTypes class >> registerLaunchGearFamiliesIn: catalog [
	#(#('vossAndVale' 'Voss & Vale' #(#(1 #(#(headshotDamage 0.13)) #(#(headshotDamage 0.13)) 'Brandsets!E33,K33') #(2 #(#(criticalHitChance 0.08)) #(#(criticalHitChance 0.08)) 'Brandsets!F33,L33') #(3 #(#(criticalHitDamage 0.13)) #(#(criticalHitDamage 0.13)) 'Brandsets!G33,M33'))) #('rookStandard' 'Rook Standard' #(#(1 #(#(totalArmor 0.05)) #(#(totalArmor 0.05)) 'Brandsets!E6,K6') #(2 #(#(hazardProtection 0.20)) #(#(hazardProtection 0.15)) 'Brandsets!F6,L6') #(3 #(#(armorRegeneration 0.02)) #(#(armorRegeneration 0.02)) 'Brandsets!G6,M6'))) #('morrowWorks' 'Morrow Works' #(#(1 #(#(skillHaste 0.10)) #(#(skillHaste 0.10)) 'Brandsets!E17,K17') #(2 #(#(skillDamage 0.13)) #(#(skillDamage 0.13)) 'Brandsets!F17,L17') #(3 #(#(weaponDamage 0.18)) #(#(weaponDamage 0.18)) 'Brandsets!G17,M17'))) #('redLotusAssault' 'Red Lotus Assault' #(#(2 #(#(weaponHandling 0.15)) nil 'Gearsets!C45') #(3 #(#(rateOfFire 0.15)) nil 'Gearsets!D45') #(4 #() nil 'Gearsets!E45:H45'))) #('jupiterTechnologies' 'Jupiter Technologies' #(#(2 #(#(statusEffects 0.15)) nil 'Gearsets!C15') #(3 #(#(skillHaste 0.15) #(hazardProtection 0.30)) nil 'Gearsets!D15') #(4 #() nil 'Gearsets!E15:H15'))))
		do: [ :spec | 
			catalog
				registerGearFamily: (CIGearFamily
						id: spec first
						manufacturer: spec second
						tiers: (spec third collect: [ :tier | self launchFamilyTierFrom: tier ])) ].
	self registerClassifiedFamilyEffectsIn: catalog
]

{ #category : 'loot' }
CIGameItemTypes class >> registerLootIn: catalog [
	| targeted caches |
	targeted := OrderedCollection new.
	caches := OrderedCollection new.
	#(#('capacitor' 'The Summit challenges' challenge 'I112' blueprintAcquired) #('bluescreen' 'Season 9 Track' season 'I120') #('chatterbox' 'Hyena Cache questline' questline 'I130' blueprintAcquired) #('scorpio' 'Season 4 track' season 'I148') #('doctorHome' 'Season 10 Manhunt Reward' manhunt 'I156') #('nemesis' 'Invaded strongholds questline' questline 'I167' blueprintAcquired) #('liberty' 'True Sons missions questline' questline 'I173' blueprintAcquired))
		do: [ :spec | 
			| item entry evidence |
			item := catalog typeAt: 'weapon.launch.' , spec first.
			evidence := 'Weapons Named + Exotics!' , spec fourth.
			entry := CILootPoolEntry
					item: item
					weight: nil
					requiring: nil
					evidence: evidence.
			self
				registerLootPool: spec first
				name: spec second
				kind: spec third
				entries: {entry}
				in: catalog.
			entry := CILootPoolEntry
					item: item
					weight: nil
					requiring: (spec at: 5 ifAbsent: [ nil ])
					evidence: evidence.
			targeted add: entry.
			caches add: entry ].
	self
		registerLootPool: 'targetedLoot'
		name: 'Targeted loot'
		kind: #targetedLoot
		entries: targeted
		in: catalog.
	self
		registerLootPool: 'exoticCaches'
		name: 'Exotic Caches'
		kind: #cache
		entries: caches
		in: catalog
]

{ #category : 'loot' }
CIGameItemTypes class >> registerLootPool: identifier name: sourceName kind: kind entries: entries in: catalog [
	catalog lootCatalogue
		register: (CILootPool
				id: identifier
				source: (CILootSource
						id: identifier
						name: sourceName
						kind: kind)
				entries: entries
				complete: nil)
]

{ #category : 'mods' }
CIGameItemTypes class >> registerModsIn: catalog [
	CIWorkbookModData registerIn: catalog modCatalogue
]

{ #category : 'talents' }
CIGameItemTypes class >> registerPvPGearTalentProfilesIn: catalog [
	#(#('galvanize' documented #(#(bonusArmorFractionOfWearerArmor 0.25) #(allyRadiusFromEnemyMetres 8) #(durationSeconds 3) #(cooldownSeconds 3)) #(#('Gear Talents!H43' '20% of armor') #('Ubisoft TUY8S3.2 PvP rebalance p. 5' 'Revised profile: 25% standard within 8m and 30% Perfect within 14m, for three seconds with a three-second cooldown.'))) #('adrenalineRush' documented #(#(radiusMetres 8) #(bonusArmorPerStack 0.06) #(durationSeconds 4) #(maximumStacks 2) #(cooldownSeconds 4)) #(#('Gear Talents!H42' '10% standard / 12% Perfect Bonus Armor') #('Ubisoft TUY8S3.1 PvP breakdown p. 4' 'New PvP Changes: standard 8 metres and 6%, Perfect 10 metres and 10%. Four-second duration and cooldown, two stacks. https://ubi.li/xhDwf'))) #('leadership' unspecified #() #(#('Gear Talents!H40' '8% of armor'))) #('bloodsucker' documented #(#(bonusArmorPerStack 0.15) #(maximumStacks 2)) #(#('Ubisoft TUY8S3.1 PvP breakdown p. 4' 'New PvP Changes: 15% standard and 25% Perfect Bonus Armor per stack for ten seconds, maximum two stacks. https://ubi.li/xhDwf'))) #('clutch' documented #(#(armorFractionBelow 0.15) #(missingArmorRepairFraction 0.04) #(baseDurationSeconds 8) #(secondsPerRedCore 0) #(maximumDurationSeconds 8)) #(#('Ubisoft TUY8S3.1 PvP breakdown p. 4' 'New PvP Changes: below 15% standard or 25% Perfect, critical hits repair 4% of missing armor. Post-kill windows are 8 and 6 seconds. https://ubi.li/xhDwf'))) #('unstoppableForce' documented #(#(totalWeaponDamagePerStack 0.14) #(durationSeconds 6) #(maximumStacks 2) #(stacksPerGrenadeKill 1)) #(#('Ubisoft TUY8S3.2 PvP rebalance p. 5' 'Revised profile: 14% per kill, 6 seconds, two stacks. Two stacks per grenade kill applies to Perfect.'))) #('shockAndAwe' documented #(#(durationSeconds 15) #(totalGadgetDamage 0.08) #(totalGadgetRepair 0.08)) #(#('Ubisoft TUY8S3.1 PvP breakdown p. 4' 'New PvP Changes: 8% for 15 seconds standard and 12% for 20 seconds Perfect. https://ubi.li/xhDwf'))) #('reassigned' documented #(#(specialAmmoRounds 2) #(cooldownSeconds 8)) #(#('Gear Talents!K25' 'Killing an enemy adds 🟢2 round of a random special ammo into your sidearm.             Cooldown: 🔴8 seconds.'))) #('trauma' documented #(#(headHitCooldownSeconds 35) #(chestHitCooldownSeconds 35)) #(#('Gear Talents!K23' 'Applies blind to an enemy hit in the head. Cooldown: 🔴35 🔴(25) sec / Applies bleed to an enemy hit in the chest.Cooldown:🔴35 🔴(25) sec'))) #('madBomber' documented #() #(#('Gear Talents!K19' '(Unchanged Normal and Perfect Talents)'))) #('efficient' documented #(#(armingSeconds 14) #(kitRetentionChance 0.35) #(specializationArmorKitBonusIncrease 0.30)) #(#('Gear Talents!H18' '50% increase') #('Gear Talents!K18' 'Using an armor kit has a 🔴35% 🔴(50%) chance to not consume the armor kit. Specialization armor kit bonuses are increased by 🔴30% 🔴(40%). / Requires 🔴14 seconds to arm talent'))) #('entrench' documented #(#(armorFractionBelow 0.40) #(armorRepairFraction 0.20) #(cooldownSeconds 3)) #(#('Gear Talents!K17' 'If you are below🟢40% armor, headshots from cover repair 20% 🟢(40%) of your armor. / Cooldown: 🔴3🔴(5) seconds.'))) #('protectedReload' documented #(#(selfBonusArmorFraction 0.10) #(allyBonusArmorFractionRange #(0 0.12)) #(allyBonusArmorFractionPerCore nil)) #(#('Gear Talents!H16' '15% bonus armor; 0-12% ally bonus armor') #('Gear Talents!K16' 'Grants +20% (40%) bonus armor while reloading.  / Grants 0%-18% (0-30%) of your armor as bonus armor to all other allies when they are reloading / Each blue core attribute adds 3% to the bonus armour Maximum is 18%') #('Ubisoft TUY8S3.1 PvP breakdown p. 4' '10% self, 0-12% ally based on Armor cores. https://ubi.li/xhDwf'))) #('vanguard' documented #(#(shieldInvulnerabilitySeconds 3) #(bonusArmorFractionOfWearerArmor 0.30) #(bonusArmorDurationSeconds 5) #(cooldownSeconds 30)) #(#('Gear Talents!K15' 'Deploying a shield makes it invulnerable for 🔴3s and grants 🔴30% 🔴(40%) of your armor as bonus armor to all other allies for 🔴5s.  / Cooldown: 🔴30s'))) #('empathicResolve' documented #(#(allyDamageBonusRange #(0.03 0.12)) #(selfDamageBonusRange #(0.01 0.07)) #(durationSeconds 7)) #(#('Gear Talents!K10' 'Repairing an ally, increases their total weapon and skill damage by 3-🔴12% (3%-🔴15%) for 7s. / 1-7% (1%-🔴10%) if self. /  / Effectiveness increased by your skill tier.'))) #('headhunter' documented #(#(windowSeconds 8) #(killingBlowDamageMultiplier 0.30) #(weaponDamageCapMultiplier 3) #(highHeadshotWeaponDamageCapMultiplier 4.5)) #(#('Gear Talents!K9' 'After killing an enemy with a HS, your next weapon hit within 🔴8s deals 🔴30% (🔴50%) of that killing blow’s damage in addition to it. / Damage is capped to 🔴300% of your WD. This is raised to 🔴450% if your HSD is greater than 150%.'))) #('intimidate' documented #(#(weaponDamageAmplificationPerStack 0.02) #(maximumStacks 9)) #(#('Gear Talents!K8' 'While you have bonus armour, gain 3 stacks each second up to a max of 🔴9 🟢(12). Each stack increases total weapon damage by 🔴2% to enemies within 10m. /  / All stacks are lost when you have no bonus armour.'))) #('spark' documented #(#(totalWeaponDamage 0.14) #(durationSeconds 8)) #(#('Gear Talents!K6' 'Damaging an enemy with a skill increases total weapon damage by 🔴14% (18%) for 🔴8s 🔴(12s).'))) #('focus' documented #(#(totalWeaponDamagePerSecond 0.07)) #(#('Gear Talents!K5' 'Increases TWD by 🟢7% 🟢(10%) every second you are aiming while scoped 8x or higher, up to 50% (60%).'))) #('gunslinger' documented #(#(totalWeaponDamage 0.15) #(durationSeconds 4) #(suppressionSeconds 4)) #(#('Gear Talents!K4' 'Weapon swapping increases TWD by 🔴15%🔴 (20%) for 🔴4s.  / This buff is lost for 4s if you weapon swap while it is active.'))) #('kineticMomentum' documented #(#(totalGadgetDamagePerStack 0.008) #(totalGadgetRepairPerStack 0.025)) #(#('Gear Talents!K3' 'When in combat, ea skill generates stacks while active or not on CD
Each stack increases your total skill damage by 🔴0.8% and total skill repair by 🟢2.5%. 
Up to 🔴15 🔴(18) stacks per skill.
Stacks are lost when skills go on cooldown.'))) #('explosiveDelivery' documented #(#(initialDelaySeconds 2.5) #(repeatSeconds 8) #(radiusMetres 3) #(damageFractionRange #(0.20 0.80))) #(#('Gear Talents!K2' 'Whenever you throw a skill, 🟡2.5 seconds after landing, it creates an explosion damaging enemies within 3m.  
Afterwards explosions will occur evey 🔴8s.

Damage scales with skill tier dealing 🔴20-80% damage of a concussion grenade.  

Occurs once per skill.  

Applies to Remote Pulse, All Turrets, All Hives, Explosive Seeker, Cluster Seeker, Mender Seeker, Decoy, All Traps.'))) #('glassCannon' documented #(#(allDamageDealtAmplification 0.2) #(allDamageTakenAmplification 0.4)) #(#('Gear Talents!K12' 'All damage you deal is amplified by 🔴20% 🟢(25%).  
All damage you take is amplified by 🔴40% 🟢(50%).'))) #('perfectGlassCannon' documented #(#(allDamageDealtAmplification 0.25) #(allDamageTakenAmplification 0.5)) #(#('Gear Talents!K12' 'All damage you deal is amplified by 🔴20% 🟢(25%).  
All damage you take is amplified by 🔴40% 🟢(50%).'))) #('spotter' documented #(#(totalWeaponDamageAmplification 0.1) #(totalGadgetDamageAmplification 0.1)) #(#('Gear Talents!K13' 'Amplifies total weapon and skill damage by 🔴10% 🔴(15%) to pulsed enemies.'))) #('perfectSpotter' documented #(#(totalWeaponDamageAmplification 0.15) #(totalGadgetDamageAmplification 0.15)) #(#('Gear Talents!K13' 'Amplifies total weapon and skill damage by 🔴10% 🔴(15%) to pulsed enemies.'))) #('braced' documented #(#(weaponHandlingIncrease 0.42)) #(#('Gear Talents!K20' 'While in cover weapon handling is increased by 🔴42% 🟢(58%).'))) #('perfectBraced' documented #(#(weaponHandlingIncrease 0.58)) #(#('Gear Talents!K20' 'While in cover weapon handling is increased by 🔴42% 🟢(58%).'))) #('obliterate' documented #(#(maxStacks 16)) #(#('Gear Talents!H7' nil) #('Gear Talents!K7' 'Critical hits increase total weapon damage by 1% for 10s. Stacks up to 🔴16 🔴(20) times.'))) #('perfectObliterate' documented #(#(maxStacks 20)) #(#('Gear Talents!H7' nil) #('Gear Talents!K7' 'Critical hits increase total weapon damage by 1% for 10s. Stacks up to 🔴16 🔴(20) times.'))) #('overwatch' documented #(#(coverSeconds 8) #(squadWeaponDamage 0.14) #(squadSkillDamage 0.14)) #(#('Gear Talents!H11' nil) #('Gear Talents!K11' 'After staying in cover for 🟢8s 🟢(6s), increase your and all allies’ TWD and skill damage by 🔴14% (18%) as long as you remain in cover or in a cover-to-cover move.'))) #('perfectOverwatch' documented #(#(coverSeconds 6) #(squadWeaponDamage 0.18) #(squadSkillDamage 0.18)) #(#('Gear Talents!H11' nil) #('Gear Talents!K11' 'After staying in cover for 🟢8s 🟢(6s), increase your and all allies’ TWD and skill damage by 🔴14% (18%) as long as you remain in cover or in a cover-to-cover move.'))) #('unbreakable' documented #(#(armorRepairOnDepletion 0.20) #(cooldownSeconds 30)) #(#('Gear Talents!H14' '50% Armor repaired; 60s cooldown; Perfect: 55% armor, 55s cooldown.') #('Gear Talents!K14' 'When your armor is depleted, repair 🔴30% 🔴(50%) of your armor. 🟢50s cool down.') #('Ubisoft TUY8S3.1 PvP breakdown p. 4' 'New PvP Changes: restore 20% standard or 35% Perfect with a 30-second cooldown. https://ubi.li/xhDwf'))) #('perfectUnbreakable' documented #(#(armorRepairOnDepletion 0.35) #(cooldownSeconds 30)) #(#('Gear Talents!H14' '50% Armor repaired; 60s cooldown; Perfect: 55% armor, 55s cooldown.') #('Gear Talents!K14' 'When your armor is depleted, repair 🔴30% 🔴(50%) of your armor. 🟢50s cool down.') #('Ubisoft TUY8S3.1 PvP breakdown p. 4' 'New PvP Changes: restore 20% standard or 35% Perfect with a 30-second cooldown. https://ubi.li/xhDwf'))) #('combinedArms' documented #(#(skillDamageOnWeaponHit 0.12) #(durationSeconds 4)) #(#('Gear Talents!H26' nil) #('Gear Talents!K26' nil) #('Ubisoft TUY8S3.2 PvP rebalance p. 5' 'Revised PvP: 12% standard or 16% Perfect total Gadget Damage for four seconds.'))) #('perfectCombinedArms' documented #(#(skillDamageOnWeaponHit 0.16) #(durationSeconds 4)) #(#('Gear Talents!H26' nil) #('Gear Talents!K26' nil) #('Ubisoft TUY8S3.2 PvP rebalance p. 5' 'Revised PvP: 12% standard or 16% Perfect total Gadget Damage for four seconds.'))) #('composure' unspecified #() #(#('Gear Talents!H33' nil) #('Gear Talents!K33' nil))) #('perfectComposure' unspecified #() #(#('Gear Talents!H33' nil) #('Gear Talents!K33' nil))) #('creepingDeath' unspecified #() #(#('Gear Talents!H47' nil) #('Gear Talents!K47' nil))) #('perfectCreepingDeath' unspecified #() #(#('Gear Talents!H47' nil) #('Gear Talents!K47' nil))))
		do: [ :spec | 
			| overrides cells |
			overrides := Dictionary new.
			spec third do: [ :pair | overrides at: pair first put: pair second ].
			cells := Dictionary new.
			spec fourth do: [ :pair | cells at: pair first put: pair second ].
			(catalog talentAt: spec first)
				modeProfile: (CITalentModeProfile
						status: spec second
						parameters: overrides
						sources: cells)
				for: #pvp ]
]

{ #category : 'talents' }
CIGameItemTypes class >> registerTalentDefinitionsIn: catalog [
	self talentDefinitions
		do: [ :spec | 
			| parameters |
			parameters := Dictionary new.
			spec fourth do: [ :pair | parameters at: pair first put: pair second ].
			catalog
				registerTalent: (CIItemTalent
						id: spec first
						name: spec second
						eligibility: spec third
						parameters: parameters
						comment: spec fifth) ].
	self perfectTalentDefinitions
		do: [ :spec | 
			| base parameters |
			base := catalog talentAt: spec first.
			parameters := base parameters.
			spec fourth do: [ :pair | parameters at: pair first put: pair second ].
			catalog
				registerTalent: (CIItemTalent
						id: spec second
						name: spec third
						eligibility: base eligibility
						parameters: parameters
						comment: spec fifth) ].
	self registerGadgetOverchargeTalentsIn: catalog.
	self registerPvPGearTalentProfilesIn: catalog.
	CIWorkbookTalentData registerTamperProofIn: catalog.
	CIWorkbookTalentData registerTechSupportIn: catalog.
	CIWorkbookTalentData registerOverclockIn: catalog
]

{ #category : 'catalog' }
CIGameItemTypes class >> relaySidearm [
	^ (CIWeaponType
		id: 'weapon.sidearm.relay'
		name: 'Relay Sidearm'
		slot: 'LeftHandWeapon'
		core: #(#('Damage per hit' 32) #('Fire rate' '360 RPM') #('Magazine' '12 rounds') #('Optimal range' 18) #('Reload time' '1.5 s'))
		handling: #(#('Accuracy' 72) #('Stability' 76))
		sockets: #('magazine' 'muzzle'))
		inspectorIdentity: {'inspectorManufacturer' -> 'Relay Works'.
				'inspectorCategory' -> 'Sidearm'.
				'inspectorConsumable' -> 'Sidearm ammunition'.
				'inspectorConsumableIcon' -> 'cartridge'} asDictionary;
		damageFalloff: #(#(42 55) #(60 55));
		yourself
]

{ #category : 'catalog' }
CIGameItemTypes class >> scannerPulse [
	^ CIScannerPulseType
		id: 'gadget.pulse.scanner'
		name: 'Scanner Pulse'
		icon: 'scannerPulse'
]

{ #category : 'catalog' }
CIGameItemTypes class >> scoutDrone [
	^ CIScoutDroneType
		id: 'gadget.drone.scout'
		name: 'Scout Drone'
		icon: 'scoutDrone'
]

{ #category : 'talents' }
CIGameItemTypes class >> talentDefinitions [
	^ #(#('galvanize' 'Galvanize' Backpack #(#(trigger statusEffectAppliedToEnemy) #(eligibleStatuses #(blind ensnare confuse shock)) #(bonusArmorFractionOfWearerArmor 0.40) #(includesWearer true) #(allyRadiusFromEnemyMetres 20) #(durationSeconds 10)) 'Qualifying enemy status effects grant Bonus Armor to the wearer and nearby allies.') #('adrenalineRush' 'Adrenaline Rush' Backpack #(#(trigger enemyProximity) #(radiusMetres 10) #(bonusArmorPerStack 0.20) #(durationSeconds 5) #(maximumStacks 3) #(cooldownSeconds 5)) 'Nearby enemies trigger temporary Bonus Armor stacks.') #('protector' 'Protector' Backpack #(#(trigger shieldDamaged) #(selfBonusArmorFraction 0.05) #(allyBonusArmorFraction 0.15) #(durationSeconds 3) #(cooldownSeconds 3)) 'Damage to the wearer’s Shield grants temporary bonus armor to the wearer and other allies.') #('leadership' 'Leadership' Backpack #(#(trigger coverToCover) #(bonusArmorFractionOfWearerArmor 0.15) #(includesWearer true) #(includesAllAllies true) #(durationSeconds 10) #(enemyRadiusAtDestinationMetres 10) #(nearEnemyMultiplier 2) #(cooldownSeconds 10)) 'Completing a cover-to-cover move grants bonus armor to the wearer and allies.') #('bloodsucker' 'Bloodsucker' Backpack #(#(trigger enemyKill) #(bonusArmorPerStack 0.10) #(durationSeconds 10) #(maximumStacks 10) #(refreshesStackDuration true)) 'Enemy kills add and refresh temporary Bonus Armor stacks.') #('safeguard' 'Safeguard' Backpack #(#(condition fullArmor) #(totalGadgetRepairIncrease 1.30)) 'Full wearer armor increases total Gadget repair.') #('clutch' 'Clutch' Backpack #(#(repairTrigger criticalHit) #(armorFractionBelow 0.15) #(missingArmorRepairFraction 0.025) #(minimumArmorFraction 0) #(durationTrigger kill) #(baseDurationSeconds 4) #(secondsPerRedCore 1) #(maximumDurationSeconds 10)) 'Critical hits repair missing armor at low armor or after a kill.') #('opportunistic' 'Opportunistic' Backpack #(#(trigger weaponHit) #(weaponClasses #(shotgun marksmanRifle)) #(damageTakenAmplification 0.10) #(allDamageSources true) #(durationSeconds 5)) 'Shotgun and Marksman Rifle hits amplify damage taken by an enemy from all sources.') #('wicked' 'Wicked' Backpack #(#(trigger statusEffectApplied) #(totalWeaponDamage 0.18) #(durationSeconds 20)) 'Applying a status effect temporarily increases total weapon damage.') #('concussion' 'Concussion' Backpack #(#(headshotWeaponDamage 0.10) #(headshotDurationSeconds 1.5) #(marksmanHeadshotDurationSeconds 5) #(headshotKillWeaponDamage 0.15) #(headshotKillDurationSeconds 10)) 'Headshots and headshot kills grant independent total weapon damage bonuses.') #('companion' 'Companion' Backpack #(#(condition allyOrGadgetProximity) #(radiusMetres 5) #(totalWeaponDamage 0.15)) 'Proximity to an ally or Gadget increases total weapon damage.') #('unstoppableForce' 'Unstoppable Force' Backpack #(#(trigger enemyKill) #(totalWeaponDamagePerStack 0.05) #(durationSeconds 15) #(maximumStacks 5) #(stacksPerGrenadeKill 2)) 'Enemy kills build a timed total weapon damage bonus.') #('versatile' 'Versatile' Backpack #(#(trigger primarySecondarySwap) #(requiresDifferentWeapons true) #(durationSeconds 10) #(cooldownPerWeaponTypeSeconds 5) #(closeWeaponClasses #(shotgun smg)) #(closeDistanceMetres 15) #(closeAmplification 0.35) #(farWeaponClasses #(rifle marksmanRifle)) #(farDistanceMetres 25) #(farAmplification 0.35) #(midWeaponClasses #(lmg assaultRifle)) #(midDistanceMetres #(15 25)) #(midAmplification 0.10)) 'Swapping between primary and secondary weapons grants class- and range-dependent amplification.') #('vigilance' 'Vigilance' Backpack #(#(totalWeaponDamage 0.25) #(suppressionTrigger damageTaken) #(suppressionSeconds 4)) 'Increases total weapon damage until suppressed by damage taken.') #('shockAndAwe' 'Shock and Awe' Backpack #(#(trigger statusEffectAppliedToEnemy) #(totalGadgetDamage 0.20) #(totalGadgetRepair 0.20) #(durationSeconds 20)) 'Applying a status effect to an enemy temporarily increases Gadget damage and repair.') #('reassigned' 'Reassigned' Chest #(#(specialAmmoRounds 1) #(cooldownSeconds 15)) 'Enemy kills grant random special ammo to the sidearm.') #('trauma' 'Trauma' Chest #(#(headHitStatus blind) #(headHitCooldownSeconds 30) #(chestHitStatus bleed) #(chestHitCooldownSeconds 30)) 'Head hits can apply Blind and chest hits can apply Bleed.') #('madBomber' 'Mad Bomber' Chest #(#(grenadeRadiusIncrease 0.50) #(refundOnGrenadeKill true) #(cookInput holdFire) #(bonusArmorWhileAimingGrenade 0.15)) 'Increases grenade radius, refunds lethal grenades and grants bonus armor while aiming a grenade.') #('efficient' 'Efficient' Chest #(#(trigger armorKitUsed) #(kitRetentionChance 0.50) #(specializationArmorKitBonusIncrease 1.0) #(armingSeconds 10)) 'After arming, Armor Kits can be retained and specialization kit bonuses are increased.') #('entrench' 'Entrench' Chest #(#(trigger headshotFromCover) #(armorFractionBelow 0.30) #(armorRepairFraction 0.20) #(cooldownSeconds 2)) 'Headshots from cover repair armor when below the armor threshold.') #('protectedReload' 'Protected Reload' Chest #(#(condition wearerReloading) #(selfBonusArmorFraction 0.20) #(allyCondition otherAllyReloading) #(allyBonusArmorFractionRange #(0 0.18)) #(allyBonusArmorBasis wearerArmor) #(allyBonusArmorScalingCore armor) #(allyBonusArmorFractionPerCore 0.03)) 'Grants temporary bonus armor to reloading recipients.') #('vanguard' 'Vanguard' Chest #(#(trigger shieldDeployed) #(shieldInvulnerabilitySeconds 5) #(bonusArmorFractionOfWearerArmor 0.45) #(recipients allOtherAllies) #(bonusArmorDurationSeconds 20) #(cooldownSeconds 25)) 'Shield deployment protects the shield and grants other allies temporary bonus armor.') #('empathicResolve' 'Empathic Resolve' Chest #(#(trigger repair) #(affectedDamage #(totalWeaponDamage totalGadgetDamage)) #(allyDamageBonusRange #(0.03 0.15)) #(selfDamageBonusRange #(0.01 0.07)) #(scalesWithUtility true) #(durationSeconds 20)) 'Repairing yourself or an ally temporarily increases their total weapon and Gadget damage.') #('headhunter' 'Headhunter' Chest #(#(trigger headshotKill) #(appliesTo nextWeaponHit) #(windowSeconds 30) #(killingBlowDamageMultiplier 1.25) #(weaponDamageCapMultiplier 8) #(highHeadshotDamageThreshold 1.50) #(highHeadshotWeaponDamageCapMultiplier 12.50)) 'A headshot kill adds capped damage to the next weapon hit.') #('intimidate' 'Intimidate' Chest #(#(condition hasBonusArmor) #(stacksPerSecond 3) #(maximumStacks 9) #(weaponDamageAmplificationPerStack 0.04) #(enemyRadiusMetres 10) #(clearStacksOnBonusArmorLoss true)) 'Bonus Armor builds close-range weapon damage amplification.') #('spark' 'Spark' Chest #(#(trigger enemyDamagedByGadget) #(totalWeaponDamage 0.15) #(durationSeconds 15)) 'Damaging an enemy with a Gadget temporarily increases total weapon damage.') #('energize' 'Energize' Backpack #(#(trigger armorKitUsed) #(gadgetTierIncrease 1) #(durationSeconds 15) #(overchargeAtTier 6) #(cooldownSeconds 60)) 'Using an Armor Kit temporarily grants Utility or triggers Overcharge.') #('focus' 'Focus' Chest #(#(condition aimingThroughScope) #(minimumMagnification 8) #(totalWeaponDamagePerSecond 0.05) #(maximumTotalWeaponDamageBonus 0.50)) 'Sustained aim through a scope of at least 8x increases total weapon damage.') #('gunslinger' 'Gunslinger' Chest #(#(trigger weaponSwap) #(totalWeaponDamage 0.23) #(durationSeconds 5) #(suppressionTrigger weaponSwapWhileActive) #(suppressionSeconds 5)) 'Weapon swaps temporarily increase total weapon damage. Swapping while active suppresses the buff.') #('kineticMomentum' 'Kinetic Momentum' Chest #(#(requiresCombat true) #(gadgetCondition activeOrOffCooldown) #(totalGadgetDamagePerStack 0.015) #(totalGadgetRepairPerStack 0.02) #(maximumStacksPerGadget 15) #(clearStacksOnCooldown true)) 'Gadget stacks increase total Gadget Damage and Repair.') #('explosiveDelivery' 'Explosive Delivery' Chest #(#(trigger thrownGadgetLanded) #(initialDelaySeconds 1.5) #(repeatSeconds 5) #(radiusMetres 5) #(damageBasis concussionGrenade) #(damageFractionRange #(0.25 1.0)) #(damageScalesWithUtility true) #(eligibleGadgets #(remotePulse allTurrets allHives explosiveSeeker clusterSeeker menderSeeker decoy allTraps))) 'Thrown Gadgets can trigger explosions after landing.') #('glassCannon' 'Glass Cannon' Chest #(#(allDamageDealtAmplification 0.25) #(allDamageTakenAmplification 0.5)) 'Amplifies damage dealt and received.') #('spotter' 'Spotter' Chest #(#(totalWeaponDamageAmplification 0.15) #(totalGadgetDamageAmplification 0.15)) 'Amplifies weapon and Gadget damage against pulsed enemies.') #('braced' 'Braced' Chest #(#(weaponHandlingIncrease 0.45)) 'Increases weapon handling while in cover.') #('optimist' 'Optimist' weapon #(#(magazineStep 0.10) #(damagePerStep 0.035)) 'Weapon damage is increased by +3.5% (4.5%) for every 10% ammo missing from the magazine.') #('fastHands' 'Fast Hands' weapon #(#(reloadSpeedPerCriticalHit 0.03) #(maxStacks 40)) 'Each critical hit adds a 3% (5%) reload speed stack, up to 40 stacks.') #('ranger' 'Ranger' weapon #(#(distanceStepMetres 4) #(damageAmplificationPerStep 0.02)) 'Amplifies weapon damage by 2% per 4 m (3 m) between you and the target.') #('preservation' 'Preservation' weapon #(#(armorRepairOnKill 0.10) #(extraArmorRepairOnHeadshotKill 0.10) #(repairSeconds 5)) 'A kill repairs 10% (15%) armor over 5 seconds. A headshot kill adds another 10% (15%) repair.') #('inSync' 'In Sync' weapon #(#(skillDamageOnWeaponHit 0.15) #(weaponDamageOnSkillUseOrHit 0.15) #(durationSeconds 5) #(dualBuffMultiplier 2)) 'Weapon hits grant +15% (+20%) skill damage for 5 seconds. Using a skill or hitting with one grants +15% (+20%) weapon damage for 5 seconds. Both bonuses double while active together.') #('obliterate' 'Obliterate' Chest #(#(weaponDamagePerCriticalHit 0.01) #(durationSeconds 10) #(maxStacks 20)) 'Each critical hit grants 1% total weapon damage for 10 seconds, up to 20 (24) stacks.') #('unbreakable' 'Unbreakable' Chest #(#(armorRepairOnDepletion 0.95) #(cooldownSeconds 60)) 'When armor is depleted, restore 95% (100%) armor. Cooldown is 60 (55) seconds.') #('overwatch' 'Overwatch' Chest #(#(coverSeconds 10) #(squadWeaponDamage 0.12) #(squadSkillDamage 0.12) #(persistsOnCoverToCover true)) 'After 10 (8) seconds in cover, you and your squad gain 12% (14%) total weapon and skill damage while in cover or moving from cover to cover.') #('composure' 'Composure' Backpack #(#(inCoverWeaponDamage 0.15)) 'While in cover, gain 15% (20%) total weapon damage.') #('combinedArms' 'Combined Arms' Backpack #(#(skillDamageOnWeaponHit 0.25) #(durationSeconds 3)) 'Hitting an enemy with a weapon grants 25% (30%) total skill damage for 3 seconds.') #('creepingDeath' 'Creeping Death' Backpack #(#(statusSpreadRadiusMetres 8) #(cooldownSeconds 15)) 'Applying a status effect also applies it to enemies within 8 m (10 m) of the target. Cooldown is 15 (10) seconds.') #('capacitance' 'Capacitance' weapon #(#(maxStacks 40) #(skillDamagePerHitStack 0.015) #(decayDelaySeconds 5) #(decayStacksPerSecond 1) #(weaponDamagePerSkillTier 0.075)) 'Weapon hits build up to 40 stacks of +1.5% skill damage each. After 5 seconds, stacks decay at one per second. Each skill tier grants +7.5% weapon damage.') #('incessantChatter' 'Incessant Chatter' weapon #(#(rateOfFirePerEnemyOnReload 0.25) #(radiusMetres 15) #(maxStacks 5) #(magazineRefillOnKill 0.50)) 'On reload, gain 25% rate of fire per enemy within 15 m, up to five stacks, for that magazine. Kills refill 50% of the magazine.') #('disruptorRounds' 'Disruptor Rounds' weapon #(#(maxStacks 50) #(pulseStacks 1) #(disruptStacks 11) #(disorientStacks 26) #(areaStacks 50) #(radiusMetres 10) #(durationSeconds 5) #(shieldDeploymentTriggers false) #(markedKillTriggers true)) 'Hits mark targets and build up to 50 stacks. Deploying a non-shield skill spends the stacks. At 1 stack, pulse marked targets. At 11, add disrupt. At 26, add disorient. The effects last 5 seconds. At 50 stacks, they also reach enemies within 10 m of marked targets. Killing a marked enemy triggers the effect immediately.') #('septicShock' 'Septic Shock' weapon #(#(venomDurationSeconds 10) #(poisonStacks 2) #(disorientStacks 4) #(shockStacks 6) #(damageTakenStacks 8) #(maxStacks 9) #(additionalDamageTaken 0.20) #(statusDurationScalesWithPelletHits true)) 'Hits apply venom for 10 seconds. Venom poisons at 2 stacks, disorients at 4, and shocks at 6. The target takes 20% more damage from any source at 8 stacks. The debuff refreshes at the 9-stack cap. Status duration scales with the share of pellets that hit.') #('doctorHome' 'Doctor Home' weapon #(#(markSeconds 5) #(groupArmorRepairOnMarkedKill 0.10) #(grantsBonusArmor false)) 'Weapon hits mark enemies for 5 seconds. Killing a marked enemy drops a kit that repairs 10% armor for the group and grants zero bonus armor.') #('electromagneticAccelerator' 'Electromagnetic Accelerator' weapon #(#(minimumChargedDamage 0) #(maximumChargedDamage 1)) 'Hold the trigger to charge the shot. On release, it deals between 0% and 100% weapon damage according to the charge.') #('libertyOrDeath' 'Liberty or Death' weapon #(#(weaponDamagePerHitStack 0.02) #(maxStacks 30) #(shieldRepairPerStackOnHeadshot 0.03)) 'Hits add 2% weapon damage per stack, up to 30 stacks. A headshot spends all stacks to repair 3% shield per stack.') #('pressTheAdvantage' 'Press the Advantage' Chest #(#(requiredPieces 4) #(familyId 'redLotusAssault') #(maxStacks 200) #(highDecayMinimumStacks 101) #(highDecayStacksPerSecond 3)) 'At four Red Lotus Assault pieces, the vest raises the set cap to 200 stacks. Above 100 stacks, three stacks decay per second.') #('riskManagement' 'Risk Management' Backpack #(#(requiredPieces 4) #(familyId 'redLotusAssault') #(damagePerStack 0.009)) 'At four Red Lotus Assault pieces, the backpack raises the damage gained per stack to 0.9%.') #('proliferation' 'Proliferation' Chest #(#(requiredPieces 4) #(familyId 'jupiterTechnologies') #(spreadRadiusMetres 15) #(durationRefreshFraction 0.75)) 'At four Jupiter Technologies pieces, the vest extends the status spread to 15 m and refreshes 75% of the status duration.') #('symptomAggravator' 'Symptom Aggravator' Backpack #(#(requiredPieces 4) #(familyId 'jupiterTechnologies') #(damageAmplificationToStatusTargets 0.30)) 'At four Jupiter Technologies pieces, the backpack amplifies damage you deal to status-affected enemies by 30%.'))
]

{ #category : 'talents' }
CIGameItemTypes class >> talentPoolProfiles [
	^ #(#(assaultRifle 'optimist' 'fastHands' 'preservation' 'inSync') #(smg 'optimist' 'fastHands' 'preservation') #(lmg 'optimist' 'fastHands' 'preservation') #(shotgun 'optimist' 'preservation' 'inSync') #(rifle 'optimist' 'ranger' 'preservation' 'inSync') #(marksmanRifle 'ranger' 'preservation' 'inSync') #(pistol 'optimist' 'preservation' 'inSync') #(vest 'obliterate' 'unbreakable' 'overwatch') #(backpack 'composure' 'combinedArms' 'creepingDeath') #(capacitor 'capacitance') #(chatterbox 'incessantChatter') #(bluescreen 'disruptorRounds') #(scorpio 'septicShock') #(doctorHome 'doctorHome') #(nemesis 'electromagneticAccelerator') #(liberty 'libertyOrDeath') #(redLotusVest 'pressTheAdvantage') #(redLotusBackpack 'riskManagement') #(jupiterVest 'proliferation') #(jupiterBackpack 'symptomAggravator'))
]
