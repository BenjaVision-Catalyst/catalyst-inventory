"
Provides the shared settings for replaceable ThatGame weapon modifications.
"
Class {
	#name : 'CGThatGameWeaponMods',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'modification authoring' }
CGThatGameWeaponMods >> weaponMod [
	^ CGItemSpec new
		itemClass: CGMod;
		configure: [ :mod | mod reusable: true ];
		yourself
]
