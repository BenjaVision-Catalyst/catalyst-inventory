Class {
	#name : 'CGTGTactical511',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named gear' }
CGTGTactical511 >> deathgrips [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Deathgrips'
			type: #gloves
			brand: #tactical511.
	self addArmourCoreTo: piece.
	piece addPresetMinor: #armourOnKill magnitude: 0.1.
	self addBasicMinorTo: piece excluding: nil.
	piece addGameplayRule: #wearableArmourOnKillRule.
	^ piece
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'brand sets' }
CGTGTactical511 >> tactical511 [
	<itemSetDefinition>
	^ (self
		brandNamed: '5.11 Tactical'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.12 to: #protectionFromElites}
			pvp: {CGSetStatSpec flat: 0.1 to: #protectionFromElites};
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 1
						to: #threat
						group: #threatGroup};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.3 to: #hazardProtection}
			pvp: {CGSetStatSpec flat: 0.4 to: #hazardProtection};
		yourself
]
