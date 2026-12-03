"
Authors reusable sets of eligible talents for the ThatGame base weapons.
"
Class {
	#name : 'CGTGWeaponTalentPools',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> assaultRifleTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Assault Rifle Talents';
		members: #(optimist fastHands preservation inSync futurePerfect perpetuation breadbasket killer strained closeAndPersonal sadist eyeless ignited vindictive steadyHanded spike reformation flatline sledgehammer thunderStrike pressurePoint streamline immobilize softSpot headScratcher nearSighted onEmpty overflowing precisionStrike backAndForth measured stabilize);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> curatedAssaultRifleTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Curated Assault Rifle Talents';
		members: #(optimist fastHands preservation inSync);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> curatedMarksmanRifleTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Curated Marksman Rifle Talents';
		members: #(ranger preservation inSync);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> curatedRifleTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Curated Rifle Talents';
		members: #(optimist ranger preservation inSync);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> lightMachineGunTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Light Machine Gun Talents';
		members: #(optimist fastHands preservation futurePerfect perpetuation breadbasket killer strained closeAndPersonal sadist eyeless ignited vindictive steadyHanded spike reformation flatline sledgehammer thunderStrike pressurePoint streamline immobilize softSpot headScratcher precisionStrike backAndForth measured stabilize unhinged overwhelm frenzy);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> marksmanRifleTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Marksman Rifle Talents';
		members: #(ranger preservation inSync futurePerfect perpetuation breadbasket killer strained closeAndPersonal sadist eyeless ignited vindictive steadyHanded spike reformation flatline sledgehammer thunderStrike pressurePoint streamline immobilize softSpot headScratcher luckyShot determined behindYou precisionStrike backAndForth naked firstBlood);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> optimistAndFastHandsTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Optimist and Fast Hands';
		members: #(optimist fastHands preservation);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> optimistAndInSyncTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Optimist and In Sync';
		members: #(optimist preservation inSync);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> pistolTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Pistol Talents';
		members: #(optimist preservation inSync futurePerfect perpetuation breadbasket killer strained closeAndPersonal sadist eyeless ignited vindictive steadyHanded spike reformation flatline sledgehammer thunderStrike pressurePoint streamline immobilize softSpot headScratcher luckyShot determined salvage finisher);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> rifleTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Rifle Talents';
		members: #(optimist ranger preservation inSync futurePerfect perpetuation breadbasket killer strained closeAndPersonal sadist eyeless ignited vindictive steadyHanded spike reformation flatline sledgehammer thunderStrike pressurePoint streamline immobilize softSpot headScratcher rifleman boomerang luckyShot determined behindYou precisionStrike backAndForth);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> shotgunTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Shotgun Talents';
		members: #(optimist preservation inSync futurePerfect perpetuation breadbasket killer strained closeAndPersonal sadist eyeless ignited vindictive steadyHanded spike reformation flatline sledgehammer thunderStrike pressurePoint streamline immobilize softSpot headScratcher backAndForth pummel pumpedUp brazen);
		yourself
]

{ #category : 'talent pools' }
CGTGWeaponTalentPools >> submachineGunTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Submachine Gun Talents';
		members: #(optimist fastHands preservation futurePerfect perpetuation breadbasket killer strained closeAndPersonal sadist eyeless ignited vindictive steadyHanded spike reformation flatline sledgehammer thunderStrike pressurePoint streamline immobilize softSpot headScratcher backAndForth measured stabilize outsider);
		yourself
]
