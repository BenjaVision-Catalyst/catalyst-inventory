"
Authors reusable sets of eligible talents for the ThatGame base weapons.
"
Class {
	#name : 'CGTGWeaponTalentPools',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> assaultRifleTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Assault Rifle Talents';
		members: #(optimist killer closeAndPersonal pressurePoint nearSighted onEmpty);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> lightMachineGunTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Light Machine Gun Talents';
		members: #(optimist killer closeAndPersonal pressurePoint unhinged overwhelm);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> marksmanRifleTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Marksman Rifle Talents';
		members: #(ranger killer closeAndPersonal pressurePoint luckyShot behindYou naked);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> optimistAndRangerTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Optimist and Ranger';
		members: #(optimist ranger);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> optimistOnlyTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Optimist Only';
		members: #(optimist);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> pistolTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Pistol Talents';
		members: #(optimist killer closeAndPersonal pressurePoint luckyShot);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> rangerOnlyTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Ranger Only';
		members: #(ranger);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> rifleTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Rifle Talents';
		members: #(optimist ranger killer closeAndPersonal pressurePoint rifleman luckyShot behindYou);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> shotgunTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Shotgun Talents';
		members: #(optimist killer closeAndPersonal pressurePoint pumpedUp);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> submachineGunTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Submachine Gun Talents';
		members: #(optimist killer closeAndPersonal pressurePoint outsider);
		yourself
]
