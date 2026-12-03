Class {
	#name : 'CGTGHabsburgGuard',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named vests' }
CGTGHabsburgGuard >> cherished [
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

{ #category : 'brand sets' }
CGTGHabsburgGuard >> habsburgGuard [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Habsburg Guard'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.13 to: #headshotDamage}
			pvp: {CGSetStatSpec flat: 0.06 to: #headshotDamage};
		bonusAt: 2
			pve: (self weaponDamage: 0.24 for: #marksmanRifle)
			pvp: (self weaponDamage: 0.1 for: #marksmanRifle);
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.25 to: #statusEffects}
			pvp: {CGSetStatSpec flat: 0.12 to: #statusEffects};
		yourself
]

{ #category : 'talents' }
CGTGHabsburgGuard >> perfectCreepingDeath [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Creeping Death';
		comment: 'Applying a status effect to an enemy also applies it to other enemies within 10 metres of that target. Cooldown is 10 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectCreepingDeathRule;
		relatedTo: #creepingDeath;
		yourself
]

{ #category : 'talent rules' }
CGTGHabsburgGuard >> perfectCreepingDeathRule [
	<gameplayRuleSpec>
	^ CGTGBackpackSupportTalents new creepingDeathRadius: 10 cooldown: 10
]

{ #category : 'talents' }
CGTGHabsburgGuard >> perfectTrauma [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Trauma';
		comment: 'Head hits apply Blind. Chest hits apply Bleed. Each effect has a separate 20-second cooldown in PvE or 25-second cooldown in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectTraumaRule;
		relatedTo: #trauma;
		yourself
]

{ #category : 'talent rules' }
CGTGHabsburgGuard >> perfectTraumaRule [
	<gameplayRuleDefinition>
	^ CGTGTraumaRule new
		pve: 20 pvp: 25;
		yourself
]

{ #category : 'named backpacks' }
CGTGHabsburgGuard >> theCourier [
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
