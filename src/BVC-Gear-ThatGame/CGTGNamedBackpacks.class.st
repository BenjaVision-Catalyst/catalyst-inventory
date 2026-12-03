"
Declares named backpacks and their fixed talents.
"
Class {
	#name : 'CGTGNamedBackpacks',
	#superclass : 'CGTGBrandGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> anarchistsCookbook [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Anarchist''s Cookbook'
			brand: #golanGear
			talent: #perfectlyWicked.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone lootDarkZone lootVivianConleyStoryBoss);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> axel [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Axel'
			brand: #shinyMonkey
			talent: #perfectEnergize.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> backbone [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Backbone'
			brand: #lengmo
			talent: #perfectlyUnstoppableForce.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> backpackNamed: aLabel brand: aBrand talent: aTalent [
	^ (self pieceNamed: aLabel type: #backpack)
		comment: 'A named brand backpack that always comes with its listed talent.';
		setMembership: aBrand;
		allowedTiers: {CGItemTier highEnd};
		addTalent: aTalent;
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> batteryPack [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Battery Pack'
			brand: #empressInternational
			talent: #perfectlyCalculated.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> bulldog [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Bulldog'
			brand: #royalWorks
			talent: #perfectComposure.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> capn [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Cap''n'
			brand: #imminenceArmaments
			talent: #perfectLeadership.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> devilsDue [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Devil''s Due'
			brand: #ceskaVyroba
			talent: #perfectClutch.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> festiveDelivery [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Festive Delivery'
			brand: #grupoSombra
			talent: #fireworksShow.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootSpecialEventHoarder);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> forceMultiplier [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Force Multiplier'
			brand: #hanaU
			talent: #perfectCombinedArms.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> hermano [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Hermano'
			brand: #brazosDeArcabuz
			talent: #perfectOverclock.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> lavoisier [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Lavoisier'
			brand: #electrique
			talent: #perfectGalvanize.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> liquidEngineer [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Liquid Engineer'
			brand: #belstoneArmory
			talent: #perfectBloodsucker.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> matador [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Matador'
			brand: #walkerHarris
			talent: #perfectAdrenalineRush.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> mommaBadger [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Momma Badger'
			brand: #edelweiss
			talent: #perfectSafeguard.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> percussiveMaintenance [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Percussive Maintenance'
			brand: #alpsSummit
			talent: #perfectTechSupport.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> proxy [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Proxy'
			brand: #palisadeSteelworks
			talent: #perfectlyTamperProof.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> strategicAlignment [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Strategic Alignment'
			brand: #chinaLight
			talent: #perfectShockAndAwe.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> theCourier [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'The Courier'
			brand: #habsburgGuard
			talent: #perfectCreepingDeath.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> theGift [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'The Gift'
			brand: #providenceDefense
			talent: #perfectVigilance.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> theSetup [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'The Setup'
			brand: #uzinaGetica
			talent: #perfectlyOpportunistic.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named backpacks' }
CGTGNamedBackpacks >> vigil [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Vigil'
			brand: #legatus
			talent: #perfectVersatile.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]
