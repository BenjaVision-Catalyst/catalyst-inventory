"
Authors the named ThatGame Shotguns.
"
Class {
	#name : 'CGTGNamedShotguns',
	#superclass : 'CGTGNamedWeapons',
	#category : 'BVC-Gear-ThatGame-Shotguns',
	#package : 'BVC-Gear-ThatGame-Shotguns'
}

{ #category : 'gameplay rules' }
CGTGNamedShotguns >> armourOnKillRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(armourOnKill)
		build: [ :attribute | 
			CGTGArmourOnKillRule new
				armourOnKill: attribute;
				yourself ]
]

{ #category : 'weapons' }
CGTGNamedShotguns >> backupBoomstick [
	<itemDefinition>
	^ (self namedWeaponOfType: #auxiliaryShotgun)
		label: 'Backup Boomstick';
		comment: 'An Auxiliary sawed-off shotgun with an increased weapon damage core.';
		addFixed: #weaponDamage magnitude: 635712;
		addFixed: #rateOfFire magnitude: 200;
		addFixed: #magazineCapacity magnitude: 2;
		addFixed: #reloadTime magnitude: 2.51;
		addFixed: #optimalRange magnitude: 7;
		replaceMajorSlotFor: #weaponDamageBonus withPreset: 0.17;
		withoutTalents;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedShotguns >> boomstick [
	<itemDefinition>
	^ (self namedWeaponOfType: #shotgun)
		label: 'Boomstick';
		comment: 'A double-barrel shotgun that builds Weapon Damage through reloads.';
		addFixed: #weaponDamage magnitude: 678136;
		addFixed: #rateOfFire magnitude: 200;
		addFixed: #magazineCapacity magnitude: 2;
		addFixed: #reloadTime magnitude: 3.89;
		addFixed: #optimalRange magnitude: 11;
		addTalent: #perfectPumpedUp;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedShotguns >> cuelebre [
	<itemDefinition>
	^ (self namedWeaponOfType: #shotgun)
		label: 'Cuélebre';
		comment: 'An M870 variant configured for faster reloads.';
		addFixed: #weaponDamage magnitude: 703672;
		addFixed: #rateOfFire magnitude: 75;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 3.35;
		addFixed: #optimalRange magnitude: 11;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectJazzHands;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedShotguns >> enforcer [
	<itemDefinition>
	^ (self namedWeaponOfType: #shotgun)
		label: 'Enforcer';
		comment: 'A Super 90 variant that rewards consecutive defeats.';
		addFixed: #weaponDamage magnitude: 389936;
		addFixed: #rateOfFire magnitude: 160;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 4.65;
		addFixed: #optimalRange magnitude: 11;
		addTalent: #perfectPummel;
		lootFrom: #(lootPreOrderRewards);
		yourself
]

{ #category : 'weapons' }
CGTGNamedShotguns >> lefty [
	<itemDefinition>
	^ (self namedWeaponOfType: #shotgun)
		label: 'Lefty';
		comment: 'An automatic shotgun that marks targets struck by grenade damage.';
		addFixed: #weaponDamage magnitude: 180748;
		addFixed: #rateOfFire magnitude: 300;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 3.35;
		addFixed: #optimalRange magnitude: 16;
		addTalent: #perfectSledgehammer;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedShotguns >> likeGlue [
	<itemDefinition>
	^ (self namedWeaponOfType: #shotgun)
		label: 'Like Glue';
		comment: 'A Super 90 variant that rewards landing multiple pellets on one target.';
		addFixed: #weaponDamage magnitude: 389936;
		addFixed: #rateOfFire magnitude: 160;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 4.65;
		addFixed: #optimalRange magnitude: 11;
		addTalent: #perfectBrazen;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedShotguns >> lockdown [
	<itemDefinition>
	^ (self namedWeaponOfType: #shotgun)
		label: 'Lockdown';
		comment: 'An M870 variant that exploits ensnared targets.';
		addFixed: #weaponDamage magnitude: 703672;
		addFixed: #rateOfFire magnitude: 75;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 3.35;
		addFixed: #optimalRange magnitude: 11;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectImmobilize;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGNamedShotguns >> perfectBrazen [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Brazen';
		comment: 'Hit one enemy with at least 4 pellets to amplify the next shot by 1% per pellet in PvE or 3% per pellet in PvP, counting up to 8 pellets.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectBrazenRule;
		relatedTo: #brazen;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedShotguns >> perfectBrazenRule [
	<gameplayRuleSpec>
	^ CGTGShotDamageTalents new
		brazenRuleWithMinimumPellets: 4
		pveRate: 0.01
		pvpRate: 0.03
]

{ #category : 'talents' }
CGTGNamedShotguns >> perfectDistance [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Distance';
		comment: 'Increases Optimal Range by 100%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectDistanceRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedShotguns >> perfectDistanceRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(optimalRange weaponTalentGroup)
		build: [ :optimalRange :group | 
			CGStatModifierRule
				contributions: {CGStatContribution
							groupBonus: 1.0
							to: optimalRange
							group: group
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGTGNamedShotguns >> perfectJazzHands [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Jazz Hands';
		comment: 'Increases Reload Speed by 50%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectJazzHandsRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedShotguns >> perfectJazzHandsRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(reloadSpeed)
		build: [ :reloadSpeed | 
			CGStatModifierRule
				contributions: {CGStatContribution
							flat: 0.50
							to: reloadSpeed
							scope: CGStatScope equippedItem} ]
]

{ #category : 'talents' }
CGTGNamedShotguns >> perfectPummel [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Pummel';
		comment: 'Defeat 2 enemies in a row with this weapon to refill its magazine and gain 40% Weapon Damage for 10 seconds. While the bonus is active, further streaks refill the magazine and keep the original expiry.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectPummelRule;
		relatedTo: #pummel;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedShotguns >> perfectPummelRule [
	<gameplayRuleSpec>
	^ CGTGPummelTalents new pummelRuleWithDefeatThreshold: 2
]

{ #category : 'talents' }
CGTGNamedShotguns >> perfectPumpedUp [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Pumped Up';
		comment: 'Reloading grants a stack of 6% Weapon Damage for 10 seconds. Up to 5 stacks can be active, each with its own timer.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectPumpedUpRule;
		relatedTo: #pumpedUp;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedShotguns >> perfectPumpedUpRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			(CGTGStackingWeaponTalentRule
				contributions: {CGStatContribution
							groupBonus: 0.06
							to: damage
							group: group
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponReloaded;
				conditions: #();
				durationSeconds: 10;
				maximumStacks: 5;
				refreshesStackExpiry: false;
				yourself ]
]

{ #category : 'talents' }
CGTGNamedShotguns >> perfectlyExtra [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Extra';
		comment: 'Increases Magazine Capacity by 50%.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyExtraRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedShotguns >> perfectlyExtraRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(magazineCapacity weaponTalentGroup)
		build: [ :capacity :group | 
			CGStatModifierRule
				contributions: {CGStatContribution
							groupBonus: 0.50
							to: capacity
							group: group
							scope: CGStatScope equippedItem} ]
]

{ #category : 'weapons' }
CGTGNamedShotguns >> rockNRoll [
	<itemDefinition>
	^ (self namedWeaponOfType: #shotgun)
		label: 'Rock n'' Roll';
		comment: 'An ACS-12 variant with increased magazine capacity.';
		addFixed: #weaponDamage magnitude: 180748;
		addFixed: #rateOfFire magnitude: 300;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 3.35;
		addFixed: #optimalRange magnitude: 16;
		addTalent: #perfectlyExtra;
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedShotguns >> stackBroker [
	<itemDefinition>
	^ (self namedWeaponOfType: #shotgun)
		label: 'Stack Broker';
		comment: 'An automatic shotgun with a 20-round magazine.';
		addFixed: #weaponDamage magnitude: 150624;
		addFixed: #rateOfFire magnitude: 360;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 3.35;
		addFixed: #optimalRange magnitude: 16;
		withoutTalents;
		yourself
]

{ #category : 'weapons' }
CGTGNamedShotguns >> theMop [
	<itemDefinition>
	^ (self namedWeaponOfType: #shotgun)
		label: 'The Mop';
		comment: 'A Six12 variant that restores armour after a defeat.';
		addFixed: #weaponDamage magnitude: 409568;
		addFixed: #rateOfFire magnitude: 130;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 3;
		addFixed: #optimalRange magnitude: 14;
		replaceMinorSlotWith: #armourOnKill magnitude: 0.1;
		addGameplayRule: #armourOnKillRule;
		withoutTalents;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedShotguns >> theSendOff [
	<itemDefinition>
	^ (self namedWeaponOfType: #shotgun)
		label: 'The Send-Off';
		comment: 'A KSG variant configured for extended optimal range.';
		addFixed: #weaponDamage magnitude: 678928;
		addFixed: #rateOfFire magnitude: 70;
		addFixed: #magazineCapacity magnitude: 12;
		addFixed: #reloadTime magnitude: 7.99;
		addFixed: #optimalRange magnitude: 16;
		addTalent: #perfectDistance;
		lootFrom: #(lootTechnicianFieldResearch);
		yourself
]

{ #category : 'weapons' }
CGTGNamedShotguns >> thorn [
	<itemDefinition>
	^ (self namedWeaponOfType: #shotgun)
		label: 'Thorn';
		comment: 'A SPAS-12 variant that rewards landing multiple pellets on one target.';
		addFixed: #weaponDamage magnitude: 716008;
		addFixed: #rateOfFire magnitude: 70;
		addFixed: #magazineCapacity magnitude: 8;
		addFixed: #reloadTime magnitude: 5.5;
		addFixed: #optimalRange magnitude: 16;
		addTalent: #perfectBrazen;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedShotguns >> tsunami [
	<itemDefinition>
	^ (self namedWeaponOfType: #shotgun)
		label: 'Tsunami';
		comment: 'An SASG-12 variant that rewards consecutive defeats.';
		addFixed: #weaponDamage magnitude: 349804;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 3.05;
		addFixed: #optimalRange magnitude: 14;
		addTalent: #perfectPummel;
		lootFrom: #(lootLightZone);
		yourself
]
