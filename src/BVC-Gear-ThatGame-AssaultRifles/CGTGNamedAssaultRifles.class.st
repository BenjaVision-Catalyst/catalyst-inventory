"
Authors the ThatGame named assault rifles.
"
Class {
	#name : 'CGTGNamedAssaultRifles',
	#superclass : 'CGTGNamedWeapons',
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'talents' }
CGTGNamedAssaultRifles >> blossomHarvest [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Blossom Harvest';
		comment: 'Amplifies Weapon Damage by 3.3% for each full 10% of the target’s combined armour and health remaining.';
		scope: 'Equipped weapon';
		addGameplayRule: #blossomHarvestRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedAssaultRifles >> blossomHarvestRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGBlossomHarvestRule new
				attribute: damage;
				magnitude: 0.033;
				yourself ]
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> bornGreat [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Born Great';
		comment: 'A military G36 variant that builds accuracy and stability during sustained fire.';
		addFixed: #weaponDamage magnitude: 52564;
		addFixed: #rateOfFire magnitude: 750;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.34;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectStabilize;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> burnOut [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Burn Out';
		comment: 'A FAMAS variant with improved handling after an empty reload.';
		addFixed: #weaponDamage magnitude: 45272.5;
		addFixed: #rateOfFire magnitude: 900;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.49;
		addFixed: #optimalRange magnitude: 26;
		addTalent: #perfectOnEmpty;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> caretaker [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Caretaker';
		comment: 'A G36-pattern rifle tuned for critical-hit builds.';
		addFixed: #weaponDamage magnitude: 52564;
		addFixed: #rateOfFire magnitude: 750;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.34;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectKiller;
		lootFrom: #(lootSpecialEventRewards);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> firstBloom [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'First Bloom';
		comment: 'A PDR variant tuned to open engagements against targets with armour and health remaining.';
		addFixed: #weaponDamage magnitude: 57617.5;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.04;
		addFixed: #optimalRange magnitude: 31;
		addTalent: #blossomHarvest;
		lootFrom: #(lootSpecialEventRewards);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> firstSight [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'First Sight';
		comment: 'An AK-pattern rifle configured for headshot damage.';
		addFixed: #weaponDamage magnitude: 67175;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.8;
		addFixed: #optimalRange magnitude: 27;
		addFixed: #headshotDamage magnitude: 0.85;
		withoutTalents;
		lootFrom: #(lootSpecialEventRewards);
		yourself
]

