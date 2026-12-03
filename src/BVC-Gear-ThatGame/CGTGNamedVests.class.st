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
CGTGNamedVests >> closer [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Closer'
			brand: #uzinaGetica
			talent: #perfectSpotter.
	self addArmourCoreTo: piece.
	^ piece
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
