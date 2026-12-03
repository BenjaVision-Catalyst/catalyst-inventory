"
Builds the ThatGame catalog from source using the Gear authoring API and validates it for publication.
"
Class {
	#name : 'CGThatGameCatalog',
	#superclass : 'CGCatalog',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'catalog building' }
CGThatGameCatalog class >> buildCatalog [
	^ CGCatalogBuilder build: self from: self definitionSources
]

{ #category : 'catalog building' }
CGThatGameCatalog class >> definitionSources [
	^ {CGThatGameAttributes new.
		CGThatGameSharedDefinitions new.
		CGThatGameAssaultRifles new.
		CGThatGameLightMachineGuns new.
		CGThatGameSubmachineGuns new.
		CGThatGameShotguns new.
		CGThatGameRifles new.
		CGThatGameMarksmanRifles new.
		CGThatGamePistols new.
		CGThatGameWeaponModTypes new.
		CGThatGameWeaponModStats new.
		CGThatGameOpticsMods new.
		CGThatGameMagazineMods new.
		CGThatGameMuzzleMods new.
		CGThatGameUnderbarrelMods new.
		CGThatGameWeaponGadgetMods new.
		CGThatGameBallisticTalents new.
		CGThatGameHandlingTalents new.
		CGThatGameWeaponTalentPools new}
]

{ #category : 'catalog publishing' }
CGThatGameCatalog >> sealForRelease [
	self isCatalogSealed ifFalse: [ self validate ].
	^ super sealForRelease
]
