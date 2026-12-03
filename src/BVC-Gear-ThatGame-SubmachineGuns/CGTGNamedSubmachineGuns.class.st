"
Authors the named ThatGame Submachine Guns.
"
Class {
	#name : 'CGTGNamedSubmachineGuns',
	#superclass : 'CGTGNamedWeapons',
	#category : 'BVC-Gear-ThatGame-SubmachineGuns',
	#package : 'BVC-Gear-ThatGame-SubmachineGuns'
}

{ #category : 'weapons' }
CGTGNamedSubmachineGuns >> cabaret [
	<itemDefinition>
	^ (self namedWeaponOfType: #submachineGun)
		label: 'Cabaret';
		comment: 'An MP5 variant tuned for engagements with shocked targets.';
		addFixed: #weaponDamage magnitude: 53903.5;
		addFixed: #rateOfFire magnitude: 800;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 1.79;
		addFixed: #optimalRange magnitude: 21;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectThunderStrike;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedSubmachineGuns >> coldRelations [
	<itemDefinition>
	^ (self namedWeaponOfType: #submachineGun)
		label: 'Cold Relations';
		comment: 'A PP-19 variant that builds critical hit damage during sustained fire.';
		addFixed: #weaponDamage magnitude: 63593;
		addFixed: #rateOfFire magnitude: 700;
		addFixed: #magazineCapacity magnitude: 53;
		addFixed: #reloadTime magnitude: 1.46;
		addFixed: #optimalRange magnitude: 21;
		addTalent: #perfectlyStrained;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedSubmachineGuns >> darkWinter [
	<itemDefinition>
	^ (self namedWeaponOfType: #submachineGun)
		label: 'Dark Winter';
		comment: 'A .45 ACP Vector variant tuned for critical-hit builds.';
		addFixed: #weaponDamage magnitude: 38300.5;
		addFixed: #rateOfFire magnitude: 1200;
		addFixed: #magazineCapacity magnitude: 25;
		addFixed: #reloadTime magnitude: 2.06;
		addFixed: #optimalRange magnitude: 15;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectKiller;
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedSubmachineGuns >> emelinesGuard [
	<itemDefinition>
	^ (self namedWeaponOfType: #submachineGun)
		label: 'Emeline''s Guard';
		comment: 'A P90 variant that repairs the wearer''s armour after defeats.';
		addFixed: #weaponDamage magnitude: 39457;
		addFixed: #rateOfFire magnitude: 1100;
		addFixed: #magazineCapacity magnitude: 50;
		addFixed: #reloadTime magnitude: 1.57;
		addFixed: #optimalRange magnitude: 21;
		addTalent: #perfectPreservation;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedSubmachineGuns >> froth [
	<itemDefinition>
	^ (self namedWeaponOfType: #submachineGun)
		label: 'Froth';
		comment: 'A Vector variant tuned for engagements with ensnared targets.';
		addFixed: #weaponDamage magnitude: 40505.5;
		addFixed: #rateOfFire magnitude: 1200;
		addFixed: #magazineCapacity magnitude: 19;
		addFixed: #reloadTime magnitude: 1.69;
		addFixed: #optimalRange magnitude: 15;
		addTalent: #perfectImmobilize;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedSubmachineGuns >> grownGreat [
	<itemDefinition>
	^ (self namedWeaponOfType: #submachineGun)
		label: 'Grown Great';
		comment: 'A Tommy Gun variant that builds accuracy and stability as it fires.';
		addFixed: #weaponDamage magnitude: 50627;
		addFixed: #rateOfFire magnitude: 900;
		addFixed: #magazineCapacity magnitude: 50;
		addFixed: #reloadTime magnitude: 1.54;
		addFixed: #optimalRange magnitude: 19;
		addTalent: #perfectStabilize;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGNamedSubmachineGuns >> hiddenRock [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Hidden Rock';
		comment: 'A headshot inflicts Confuse on the target. Cooldown is 20 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #hiddenRockRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedSubmachineGuns >> hiddenRockRule [
	<gameplayRuleDefinition>
	^ CGTGHiddenRockRule new
]

{ #category : 'weapons' }
CGTGNamedSubmachineGuns >> interchange [
	<itemDefinition>
	^ (self namedWeaponOfType: #submachineGun)
		label: 'Interchange';
		comment: 'An AUG variant tuned for weapon swaps.';
		addFixed: #weaponDamage magnitude: 58661.5;
		addFixed: #rateOfFire magnitude: 725;
		addFixed: #magazineCapacity magnitude: 25;
		addFixed: #reloadTime magnitude: 2.31;
		addFixed: #optimalRange magnitude: 22;
		addTalent: #perfectBackAndForth;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGNamedSubmachineGuns >> perfectOutsider [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Outsider';
		comment: 'Defeating an enemy grants 150% Optimal Range and 125% Accuracy for 10 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectOutsiderRule;
		relatedTo: #outsider;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedSubmachineGuns >> perfectOutsiderRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(optimalRange accuracy weaponTalentGroup)
		build: [ :optimalRange :accuracy :group | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 1.5
							to: optimalRange
							group: group
							scope: CGStatScope equippedItem.
						CGStatContribution
							flat: 1.25
							to: accuracy
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #defeatedTarget equals: true};
				durationSeconds: 10;
				yourself ]
]

{ #category : 'talents' }
CGTGNamedSubmachineGuns >> perfectPreservation [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Preservation';
		comment: 'Defeating an enemy repairs 15% of your maximum Armor over 5 seconds. A headshot defeat adds another 15% Armor repair.';
		scope: 'Equipped weapon and wearer';
		addGameplayRule: #perfectPreservationRule;
		relatedTo: #preservation;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedSubmachineGuns >> perfectPreservationRule [
	<gameplayRuleDefinition>
	^ CGTGWeaponDefeatTalents new preservationRuleWithRepair: 0.15
]

{ #category : 'talents' }
CGTGNamedSubmachineGuns >> perfectlyVindictive [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Vindictive';
		comment: 'Defeating an enemy affected by a status grants you and allies within 20 metres 21% Critical Hit Chance and 21% Critical Hit Damage for 20 seconds.';
		scope: 'Equipped weapon and nearby allies';
		addGameplayRule: #perfectlyVindictiveRule;
		relatedTo: #vindictive;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedSubmachineGuns >> perfectlyVindictiveRule [
	<gameplayRuleSpec>
	^ CGTGSupportWeaponTalents new vindictiveRuleWithRange: 20 bonus: 0.21
]

{ #category : 'weapons' }
CGTGNamedSubmachineGuns >> purist [
	<itemDefinition>
	^ (self namedWeaponOfType: #submachineGun)
		label: 'Purist';
		comment: 'A converted SMG-9 variant tuned for builds with gadgets ready to use.';
		addFixed: #weaponDamage magnitude: 46734.5;
		addFixed: #rateOfFire magnitude: 1000;
		addFixed: #magazineCapacity magnitude: 32;
		addFixed: #reloadTime magnitude: 2.3;
		addFixed: #optimalRange magnitude: 15;
		addTalent: #perfectStreamline;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedSubmachineGuns >> safetyDistance [
	<itemDefinition>
	^ (self namedWeaponOfType: #submachineGun)
		label: 'Safety Distance';
		comment: 'An MPX variant with improved range and accuracy after a defeat.';
		addFixed: #weaponDamage magnitude: 50998.5;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.09;
		addFixed: #optimalRange magnitude: 22;
		addTalent: #perfectOutsider;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedSubmachineGuns >> slingshot [
	<itemDefinition>
	^ (self namedWeaponOfType: #submachineGun)
		label: 'Slingshot';
		comment: 'A tactical UMP variant configured for extended optimal range.';
		addFixed: #weaponDamage magnitude: 63691.5;
		addFixed: #rateOfFire magnitude: 650;
		addFixed: #magazineCapacity magnitude: 25;
		addFixed: #reloadTime magnitude: 1.67;
		addFixed: #optimalRange magnitude: 60;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		withoutTalents;
		lootFrom: #(lootSpecialEventRewards);
		yourself
]

{ #category : 'weapons' }
CGTGNamedSubmachineGuns >> swapChain [
	<itemDefinition>
	^ (self namedWeaponOfType: #submachineGun)
		label: 'Swap Chain';
		comment: 'An MP7 variant that grants faster handling when brought into use.';
		addFixed: #weaponDamage magnitude: 46405.5;
		addFixed: #rateOfFire magnitude: 950;
		addFixed: #magazineCapacity magnitude: 40;
		addFixed: #reloadTime magnitude: 1.6;
		addFixed: #optimalRange magnitude: 21;
		addTalent: #perfectUnwavering;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedSubmachineGuns >> theApartment [
	<itemDefinition>
	^ (self namedWeaponOfType: #submachineGun)
		label: 'The Apartment';
		comment: 'A submachine gun that changes damage and fire rate through the magazine.';
		addFixed: #weaponDamage magnitude: 50998.5;
		addFixed: #rateOfFire magnitude: 850;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 2.09;
		addFixed: #optimalRange magnitude: 22;
		addTalent: #perfectlyMeasured;
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedSubmachineGuns >> theGrudge [
	<itemDefinition>
	^ (self namedWeaponOfType: #submachineGun)
		label: 'The Grudge';
		comment: 'A Banshee variant that shares critical-hit bonuses after defeating a status-affected target.';
		addFixed: #weaponDamage magnitude: 47848.5;
		addFixed: #rateOfFire magnitude: 900;
		addFixed: #magazineCapacity magnitude: 32;
		addFixed: #reloadTime magnitude: 1.92;
		addFixed: #optimalRange magnitude: 21;
		addTalent: #perfectlyVindictive;
		lootFrom: #(lootLightZone lootAaronKeenerStoryBoss);
		yourself
]

{ #category : 'weapons' }
CGTGNamedSubmachineGuns >> theSleigher [
	<itemDefinition>
	^ (self namedWeaponOfType: #submachineGun)
		label: 'The Sleigher';
		comment: 'A slow-firing Tommy Gun variant that can inflict Confuse on a headshot.';
		addFixed: #weaponDamage magnitude: 92989.5;
		addFixed: #rateOfFire magnitude: 250;
		addFixed: #magazineCapacity magnitude: 50;
		addFixed: #reloadTime magnitude: 2.3;
		addFixed: #optimalRange magnitude: 16;
		addTalent: #hiddenRock;
		lootFrom: #(lootSpecialEventRewards);
		yourself
]
