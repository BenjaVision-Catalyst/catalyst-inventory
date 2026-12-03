"
Authors the named ThatGame Rifles.
"
Class {
	#name : 'CGTGNamedRifles',
	#superclass : 'CGTGNamedWeapons',
	#category : 'BVC-Gear-ThatGame-Rifles',
	#package : 'BVC-Gear-ThatGame-Rifles'
}

{ #category : 'weapons' }
CGTGNamedRifles >> achilles [
	<itemDefinition>
	^ (self namedWeaponOfType: #rifle)
		label: 'Achilles';
		comment: 'A USC variant that rewards destroying weakpoints.';
		addFixed: #weaponDamage magnitude: 97742.5;
		addFixed: #rateOfFire magnitude: 420;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 2.88;
		addFixed: #optimalRange magnitude: 55;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectSoftSpot;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedRifles >> artistsTool [
	<itemDefinition>
	^ (self namedWeaponOfType: #rifle)
		label: 'Artist''s Tool';
		comment: 'A SIG 716 variant that builds Weapon Damage through headshots.';
		addFixed: #weaponDamage magnitude: 125865;
		addFixed: #rateOfFire magnitude: 320;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 2.63;
		addFixed: #optimalRange magnitude: 45;
		addTalent: #perfectRifleman;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedRifles >> bakersDozen [
	<itemDefinition>
	^ (self namedWeaponOfType: #rifle)
		label: 'Baker''s Dozen';
		comment: 'An M1A variant tuned for firing from cover.';
		addFixed: #weaponDamage magnitude: 231346;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.86;
		addFixed: #optimalRange magnitude: 60;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectLuckyShot;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedRifles >> cooler [
	<itemDefinition>
	^ (self namedWeaponOfType: #rifle)
		label: 'Cooler';
		comment: 'A water-spraying rifle that protects allies from hazards.';
		addFixed: #weaponDamage magnitude: 0;
		addFixed: #rateOfFire magnitude: 320;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 3;
		addFixed: #optimalRange magnitude: 60;
		addFixed: #headshotDamage magnitude: 0;
		addTalent: #refreshing;
		lootFrom: #(lootSpecialEventRewards);
		yourself
]

{ #category : 'weapons' }
CGTGNamedRifles >> everlastingGaze [
	<itemDefinition>
	^ (self namedWeaponOfType: #rifle)
		label: 'Everlasting Gaze';
		comment: 'An Mk17 variant that strengthens the next status effect after a headshot.';
		addFixed: #weaponDamage magnitude: 145850;
		addFixed: #rateOfFire magnitude: 275;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.45;
		addFixed: #optimalRange magnitude: 55;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectPerpetuation;
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedRifles >> harmony [
	<itemDefinition>
	^ (self namedWeaponOfType: #rifle)
		label: 'Harmony';
		comment: 'An Mk47 variant that rewards combining weapon and gadget use.';
		addFixed: #weaponDamage magnitude: 124901;
		addFixed: #rateOfFire magnitude: 300;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 1.94;
		addFixed: #optimalRange magnitude: 55;
		addTalent: #perfectlyInSync;
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'talents' }
CGTGNamedRifles >> perfectBoomerang [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Boomerang';
		comment: 'Critical hits have a 75% chance to return one round to the magazine. A returned round gives the next shot 50% increased Weapon Damage.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectBoomerangRule;
		relatedTo: #boomerang;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedRifles >> perfectBoomerangRule [
	<gameplayRuleSpec>
	^ CGTGShotDamageTalents new boomerangRuleWithChance: 0.75 damageBonus: 0.50
]

{ #category : 'talents' }
CGTGNamedRifles >> perfectLuckyShot [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Lucky Shot';
		comment: 'Increases Magazine Capacity by 30%. Missing a shot from cover restores one round to the magazine.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectLuckyShotRule;
		relatedTo: #luckyShot;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedRifles >> perfectLuckyShotRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(magazineCapacity weaponTalentGroup)
		build: [ :capacity :group | 
			CGTGLuckyShotRule
				contributions: {CGStatContribution
							groupBonus: 0.30
							to: capacity
							group: group
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGTGNamedRifles >> perfectPerpetuation [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Perpetuation';
		comment: 'Headshots grant 75% more damage and duration to the next status effect you apply. Cooldown is 16 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectPerpetuationRule;
		relatedTo: #perpetuation;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedRifles >> perfectPerpetuationRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #()
		build: [ CGTGPerpetuationRule new
				bonus: 0.75 cooldown: 16;
				yourself ]
]

{ #category : 'talents' }
CGTGNamedRifles >> perfectRifleman [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Rifleman';
		comment: 'Headshots grant a stack of 11% Weapon Damage for 5 seconds, up to 6 stacks. Each headshot refreshes all stacks.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectRiflemanRule;
		relatedTo: #rifleman;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedRifles >> perfectRiflemanRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			(CGTGStackingWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 0.11
							to: damage
							group: group
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #headshot equals: true};
				durationSeconds: 5;
				maximumStacks: 6;
				refreshesStackExpiry: true;
				yourself ]
]

{ #category : 'talents' }
CGTGNamedRifles >> refreshing [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Refreshing';
		comment: 'Hitting an ally grants one stack, up to 5. One stack expires every 2 seconds. While any stack remains, the ally gains 50% Hazard Protection.';
		scope: 'Allies hit by this weapon';
		addGameplayRule: #refreshingRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedRifles >> refreshingRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(hazardProtection)
		build: [ :attribute | 
			CGTGRefreshingRule
				contributions: {CGStatContribution
							flat: 0.50
							to: attribute
							scope: CGStatScope unrestricted} ]
]

{ #category : 'weapons' }
CGTGNamedRifles >> stageLeft [
	<itemDefinition>
	^ (self namedWeaponOfType: #rifle)
		label: 'Stage Left';
		comment: 'An M1A variant that marks targets damaged by grenades.';
		addFixed: #weaponDamage magnitude: 129179.5;
		addFixed: #rateOfFire magnitude: 320;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.32;
		addFixed: #optimalRange magnitude: 60;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectSledgehammer;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedRifles >> surge [
	<itemDefinition>
	^ (self namedWeaponOfType: #rifle)
		label: 'Surge';
		comment: 'A rifle that boosts gadget damage after a headshot.';
		addFixed: #weaponDamage magnitude: 100615;
		addFixed: #rateOfFire magnitude: 380;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.08;
		addFixed: #optimalRange magnitude: 55;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectSpike;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedRifles >> theVirginian [
	<itemDefinition>
	^ (self namedWeaponOfType: #rifle)
		label: 'The Virginian';
		comment: 'A lever-action rifle that can return rounds to the magazine on critical hits.';
		addFixed: #weaponDamage magnitude: 386988.5;
		addFixed: #rateOfFire magnitude: 100;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 3.46;
		addFixed: #optimalRange magnitude: 35;
		addTalent: #perfectBoomerang;
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedRifles >> trader [
	<itemDefinition>
	^ (self namedWeaponOfType: #rifle)
		label: 'Trader';
		comment: 'An ACR variant tuned for weapon swaps.';
		addFixed: #weaponDamage magnitude: 101828;
		addFixed: #rateOfFire magnitude: 420;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.63;
		addFixed: #optimalRange magnitude: 45;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectBackAndForth;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedRifles >> whisper [
	<itemDefinition>
	^ (self namedWeaponOfType: #rifle)
		label: 'Whisper';
		comment: 'An M16 variant tuned for engaging enemies focused elsewhere.';
		addFixed: #weaponDamage magnitude: 106971;
		addFixed: #rateOfFire magnitude: 400;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.44;
		addFixed: #optimalRange magnitude: 50;
		addTalent: #whisperPerfectlyBehindYou;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGNamedRifles >> whisperPerfectlyBehindYou [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Behind You (Whisper)';
		comment: 'Amplifies Weapon Damage by 20% against enemies targeting someone else or with no target.';
		scope: 'Equipped weapon';
		addGameplayRule: #behindYouRule;
		relatedTo: #behindYou;
		yourself
]
