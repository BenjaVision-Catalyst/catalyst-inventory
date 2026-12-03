Class {
	#name : 'CGTGGunnerPerks',
	#superclass : 'CGTGSpecializationPerks',
	#category : 'BVC-Gear-ThatGame-Specialization-Gunner',
	#package : 'BVC-Gear-ThatGame-Specialization-Gunner'
}

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerBansheePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Banshee'
		category: #gadget
		comment: 'The Banshee launches a forward arc of pulse energy that disorients enemies caught in the wave. Penetrate cover.')
		reward: #pulseBanshee;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerBarragePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Barrage'
		category: #talent
		comment: 'Rate of fire increases by 5% on kill for 5s.')
		addGameplayRule: #gunnerBarragePerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerBarragePerkRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(rateOfFire weaponTalentGroup)
		build: [ :attribute :group | 
			CGTGBarrageRule new
				rateOfFire: attribute group: group;
				yourself ]
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerCouplerPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Coupler'
		category: #passive
		comment: 'Every 3rd reload is 50% faster')
		addGameplayRule: #gunnerCouplerPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerCouplerPerkRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(reloadSpeed)
		build: [ :attribute | 
			CGTGCouplerRule new
				reloadSpeed: attribute;
				yourself ]
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerDirectionalTransmitterPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Directional Transmitter'
		category: #gadgetMod
		comment: 'Unlocks Directional Transmitter. Its effect is +15.0% Radius.')
		requires: #gunnerMicrowaveAmplifierPerk;
		reward: #directionalTransmitter;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerEmplacementPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Emplacement'
		category: #talent
		comment: '10% weapon handling while not moving, need to be motionless for 1 second(s).')
		addGameplayRule: #gunnerEmplacementPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerEmplacementPerkRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponHandling)
		build: [ :attribute | 
			CGTGEmplacementRule new
				weaponHandling: attribute;
				yourself ]
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerGroupSignatureAmmoAcquisitionPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Group Signature Ammo Acquisition'
		category: #passive
		comment: 'Killing Multiple enemies without releasing the trigger adds 1 to group members'' ammo bar, excluding the specialization weapon.')
		addGameplayRule: #gunnerGroupSignatureAmmoAcquisitionPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerGroupSignatureAmmoAcquisitionPerkRule [
	<gameplayRuleDefinition>
	^ CGTGSignatureAmmoRule new
		condition: #heldTrigger
			points: 1
			for: #party
			excludesSignatureWeapon: true
			minimumDefeats: 2;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerHardenedArmorKitsPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Hardened Armor Kits'
		category: #armorKit
		comment: 'Armor kits repair 100% armor and grant 30% bonus armor for 10s.')
		addGameplayRule: #gunnerHardenedArmorKitsPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerHardenedArmorKitsPerkRule [
	<gameplayRuleDefinition>
	^ CGTGHardenedArmorKitsRule new
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerIncessantPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Incessant'
		category: #passive
		comment: 'Killing enemies grants 10% armor')
		addGameplayRule: #gunnerIncessantPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerIncessantPerkRule [
	<gameplayRuleSpec>
	^ self
		flatBonus: 0.10
		to: #armourOnKill
		scope: CGStatScope unrestricted
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerLargePouchPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Large Pouch'
		category: #weaponMod
		comment: 'Unlocks the Large Pouch modification for Gunner.')
		requires: #universalOnslaughtPerk;
		reward: #largePouchGunnerMag;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerMicrowaveAmplifierPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Microwave Amplifier'
		category: #gadgetMod
		comment: 'Unlocks Microwave Amplifier. Its effect is +15.0% Effect Duration.')
		requires: #gunnerBansheePerk;
		reward: #microwaveAmplifier;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerMinigunAmmoPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: '7.62 Minigun Ammo Acquisition'
		category: #passive
		comment: 'Killing Multiple enemies without releasing the trigger adds 3 to the ammo bar, excluding the specialization weapon.')
		addGameplayRule: #gunnerMinigunAmmoPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerMinigunAmmoPerkRule [
	<gameplayRuleDefinition>
	^ CGTGSignatureAmmoRule new
		condition: #heldTrigger
			points: 3
			for: #personal
			excludesSignatureWeapon: true
			minimumDefeats: 2;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerMinigunPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Minigun'
		category: #signatureWeapon
		comment: 'Unlocks Minigun for Gunner.')
		reward: #minigun;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerP320XcompactPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'P320 XCompact'
		category: #sidearm
		comment: '9mm service pistol of the US military, its compact ergonomic design masks its impressive stopping power. (Perfect Preservation)')
		reward: #p320XCompact;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerRiotFoamGrenadePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Riot Foam Grenade'
		category: #grenade
		comment: 'The Riot Foam Grenade ensares enemies.')
		reward: #riotFoamGrenade;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerSupplyLinePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Supply Line'
		category: #talent
		comment: 'Generate 10% of total ammo capacity, every 60s. Party members recover 5%.')
		addGameplayRule: #gunnerSupplyLinePerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGGunnerPerks >> gunnerSupplyLinePerkRule [
	<gameplayRuleDefinition>
	^ CGTGSupplyLineRule new
]

{ #category : 'catalog building' }
CGTGGunnerPerks >> specialization [
	^ #gunner
]
