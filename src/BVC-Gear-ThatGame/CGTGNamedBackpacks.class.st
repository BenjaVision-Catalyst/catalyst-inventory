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
CGTGNamedBackpacks >> bulldog [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Bulldog'
			brand: #royalWorks
			talent: #perfectComposure.
	self addWeaponDamageCoreTo: piece.
	^ piece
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
]
