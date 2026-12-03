"
Authors the named ThatGame Marksman Rifles.
"
Class {
	#name : 'CGTGNamedMarksmanRifles',
	#superclass : 'CGTGNamedWeapons',
	#category : 'BVC-Gear-ThatGame-MarksmanRifles',
	#package : 'BVC-Gear-ThatGame-MarksmanRifles'
}

{ #category : 'weapons' }
CGTGNamedMarksmanRifles >> adrestia [
	<itemDefinition>
	^ (self namedWeaponOfType: #marksmanRifle)
		label: 'Adrestia';
		comment: 'A marksman rifle with a five-round magazine.';
		addFixed: #weaponDamage magnitude: 409357;
		addFixed: #rateOfFire magnitude: 60;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 3.15;
		addFixed: #optimalRange magnitude: 50;
		withoutTalents;
		yourself
]

{ #category : 'weapons' }
CGTGNamedMarksmanRifles >> brutus [
	<itemDefinition>
	^ (self namedWeaponOfType: #marksmanRifle)
		label: 'Brutus';
		comment: 'An M700 variant tuned for targets focused elsewhere.';
		addFixed: #weaponDamage magnitude: 412516;
		addFixed: #rateOfFire magnitude: 55;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 3.98;
		addFixed: #optimalRange magnitude: 50;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectlyBehindYou;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedMarksmanRifles >> commando [
	<itemDefinition>
	^ (self namedWeaponOfType: #marksmanRifle)
		label: 'Commando';
		comment: 'An SVD variant that rewards hits against unarmoured targets.';
		addFixed: #weaponDamage magnitude: 156662.5;
		addFixed: #rateOfFire magnitude: 260;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 2.85;
		addFixed: #optimalRange magnitude: 50;
		addTalent: #perfectlyNaked;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedMarksmanRifles >> designatedHitter [
	<itemDefinition>
	^ (self namedWeaponOfType: #marksmanRifle)
		label: 'Designated Hitter';
		comment: 'An SR-1 variant that improves gadget repair after a headshot.';
		addFixed: #weaponDamage magnitude: 409357;
		addFixed: #rateOfFire magnitude: 60;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 3.15;
		addFixed: #optimalRange magnitude: 50;
		addTalent: #perfectReformation;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedMarksmanRifles >> ekimsLongStick [
	<itemDefinition>
	^ (self namedWeaponOfType: #marksmanRifle)
		label: 'Ekim''s Long Stick';
		comment: 'A Model 700 variant tuned for distant targets.';
		addFixed: #weaponDamage magnitude: 441569.5;
		addFixed: #rateOfFire magnitude: 55;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 7.05;
		addFixed: #optimalRange magnitude: 50;
		addTalent: #perfectRanger;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedMarksmanRifles >> handbasket [
	<itemDefinition>
	^ (self namedWeaponOfType: #marksmanRifle)
		label: 'Handbasket';
		comment: 'An SVD variant that trades rate of fire for higher base damage.';
		addFixed: #weaponDamage magnitude: 386988.5;
		addFixed: #rateOfFire magnitude: 60;
		addFixed: #magazineCapacity magnitude: 10;
		addFixed: #reloadTime magnitude: 3.15;
		addFixed: #optimalRange magnitude: 50;
		withoutTalents;
		lootFrom: #(lootSpecialEventRewards);
		yourself
]

{ #category : 'weapons' }
CGTGNamedMarksmanRifles >> instigator [
	<itemDefinition>
	^ (self namedWeaponOfType: #marksmanRifle)
		label: 'Instigator';
		comment: 'An M44 variant that rewards destroying weakpoints.';
		addFixed: #weaponDamage magnitude: 417692;
		addFixed: #rateOfFire magnitude: 55;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 4.29;
		addFixed: #optimalRange magnitude: 50;
		addTalent: #perfectSoftSpot;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedMarksmanRifles >> ohCarol [
	<itemDefinition>
	^ (self namedWeaponOfType: #marksmanRifle)
		label: 'Oh Carol';
		comment: 'An M44 variant with a fixed headshot damage bonus and a festive effect at night.';
		addFixed: #weaponDamage magnitude: 433563.5;
		addFixed: #rateOfFire magnitude: 55;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 4.77;
		addFixed: #optimalRange magnitude: 50;
		replaceMajorSlotFor: #headshotDamage withPreset: 1.37;
		withoutTalents;
		addGameplayRule: #ohCarolTwinklingLights;
		lootFrom: #(lootSpecialEventRewards);
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedMarksmanRifles >> ohCarolTwinklingLights [
	<gameplayRuleDefinition>
	^ CGTGOhCarolRule new
]

{ #category : 'talents' }
CGTGNamedMarksmanRifles >> perfectEyeless [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Eyeless';
		comment: 'Amplifies Weapon Damage by 35% against blinded enemies. After defeating 3 enemies with this weapon, the next hit applies Blind.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectEyelessRule;
		relatedTo: #eyeless;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedMarksmanRifles >> perfectEyelessRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGStatusWeaponTalentRule new
				attribute: damage;
				magnitude: 0.35;
				status: #blind afterKills: 3;
				yourself ]
]

{ #category : 'talents' }
CGTGNamedMarksmanRifles >> perfectFirstBlood [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect First Blood';
		comment: 'The first 2 shots from out of combat or after fully reloading from empty deal headshot damage on an enemy hit while scoped at 8x or higher.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectFirstBloodRule;
		relatedTo: #firstBlood;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedMarksmanRifles >> perfectFirstBloodRule [
	<gameplayRuleDefinition>
	^ CGTGFirstBloodRule new
		preparedShots: 2 minimumMagnification: 8;
		yourself
]

{ #category : 'talents' }
CGTGNamedMarksmanRifles >> perfectReformation [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Reformation';
		comment: 'Headshots grant 80% Gadget Repair to equipped gadgets for 15 seconds. The first headshot sets the expiry for that window.';
		scope: 'Equipped gadgets';
		addGameplayRule: #perfectReformationRule;
		relatedTo: #reformation;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedMarksmanRifles >> perfectReformationRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(gadgetRepair gadgetBonusGroup)
		build: [ :attribute :group | 
			(CGTGTimedGadgetBonusRule
				contributions: {CGStatContribution
							groupBonus: 0.80
							to: attribute
							group: group
							scope: CGStatScope unrestricted})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #headshot equals: true};
				durationSeconds: 15;
				refreshesOnTrigger: false;
				yourself ]
]

{ #category : 'talents' }
CGTGNamedMarksmanRifles >> perfectlyBehindYou [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Behind You';
		comment: 'Amplifies Weapon Damage by 25% against enemies that are not targeting you.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyBehindYouRule;
		relatedTo: #behindYou;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedMarksmanRifles >> perfectlyBehindYouRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGBehindYouRule new
				attribute: damage;
				magnitude: 0.25;
				yourself ]
]

{ #category : 'talents' }
CGTGNamedMarksmanRifles >> perfectlyNaked [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Naked';
		comment: 'Hitting an unarmored enemy grants 50% Headshot Damage for 8 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyNakedRule;
		relatedTo: #naked;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedMarksmanRifles >> perfectlyNakedRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(headshotDamage)
		build: [ :headshotDamage | 
			(CGTGTimedWeaponTalentRule
				contributions: {CGStatContribution
							flat: 0.50
							to: headshotDamage
							scope: CGStatScope equippedItem})
				triggerEvent: #weaponHit;
				conditions: {CGEventCondition fact: #targetArmored equals: false};
				durationSeconds: 8;
				yourself ]
]

{ #category : 'weapons' }
CGTGNamedMarksmanRifles >> pinprick [
	<itemDefinition>
	^ (self namedWeaponOfType: #marksmanRifle)
		label: 'Pinprick';
		comment: 'An SRS variant that rewards opening shots fired through a high-magnification scope.';
		addFixed: #weaponDamage magnitude: 409357;
		addFixed: #rateOfFire magnitude: 60;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 4.29;
		addFixed: #optimalRange magnitude: 60;
		addSocket: 'Optic' interface: #highMagnificationOpticMount;
		addTalent: #perfectFirstBlood;
		lootFrom: #(lootDarkZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedMarksmanRifles >> relic [
	<itemDefinition>
	^ (self namedWeaponOfType: #marksmanRifle)
		label: 'Relic';
		comment: 'A G28 variant that rewards headshot defeats.';
		addFixed: #weaponDamage magnitude: 206425;
		addFixed: #rateOfFire magnitude: 180;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 3.6;
		addFixed: #optimalRange magnitude: 50;
		addTalent: #perfectlyDetermined;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'weapons' }
CGTGNamedMarksmanRifles >> scalpel [
	<itemDefinition>
	^ (self namedWeaponOfType: #marksmanRifle)
		label: 'Scalpel';
		comment: 'A .308 rifle that builds Gadget Tier with weapon defeats.';
		addFixed: #weaponDamage magnitude: 403809.5;
		addFixed: #rateOfFire magnitude: 90;
		addFixed: #magazineCapacity magnitude: 7;
		addFixed: #reloadTime magnitude: 3.04;
		addFixed: #optimalRange magnitude: 50;
		addTalent: #scalpelFuturePerfection;
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'talents' }
CGTGNamedMarksmanRifles >> scalpelFuturePerfection [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Future Perfection (Scalpel)';
		comment: 'Weapon defeats grant +1 Gadget Tier for 19 seconds, up to 3 stacks. Defeating an enemy at Gadget Tier 6 grants Overcharge for 15 seconds with a 90-second cooldown.';
		scope: 'Equipped weapon and wearer gadgets';
		addGameplayRule: #scalpelFuturePerfectionRule;
		relatedTo: #futurePerfect;
		yourself
]

{ #category : 'gameplay rules' }
CGTGNamedMarksmanRifles >> scalpelFuturePerfectionRule [
	<gameplayRuleSpec>
	^ CGTGSupportWeaponTalents new tierRuleWithDuration: 19 maximumStacks: 3
]

{ #category : 'weapons' }
CGTGNamedMarksmanRifles >> theDarkness [
	<itemDefinition>
	^ (self namedWeaponOfType: #marksmanRifle)
		label: 'The Darkness';
		comment: 'A Mk20 variant tuned for engagements with blinded targets.';
		addFixed: #weaponDamage magnitude: 145850;
		addFixed: #rateOfFire magnitude: 275;
		addFixed: #magazineCapacity magnitude: 20;
		addFixed: #reloadTime magnitude: 4.99;
		addFixed: #optimalRange magnitude: 55;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		addTalent: #perfectEyeless;
		lootFrom: #(lootLightZone lootTheoParnellStoryBoss);
		yourself
]

{ #category : 'weapons' }
CGTGNamedMarksmanRifles >> theWhiteDeath [
	<itemDefinition>
	^ (self namedWeaponOfType: #marksmanRifle)
		label: 'The White Death';
		comment: 'An M44 variant with a fixed headshot damage bonus.';
		addFixed: #weaponDamage magnitude: 433563.5;
		addFixed: #rateOfFire magnitude: 55;
		addFixed: #magazineCapacity magnitude: 5;
		addFixed: #reloadTime magnitude: 4.29;
		addFixed: #optimalRange magnitude: 50;
		replaceMajorSlotFor: #headshotDamage withPreset: 1.37;
		addTalentPool: #curatedMarksmanRifleTalents;
		lootFrom: #(lootLightZone);
		yourself
]
