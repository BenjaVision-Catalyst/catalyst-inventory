"
Authors reusable sets of eligible talents for the ThatGame base weapons.
"
Class {
	#name : 'CGThatGameWeaponTalentPools',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talent pools' }
CGThatGameWeaponTalentPools >> assaultRifleTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Assault Rifle Talents';
		members: #(optimist pressurePoint nearSighted);
		yourself
]

{ #category : 'talent pools' }
CGThatGameWeaponTalentPools >> lightMachineGunTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Light Machine Gun Talents';
		members: #(optimist pressurePoint unhinged);
		yourself
]

{ #category : 'talent pools' }
CGThatGameWeaponTalentPools >> marksmanRifleTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Marksman Rifle Talents';
		members: #(ranger pressurePoint luckyShot behindYou);
		yourself
]

{ #category : 'talent pools' }
CGThatGameWeaponTalentPools >> optimistAndRangerTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Optimist and Ranger';
		members: #(optimist ranger);
		yourself
]

{ #category : 'talent pools' }
CGThatGameWeaponTalentPools >> optimistOnlyTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Optimist Only';
		members: #(optimist);
		yourself
]

{ #category : 'talent pools' }
CGThatGameWeaponTalentPools >> pistolTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Pistol Talents';
		members: #(optimist pressurePoint luckyShot);
		yourself
]

{ #category : 'talent pools' }
CGThatGameWeaponTalentPools >> rangerOnlyTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Ranger Only';
		members: #(ranger);
		yourself
]

{ #category : 'talent pools' }
CGThatGameWeaponTalentPools >> rifleTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Rifle Talents';
		members: #(optimist ranger pressurePoint luckyShot behindYou);
		yourself
]

{ #category : 'talent pools' }
CGThatGameWeaponTalentPools >> smgAndShotgunTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'SMG and Shotgun Talents';
		members: #(optimist pressurePoint);
		yourself
]