{ #category : 'talents' }
CGTGNamedAssaultRifles >> futurePerfection [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Future Perfection';
		comment: 'Weapon defeats grant +1 Gadget Tier for 19 seconds, up to 4 stacks. Defeating an enemy at Gadget Tier 6 grants Overcharge for 15 seconds with a 90-second cooldown.';
		scope: 'Equipped weapon and wearer gadgets';
		addGameplayRule: #futurePerfectionRule;
		relatedTo: #futurePerfect;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedAssaultRifles >> futurePerfectionRule [
	<gameplayRuleSpec>
	^ CGTGSupportWeaponTalents new tierRuleWithDuration: 19 maximumStacks: 4
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> gloryDaze [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Glory Daze';
		comment: 'A P416 variant that trades optimal range for stability.';
		addFixed: #weaponDamage magnitude: 47364.5;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.34;
		addFixed: #optimalRange magnitude: 26;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectlyNearSighted;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> goalie [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Goalie';
		comment: 'A FAL-pattern rifle tuned to exploit targets affected by status effects.';
		addFixed: #weaponDamage magnitude: 57646;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 2.14;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectPressurePoint;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> huntsman [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Huntsman';
		comment: 'A FAMAS variant tuned for damage and fire rate after an empty reload.';
		addFixed: #weaponDamage magnitude: 45272.5;
		addFixed: #rateOfFire magnitude: 900;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.49;
		addFixed: #optimalRange magnitude: 26;
		addTalent: #perfectFrenzy;
		lootFrom: #(lootAshCache lootCassieMendoza);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> invisibleHand [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Invisible Hand';
		comment: 'An AUG-pattern rifle tuned for a faster rate of fire.';
		addFixed: #weaponDamage magnitude: 57218;
		addFixed: #rateOfFire magnitude: 680;
		addFixed: #magazineCapacity magnitude: 42;
		addFixed: #reloadTime magnitude: 2.16;
		addFixed: #optimalRange magnitude: 26;
		addTalent: #perfectAllegro;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> kingbreaker [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Kingbreaker';
		comment: 'A TKB-408 variant tuned for engagements with pulsed targets.';
		addFixed: #weaponDamage magnitude: 63508.5;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 1.87;
		addFixed: #optimalRange magnitude: 27;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectFlatline;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> lexington [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Lexington';
		comment: 'A Police M4 variant with increased base damage.';
		addFixed: #weaponDamage magnitude: 48699.5;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.24;
		addFixed: #optimalRange magnitude: 31;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		withoutTalents;
		lootFrom: #(lootSpecialEventRewards);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> lud [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Lud';
		comment: 'An Mk16 variant tuned for builds with gadgets ready to use.';
		addFixed: #weaponDamage magnitude: 59221;
		addFixed: #rateOfFire magnitude: 650;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.02;
		addFixed: #optimalRange magnitude: 31;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectStreamline;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> manic [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Manic';
		comment: 'An AK-pattern rifle configured for repeated empty reloads.';
		addFixed: #weaponDamage magnitude: 64716.5;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.3;
		addFixed: #optimalRange magnitude: 27;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectlyOverflowing;
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> mechanicalAnimal [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Mechanical Animal';
		comment: 'A SIG 556 variant that builds Gadget Tier through weapon defeats.';
		addFixed: #weaponDamage magnitude: 55934.5;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.17;
		addFixed: #optimalRange magnitude: 28;
		addTalent: #futurePerfection;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGNamedAssaultRifles >> perfectAllegro [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Allegro';
		comment: 'Increases Rate of Fire by 15%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectAllegroRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedAssaultRifles >> perfectAllegroRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(rateOfFire weaponTalentGroup)
		build: [ :rateOfFire :group | 
			CGStatModifierRule
				contributions: {CGStatContribution
							groupBonus: 0.15
							to: rateOfFire
							group: group
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGTGNamedAssaultRifles >> perfectOnEmpty [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect On Empty';
		comment: 'Reloading an empty magazine grants 80% Weapon Handling for 10 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectOnEmptyRule;
		relatedTo: #onEmpty;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedAssaultRifles >> perfectOnEmptyRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponHandling)
		build: [ :weaponHandling | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							flat: 0.80
							to: weaponHandling
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponReloaded;
				conditions: {CGEventCondition fact: #roundsBeforeReload equals: 0};
				durationSeconds: 10;
				yourself ]
]

{ #category : 'talents' }
CGTGNamedAssaultRifles >> perfectOptimist [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Optimist';
		comment: 'Increases Weapon Damage by 4.5% for each full 10% of the magazine spent.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectOptimistRule;
		relatedTo: #optimist;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedAssaultRifles >> perfectOptimistRule [
	<gameplayRuleSpec>
	^ CGTGBallisticTalents new optimistRuleWithBonus: 0.045
]

{ #category : 'talents' }
CGTGNamedAssaultRifles >> perfectlyAccurate [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Accurate';
		comment: 'Increases Accuracy by 80%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyAccurateRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedAssaultRifles >> perfectlyAccurateRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(accuracy)
		build: [ :accuracy | 
			CGStatModifierRule
				contributions: {CGStatContribution
							flat: 0.80
							to: accuracy
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGTGNamedAssaultRifles >> perfectlyCloseAndPersonal [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Close & Personal';
		comment: 'Defeating an enemy within 7 metres grants 38% Weapon Damage for 10 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyCloseAndPersonalRule;
		relatedTo: #closeAndPersonal;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedAssaultRifles >> perfectlyCloseAndPersonalRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :weaponDamage :group | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 0.38
							to: weaponDamage
							group: group
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #defeatedTarget equals: true.
						CGEventCondition fact: #distanceMetres atMost: 7};
				durationSeconds: 10;
				yourself ]
]

{ #category : 'talents' }
CGTGNamedAssaultRifles >> perfectlyIgnited [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Ignited';
		comment: 'Amplifies Weapon Damage by 30% against burning enemies. After defeating 3 enemies with this weapon, the next hit applies Burn.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyIgnitedRule;
		relatedTo: #ignited;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedAssaultRifles >> perfectlyIgnitedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.30;
				status: #burn afterKills: 3;
				yourself ]
]

{ #category : 'talents' }
CGTGNamedAssaultRifles >> perfectlyNearSighted [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Near Sighted';
		comment: 'Increases Stability by 100% and reduces Optimal Range by 35%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyNearSightedRule;
		relatedTo: #nearSighted;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedAssaultRifles >> perfectlyNearSightedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(stability optimalRange weaponTalentGroup)
		build: [ :stability :optimalRange :group | 
			CGStatModifierRule
				contributions: {CGStatContribution
							flat: 1.0
							to: stability
							scope: CGStatScope equippedItem.
						CGStatContribution
							groupBonus: -0.35
							to: optimalRange
							group: group
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGTGNamedAssaultRifles >> perfectlyOverflowing [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Overflowing';
		comment: 'Every second reload from empty doubles this weapon''s base magazine capacity.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyOverflowingRule;
		relatedTo: #overflowing;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedAssaultRifles >> perfectlyOverflowingRule [
	<gameplayRuleDefinition>
	^ CGTGOverflowingRule new
		reloadThreshold: 2 baseCapacityMultiplier: 2;
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> pyromaniac [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Pyromaniac';
		comment: 'An M4 variant tuned for engagements with burning enemies.';
		addFixed: #weaponDamage magnitude: 46917.5;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.24;
		addFixed: #optimalRange magnitude: 31;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectlyIgnited;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> savageWolverine [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Savage Wolverine';
		comment: 'A Honey Badger variant that rewards close-range defeats.';
		addFixed: #weaponDamage magnitude: 51271;
		addFixed: #rateOfFire magnitude: 800;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.06;
		addFixed: #optimalRange magnitude: 28;
		addTalent: #perfectlyCloseAndPersonal;
		lootFrom: #(lootFirewallFieldResearch);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> shieldSplinterer [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Shield Splinterer';
		comment: 'An F2000-pattern rifle that gains damage as its magazine empties.';
		addFixed: #weaponDamage magnitude: 49104;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.4;
		addFixed: #optimalRange magnitude: 31;
		addTalent: #perfectOptimist;
		lootFrom: #(lootIvoryCache lootCassieMendoza);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> testSubject [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'Test Subject';
		comment: 'A PDR variant that rewards alternating weapon and gadget use.';
		addFixed: #weaponDamage magnitude: 57617.5;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.04;
		addFixed: #optimalRange magnitude: 31;
		addTalent: #perfectlyInSync;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> theArchivist [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'The Archivist';
		comment: 'An ACR-E pattern rifle tuned for ranged engagements.';
		addFixed: #weaponDamage magnitude: 58896.5;
		addFixed: #rateOfFire magnitude: 650;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 1.91;
		addFixed: #optimalRange magnitude: 31;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectRanger;
		lootFrom: #(lootLibraryOfCongressClassifiedMission);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> theDrill [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'The Drill';
		comment: 'A Carbine 7 variant that rewards switching from long- to short-range engagements.';
		addFixed: #weaponDamage magnitude: 49790;
		addFixed: #rateOfFire magnitude: 790;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.02;
		addFixed: #optimalRange magnitude: 28;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectPrecisionStrike;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedAssaultRifles >> theRailsplitter [
	<itemDefinition>
	^ (self namedWeaponOfType: #assaultRifle)
		label: 'The Railsplitter';
		comment: 'A CTAR-21 variant tuned for accuracy.';
		addFixed: #weaponDamage magnitude: 44802;
		addFixed: #rateOfFire magnitude: 900;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.39;
		addFixed: #optimalRange magnitude: 32;
		addTalent: #perfectlyAccurate;
		lootFrom: #(lootDarkZone);
		yourself
]
