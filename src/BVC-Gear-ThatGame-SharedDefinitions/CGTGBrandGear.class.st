"
Provides common declarations for regular brand gear.
"
Class {
	#name : 'CGTGBrandGear',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'catalog building' }
CGTGBrandGear >> addAllCoresTo: piece [
	self
		addWeaponDamageCoreTo: piece;
		addArmourCoreTo: piece;
		addUtilityCoreTo: piece
]

{ #category : 'gear core' }
CGTGBrandGear >> addArmourCoreTo: aPiece [
	aPiece
		addMajor: #armour
		minimum: self armourCoreBounds first
		maximum: self armourCoreBounds second
]

{ #category : 'brand pieces' }
CGTGBrandGear >> addBasicMinorTo: aPiece excluding: anAttributeName [
	aPiece
		addMinorPool: #gearMinorAttributes
		maximums: (self minorAttributeMaximums
				reject: [ :entry | entry key == anAttributeName ])
		excludingMajor: true
]

{ #category : 'catalog building' }
CGTGBrandGear >> addGearCoreChoiceTo: aPiece [
	aPiece
		addMajorPool: #gearCoreAttributes
		bounds: {#weaponDamageBonus -> self weaponDamageCoreBounds.
				#armour -> self armourCoreBounds.
				#utility -> #(1 1)}
]

{ #category : 'catalog building' }
CGTGBrandGear >> addMinorFrom: aPool allowing: someAttributes to: aPiece [
	aPiece
		addMinorPool: aPool
		maximums: (self minorAttributeMaximums
				select: [ :entry | someAttributes includes: entry key ])
		excludingMajor: true
]

{ #category : 'gear core' }
CGTGBrandGear >> addUtilityCoreTo: aPiece [
	aPiece addFixed: #utility magnitude: 1
]

{ #category : 'gear core' }
CGTGBrandGear >> addWeaponDamageCoreTo: aPiece [
	aPiece
		addMajor: #weaponDamageBonus
		minimum: self weaponDamageCoreBounds first
		maximum: self weaponDamageCoreBounds second
]

{ #category : 'catalog building' }
CGTGBrandGear >> armourCoreBounds [
	^ #(16594 170000)
]

{ #category : 'brand pieces' }
CGTGBrandGear >> brandNamed: aLabel configureCore: aBlock [
	| brand |
	brand := CGItemSetSpec brand
			label: aLabel;
			comment: 'Wear pieces from this brand to earn its set bonuses.';
			yourself.
	#(#(mask 'Mask') #(chest 'Vest') #(backpack 'Backpack') #(gloves 'Gloves') #(kneepads 'Kneepads'))
		do: [ :slot | 
			| piece |
			piece := self pieceNamed: aLabel , ' ' , slot second type: slot first.
			aBlock value: piece.
			brand addPiece: piece ].
	^ brand
]

{ #category : 'stat contributions' }
CGTGBrandGear >> gadgetEfficiency: aFraction [
	^ {CGSetStatSpec flat: aFraction to: #gadgetEfficiency.
		CGSetStatSpec
			groupBonus: aFraction
			to: #gadgetDamage
			group: #gadgetBonusGroup.
		CGSetStatSpec
			groupBonus: aFraction
			to: #gadgetRepair
			group: #gadgetBonusGroup.
		CGSetStatSpec
			groupBonus: aFraction
			to: #gadgetDuration
			group: #gadgetDurabilityGroup.
		CGSetStatSpec
			groupBonus: aFraction
			to: #gadgetHealth
			group: #gadgetDurabilityGroup.
		CGSetStatSpec flat: aFraction to: #gadgetHaste.
		CGSetStatSpec flat: aFraction to: #statusEffects}
]

{ #category : 'catalog building' }
CGTGBrandGear >> gearCoreAttributes [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGAttributePool;
		label: 'Gear Core Attributes';
		members: #(weaponDamageBonus armour utility);
		yourself
]

{ #category : 'catalog building' }
CGTGBrandGear >> gearDefensiveMinorAttributeNames [
	^ #(armourRegeneration explosiveResistance hazardProtection health)
]

{ #category : 'catalog building' }
CGTGBrandGear >> gearDefensiveMinorAttributes [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGAttributePool;
		label: 'Gear Defensive Minor Attributes';
		members: self gearDefensiveMinorAttributeNames;
		yourself
]

{ #category : 'attributes' }
CGTGBrandGear >> gearMinorAttributes [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGAttributePool;
		label: 'Gear Minor Attributes';
		members: (self minorAttributeMaximums collect: #key);
		yourself
]

{ #category : 'sockets' }
CGTGBrandGear >> gearModInterface [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Gear Mod';
		yourself
]

{ #category : 'brand pieces' }
CGTGBrandGear >> gearNamed: aLabel type: aTypeName [
	^ self
		gearNamed: aLabel
		type: aTypeName
		withModSocket: (#(mask chest backpack) includes: aTypeName)
]

{ #category : 'catalog building' }
CGTGBrandGear >> gearNamed: aLabel type: aTypeName withModSocket: hasModSocket [
	| piece |
	piece := CGItemSpec new
			itemClass: CGGear;
			label: aLabel;
			comment: 'A wearable piece of equipment.';
			type: aTypeName;
			yourself.
	hasModSocket ifTrue: [ piece addSocket: CGTGGearMods socket ].
	#(gearArmourRule gearArmourRegenerationRule gearCriticalHitChanceRule gearCriticalHitDamageRule gearExplosiveResistanceRule gearHazardProtectionRule gearHeadshotDamageRule gearHealthRule gearGadgetHasteRule gearStatusEffectsRule gearWeaponHandlingRule gearGadgetDamageBonusRule gearGadgetRepairBonusRule gearUtilityRule gearWeaponDamageBonusRule)
		do: [ :rule | piece addGameplayRule: rule ].
	^ piece
]

{ #category : 'catalog building' }
CGTGBrandGear >> gearOffensiveMinorAttributeNames [
	^ #(criticalHitChance criticalHitDamage headshotDamage weaponHandling)
]

{ #category : 'catalog building' }
CGTGBrandGear >> gearOffensiveMinorAttributes [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGAttributePool;
		label: 'Gear Offensive Minor Attributes';
		members: self gearOffensiveMinorAttributeNames;
		yourself
]

{ #category : 'attributes' }
CGTGBrandGear >> minorAttributeMaximums [
	^ {#armourRegeneration -> 4925.
		#criticalHitChance -> 0.06.
		#criticalHitDamage -> 0.12.
		#explosiveResistance -> 0.1.
		#hazardProtection -> 0.1.
		#headshotDamage -> 0.1.
		#health -> 18935.
		#gadgetRepairBonus -> 0.2.
		#gadgetDamageBonus -> 0.1.
		#gadgetHaste -> 0.12.
		#statusEffects -> 0.1.
		#weaponHandling -> 0.08}
]

{ #category : 'brand pieces' }
CGTGBrandGear >> pieceNamed: aLabel type: aTypeName [
	| piece |
	piece := self gearNamed: aLabel type: aTypeName.
	self addBasicMinorTo: piece excluding: nil.
	self addBasicMinorTo: piece excluding: nil.
	^ piece
]

{ #category : 'stat contributions' }
CGTGBrandGear >> weaponDamage: aFraction for: aWeaponType [
	^ {(CGSetStatSpec
			groupBonus: aFraction
			to: #weaponDamage
			group: #weaponDamageGroup)
			sourceType: aWeaponType;
			yourself}
]

{ #category : 'catalog building' }
CGTGBrandGear >> weaponDamageCoreBounds [
	^ #(0.015 0.15)
]
