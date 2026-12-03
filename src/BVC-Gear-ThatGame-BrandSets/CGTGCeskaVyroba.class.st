Class {
	#name : 'CGTGCeskaVyroba',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'talents' }
CGTGCeskaVyroba >> bewildered [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Bewildered';
		comment: 'Redirects 50% of weapon damage to one other enemy within 30 metres. The original target takes the full hit when no other enemy is eligible or the hit is against an Armor Plate.';
		scope: 'Equipped kneepads';
		addGameplayRule: #bewilderedRule;
		yourself
]

{ #category : 'talent rules' }
CGTGCeskaVyroba >> bewilderedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGBewilderedRule new ]
]

{ #category : 'brand sets' }
CGTGCeskaVyroba >> ceskaVyroba [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Česká Výroba s.r.o.'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.08 to: #criticalHitChance}
			pvp: {CGSetStatSpec flat: 0.06 to: #criticalHitChance};
		bonusAt: 2
			pve: (self weaponDamage: 0.24 for: #shotgun)
			pvp: (self weaponDamage: 0.12 for: #shotgun);
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.3 to: #hazardProtection}
			pvp: {CGSetStatSpec flat: 0.4 to: #hazardProtection};
		yourself
]

{ #category : 'named backpacks' }
CGTGCeskaVyroba >> devilsDue [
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

{ #category : 'talents' }
CGTGCeskaVyroba >> perfectClutch [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Clutch';
		comment: 'In PvE, critical hits repair 2.5% of missing armor while below 20% armor. After a defeat, critical hits can repair at any armor level for 4 seconds plus 1 second per Weapon Damage core, up to 10 seconds. In PvP, critical hits repair 4% of missing armor below 25% armor or for 6 seconds after a defeat.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectClutchRule;
		relatedTo: #clutch;
		yourself
]

{ #category : 'talent rules' }
CGTGCeskaVyroba >> perfectClutchRule [
	<gameplayRuleSpec>
	^ CGTGBackpackArmorTalents new clutchPve: #(20 0.025 4) pvp: #(25 0.04 6)
]

{ #category : 'named gear' }
CGTGCeskaVyroba >> turmoil [
	<itemDefinition>
	| piece |
	piece := self
			named: 'Turmoil'
			type: #kneepads
			brand: #ceskaVyroba.
	self addPresetWeaponDamageCoreTo: piece.
	piece
		addPresetMinor: #criticalHitDamage magnitude: 0.12;
		addPresetMinor: #criticalHitChance magnitude: 0.06;
		addTalent: #bewildered.
	^ piece
		lootFrom: #(lootAprilFoolsEvent);
		yourself
]
