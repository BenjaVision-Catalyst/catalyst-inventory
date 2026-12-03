"
Provides the shared settings for replaceable ThatGame weapon modifications.
"
Class {
	#name : 'CGTGWeaponMods',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'modification authoring' }
CGTGWeaponMods >> weaponMod [
	^ CGItemSpec new
		itemClass: CGMod;
		configure: [ :mod | mod reusable: true ];
		yourself
]
