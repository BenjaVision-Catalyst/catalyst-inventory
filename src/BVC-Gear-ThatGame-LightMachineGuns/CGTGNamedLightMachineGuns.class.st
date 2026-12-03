"
Authors ThatGame's named light machine guns.
"
Class {
	#name : 'CGTGNamedLightMachineGuns',
	#superclass : 'CGTGNamedWeapons',
	#category : 'BVC-Gear-ThatGame-LightMachineGuns',
	#package : 'BVC-Gear-ThatGame-LightMachineGuns'
}

{ #category : 'weapons' }
CGTGNamedLightMachineGuns >> bellringer [
	<itemDefinition>
	^ (self namedWeaponOfType: #lightMachineGun)
		label: 'Bellringer';
		comment: 'An Infantry MG5 variant with a festive firing cue.';
		addFixed: #weaponDamage magnitude: 52333.5;
		addFixed: #rateOfFire magnitude: 800;
		addFixed: #magazineCapacity magnitude: 50;
		addFixed: #reloadTime magnitude: 3.01;
		addFixed: #optimalRange magnitude: 35;
		addFixed: #headshotDamage magnitude: 0.66;
		withoutTalents;
		addGameplayRule: #bellringerFiringCue;
		lootFrom: #(lootSpecialEventRewards);
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedLightMachineGuns >> bellringerFiringCue [
	<gameplayRuleDefinition>
	^ CGTGBellringerRule new
]

{ #category : 'weapons' }
CGTGNamedLightMachineGuns >> bigShow [
	<itemDefinition>
	^ (self namedWeaponOfType: #lightMachineGun)
		label: 'Big Show';
		comment: 'An MG5 variant tuned for engagements with shocked targets.';
		addFixed: #weaponDamage magnitude: 54322;
		addFixed: #rateOfFire magnitude: 800;
		addFixed: #magazineCapacity magnitude: 50;
		addFixed: #reloadTime magnitude: 2.96;
		addFixed: #optimalRange magnitude: 35;
		addTalent: #perfectThunderStrike;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedLightMachineGuns >> blackFriday [
	<itemDefinition>
	^ (self namedWeaponOfType: #lightMachineGun)
		label: 'Black Friday';
		comment: 'An M249 variant that trades stability and accuracy for weapon damage.';
		addFixed: #weaponDamage magnitude: 48300;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 4.54;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectlyUnhinged;
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedLightMachineGuns >> carnage [
	<itemDefinition>
	^ (self namedWeaponOfType: #lightMachineGun)
		label: 'Carnage';
		comment: 'A NEGEV variant tuned for engagements with bleeding targets.';
		addFixed: #weaponDamage magnitude: 54604;
		addFixed: #rateOfFire magnitude: 750;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 4;
		addFixed: #optimalRange magnitude: 40;
		addTalent: #perfectSadist;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedLightMachineGuns >> cricket [
	<itemDefinition>
	^ (self namedWeaponOfType: #lightMachineGun)
		label: 'Cricket';
		comment: 'A high-capacity GR9 variant that rewards switching from long- to short-range engagements.';
		addFixed: #weaponDamage magnitude: 49480;
		addFixed: #rateOfFire magnitude: 750;
		addFixed: #magazineCapacity magnitude: 200;
		addFixed: #reloadTime magnitude: 3.63;
		addFixed: #optimalRange magnitude: 35;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #hkGr9BuiltInScope;
		addTalent: #perfectPrecisionStrike;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedLightMachineGuns >> dare [
	<itemDefinition>
	^ (self namedWeaponOfType: #lightMachineGun)
		label: 'Dare';
		comment: 'A high-capacity GR9 variant tuned for engagements with pulsed targets.';
		addFixed: #weaponDamage magnitude: 49480;
		addFixed: #rateOfFire magnitude: 750;
		addFixed: #magazineCapacity magnitude: 200;
		addFixed: #reloadTime magnitude: 3.63;
		addFixed: #optimalRange magnitude: 35;
		addFactorySocket: 'Fixed Optic'
			interface: #fixedOptic
			mod: #hkGr9BuiltInScope;
		addTalent: #perfectFlatline;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedLightMachineGuns >> gearShift [
	<itemDefinition>
	^ (self namedWeaponOfType: #lightMachineGun)
		label: 'Gear Shift';
		comment: 'An MK46 variant that changes its damage and fire rate through the magazine.';
		addFixed: #weaponDamage magnitude: 48300;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 4.54;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectlyMeasured;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedLightMachineGuns >> goodTimes [
	<itemDefinition>
	^ (self namedWeaponOfType: #lightMachineGun)
		label: 'Good Times';
		comment: 'An M60 variant that reloads faster after critical hits.';
		addFixed: #weaponDamage magnitude: 65234;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 3.85;
		addFixed: #optimalRange magnitude: 40;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectFastHands;
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedLightMachineGuns >> newReliable [
	<itemDefinition>
	^ (self namedWeaponOfType: #lightMachineGun)
		label: 'New Reliable';
		comment: 'An RPK variant tuned for improved weapon handling.';
		addFixed: #weaponDamage magnitude: 71538;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 40;
		addFixed: #reloadTime magnitude: 2.86;
		addFixed: #optimalRange magnitude: 30;
		addTalent: #perfectlyOptimized;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGNamedLightMachineGuns >> perfectFastHands [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Fast Hands';
		comment: 'Each critical hit adds a stack of 5% Reload Speed, up to 40 stacks.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectFastHandsRule;
		relatedTo: #fastHands;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedLightMachineGuns >> perfectFastHandsRule [
	<gameplayRuleSpec>
	^ CGTGFastHandsTalents new fastHandsRuleWithBonus: 0.05
]

{ #category : 'talents' }
CGTGNamedLightMachineGuns >> perfectOverwhelm [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Overwhelm';
		comment: 'Suppressing a previously unsuppressed enemy grants a stack of 12% Weapon Damage for 12 seconds. Up to 4 stacks can be active, each with its own timer.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectOverwhelmRule;
		relatedTo: #overwhelm;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedLightMachineGuns >> perfectOverwhelmRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			(CGTGStackingWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 0.12
							to: damage
							group: group
							scope: CGStatScope equippedItem})
				triggerEvent: #enemySuppressed;
				conditions: {CGEventCondition fact: #previouslySuppressed equals: false};
				durationSeconds: 12;
				maximumStacks: 4;
				refreshesStackExpiry: false;
				yourself ]
]

{ #category : 'talents' }
CGTGNamedLightMachineGuns >> perfectSadist [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Sadist';
		comment: 'Increases Weapon Damage by 35% against bleeding enemies. After defeating 3 enemies with this weapon, the next hit applies Bleed.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectSadistRule;
		relatedTo: #sadist;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedLightMachineGuns >> perfectSadistRule [
	<gameplayRuleSpec>
	^ CGTGStatusWeaponTalents new sadistRuleWithBonus: 0.35 afterKills: 3
]

{ #category : 'talents' }
CGTGNamedLightMachineGuns >> perfectlyOptimized [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Optimized';
		comment: 'Increases Weapon Handling by 40%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyOptimizedRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedLightMachineGuns >> perfectlyOptimizedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponHandling)
		build: [ :weaponHandling | 
			CGStatModifierRule
				contributions: {CGStatContribution
							flat: 0.40
							to: weaponHandling
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGTGNamedLightMachineGuns >> perfectlySteadyHanded [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Steady Handed';
		comment: 'Each hit adds a stack of 1% Accuracy and 1% Stability. At 75 stacks, consume them to refill the magazine.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlySteadyHandedRule;
		relatedTo: #steadyHanded;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedLightMachineGuns >> perfectlySteadyHandedRule [
	<gameplayRuleSpec>
	^ CGTGSteadyHandedTalents new steadyHandedRuleWithRefillAt: 75
]

{ #category : 'talents' }
CGTGNamedLightMachineGuns >> perfectlyUnhinged [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Unhinged';
		comment: 'Increases Weapon Damage by 22% and reduces both Stability and Accuracy by 25%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyUnhingedRule;
		relatedTo: #unhinged;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedLightMachineGuns >> perfectlyUnhingedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage stability accuracy weaponDamageGroup)
		build: [ :weaponDamage :stability :accuracy :group | 
			CGStatModifierRule
				contributions: {CGStatContribution
							groupBonus: 0.22
							to: weaponDamage
							group: group
							scope: CGStatScope equippedItem.
						CGStatContribution
							flat: -0.25
							to: stability
							scope: CGStatScope equippedItem.
						CGStatContribution
							flat: -0.25
							to: accuracy
							scope: CGStatScope equippedItem} ]
]

{ #category : 'weapons' }
CGTGNamedLightMachineGuns >> quietRoar [
	<itemDefinition>
	^ (self namedWeaponOfType: #lightMachineGun)
		label: 'Quiet Roar';
		comment: 'A Stoner variant that rewards suppressing enemies.';
		addFixed: #weaponDamage magnitude: 62361;
		addFixed: #rateOfFire magnitude: 580;
		addFixed: #magazineCapacity magnitude: 200;
		addFixed: #reloadTime magnitude: 3;
		addFixed: #optimalRange magnitude: 40;
		addFactorySocket: 'Fixed Muzzle'
			interface: #fixedMuzzle
			mod: #stonerLamgFactoryMuzzle;
		addTalent: #perfectOverwhelm;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedLightMachineGuns >> rusty [
	<itemDefinition>
	^ (self namedWeaponOfType: #lightMachineGun)
		label: 'Rusty';
		comment: 'A classic RPK variant tuned for targets affected by status effects.';
		addFixed: #weaponDamage magnitude: 71538;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 40;
		addFixed: #reloadTime magnitude: 4;
		addFixed: #optimalRange magnitude: 30;
		addTalent: #perfectPressurePoint;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedLightMachineGuns >> sleipner [
	<itemDefinition>
	^ (self namedWeaponOfType: #lightMachineGun)
		label: 'Sleipner';
		comment: 'An MG5 variant tuned for increased damage and fire rate after empty reloads.';
		addFixed: #weaponDamage magnitude: 54322;
		addFixed: #rateOfFire magnitude: 800;
		addFixed: #magazineCapacity magnitude: 50;
		addFixed: #reloadTime magnitude: 2.96;
		addFixed: #optimalRange magnitude: 35;
		addTalent: #perfectFrenzy;
		lootFrom: #(lootGunnerFieldResearch);
		yourself
]

{ #category : 'talents' }
CGTGNamedLightMachineGuns >> swift [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Swift';
		comment: 'Completing a cover-to-cover move with this weapon grants 20% Weapon Damage for 20 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #swiftRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedLightMachineGuns >> swiftRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :weaponDamage :group | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 0.20
							to: weaponDamage
							group: group
							scope: CGStatScope equippedItem})
				triggerEvent: #coverToCoverCompleted;
				conditions: #();
				durationSeconds: 20;
				yourself ]
]

{ #category : 'weapons' }
CGTGNamedLightMachineGuns >> tabulaRasa [
	<itemDefinition>
	^ (self namedWeaponOfType: #lightMachineGun)
		label: 'Tabula Rasa';
		comment: 'An L86 variant tuned for sustained, accurate fire.';
		addFixed: #weaponDamage magnitude: 61096.5;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 3.18;
		addFixed: #optimalRange magnitude: 30;
		addTalent: #perfectlySteadyHanded;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedLightMachineGuns >> theHeadlineGrabber [
	<itemDefinition>
	^ (self namedWeaponOfType: #lightMachineGun)
		label: 'The Headline-grabber';
		comment: 'An M60 variant that builds critical hit damage during sustained fire.';
		addFixed: #weaponDamage magnitude: 65233.5;
		addFixed: #rateOfFire magnitude: 600;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 3.85;
		addFixed: #optimalRange magnitude: 40;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectlyStrained;
		lootFrom: #(lootCapitolGlobeClassifiedMission);
		yourself
]

{ #category : 'weapons' }
CGTGNamedLightMachineGuns >> theStinger [
	<itemDefinition>
	^ (self namedWeaponOfType: #lightMachineGun)
		label: 'The Stinger';
		comment: 'An M249 variant that rewards repositioning between cover.';
		addFixed: #weaponDamage magnitude: 48300;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 100;
		addFixed: #reloadTime magnitude: 4.54;
		addFixed: #optimalRange magnitude: 35;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #swift;
		lootFrom: #(lootFriendReferralRewards);
		yourself
]
