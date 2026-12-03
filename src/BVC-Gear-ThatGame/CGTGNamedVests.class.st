"
Declares named chest pieces and their fixed talents.
"
Class {
	#name : 'CGTGNamedVests',
	#superclass : 'CGTGBrandGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'named vests' }
CGTGNamedVests >> benefactor [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Benefactor'
			brand: #edelweiss
			talent: #perfectEmpathicResolve.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> bober [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Bober'
			brand: #zwiadowka
			talent: #perfectEntrench.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> caesarsGuard [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Caesar''s Guard'
			brand: #empressInternational
			talent: #perfectlySkilled.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> carpenter [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Carpenter'
			brand: #lengmo
			talent: #perfectlyMadBomber.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> chainkiller [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Chainkiller'
			brand: #walkerHarris
			talent: #perfectHeadhunter.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> cherished [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Cherished'
			brand: #habsburgGuard
			talent: #perfectTrauma.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> closer [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Closer'
			brand: #uzinaGetica
			talent: #perfectSpotter.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> combustor [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Combustor'
			brand: #palisadeSteelworks
			talent: #perfectlyExplosiveDelivery.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> doorKickersKnock [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Door-Kicker’s Knock'
			brand: #grupoSombra
			talent: #perfectSpark.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> equalizer [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Equalizer'
			brand: #unitAlloys
			talent: #perfectObliterate.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> everydayCarrier [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Everyday Carrier'
			brand: #belstoneArmory
			talent: #perfectlyEfficient.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> ferociousCalm [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Ferocious Calm'
			brand: #fenrisGroup
			talent: #perfectOverwatch.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> henri [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Henri'
			brand: #electrique
			talent: #perfectCompanion.
	self addUtilityCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> hunterKiller [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Hunter-Killer'
			brand: #golanGear
			talent: #perfectIntimidate.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootOffWhiteCache lootCassieMendoza);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> impetus [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Impetus'
			brand: #wyvernWear
			talent: #perfectKineticMomentum.
	self addUtilityCoreTo: piece.
	^ piece
]

{ #category : 'named vests' }
CGTGNamedVests >> pointman [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Pointman'
			brand: #gilaGuard
			talent: #perfectVanguard.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone lootJamesDragovStoryBoss);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> pristineExample [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Pristine Example'
			brand: #airaldiHoldings
			talent: #perfectFocus.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> robin [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Robin'
			brand: #royalWorks
			talent: #perfectGunslinger.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> sleight [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Sleight'
			brand: #urbanLookout
			talent: #perfectProtectedReload.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> theSacrifice [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'The Sacrifice'
			brand: #providenceDefense
			talent: #perfectGlassCannon.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> vedmedytsyaVest [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Vedmedytsya Vest'
			brand: #petrovDefense
			talent: #perfectBraced.
	self addWeaponDamageCoreTo: piece.
	^ piece
		lootFrom: #(lootCraftingRewards);
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> vestNamed: aLabel brand: aBrand talent: aTalent [
	^ (self pieceNamed: aLabel type: #chest)
		comment: 'A named brand vest that always comes with its listed talent.';
		setMembership: aBrand;
		allowedTiers: {CGItemTier highEnd};
		addTalent: aTalent;
		yourself
]

{ #category : 'named vests' }
CGTGNamedVests >> zeroFs [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Zero F’s'
			brand: #badgerTuff
			talent: #perfectUnbreakable.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]
