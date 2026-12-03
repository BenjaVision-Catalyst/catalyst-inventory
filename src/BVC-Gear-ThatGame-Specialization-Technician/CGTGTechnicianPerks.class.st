Class {
	#name : 'CGTGTechnicianPerks',
	#superclass : 'CGTGSpecializationPerks',
	#category : 'BVC-Gear-ThatGame-Specialization-Technician',
	#package : 'BVC-Gear-ThatGame-Specialization-Technician'
}

{ #category : 'catalog building' }
CGTGTechnicianPerks >> specialization [
	^ #technician
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianAmpedPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Amped'
		category: #passive
		comment: '+1 Skill Tier')
		addGameplayRule: #technicianAmpedPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianAmpedPerkRule [
	<gameplayRuleSpec>
	^ self
		flatBonus: 1
		to: #gadgetTier
		scope: CGStatScope unrestricted
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianArtificerPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Artificer'
		category: #gadget
		comment: 'The Artificer sends out micro electro-booster drones that expend themselves to increase allied skills efficiency and refresh their duration. periodically releases a drone whilst holstered, this drone affects only your skills.')
		reward: #hiveArtificer;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianDismantlingPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Dismantling'
		category: #passive
		comment: '+12% damage to drones, skill proxies, and robotics')
		addGameplayRule: #technicianDismantlingPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianDismantlingPerkRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage gadgetDamage grenadeDamage meleeDamage)
		build: [ :weapon :gadget :grenade :melee | 
			CGTGDismantlingRule new
				damageAttributes: {weapon.
						gadget.
						grenade.
						melee};
				yourself ]
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianEmergencyPatchPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Emergency Patch'
		category: #armorKit
		comment: 'Armor kit also applies to all friendly skill proxies within 10m.')
		addGameplayRule: #technicianEmergencyPatchPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianEmergencyPatchPerkRule [
	<gameplayRuleDefinition>
	^ CGTGEmergencyPatchRule new
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianEmpGrenadePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'EMP Grenade'
		category: #grenade
		comment: 'The EMP Grenade applies disrupt to all electrical abilities within the affected area.')
		reward: #empGrenade;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianEnhancedDiagnosticsPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Enhanced Diagnostics'
		category: #passive
		comment: '+10% Skill Healing (Cannot be used if Overclocked CPU is activated)')
		excludes: #technicianOverclockedCpuPerk;
		addGameplayRule: #technicianEnhancedDiagnosticsPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianEnhancedDiagnosticsPerkRule [
	<gameplayRuleSpec>
	^ self
		groupBonus: 0.10
		to: #gadgetRepair
		group: #gadgetBonusGroup
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianFaradayFieldPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Faraday Field'
		category: #talent
		comment: 'Party members within 5m of your deployed and un-disrupted skills are immune to shock and disruption.')
		addGameplayRule: #technicianFaradayFieldPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianFaradayFieldPerkRule [
	<gameplayRuleDefinition>
	^ CGTGFaradayFieldRule new
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianGroupSignatureAmmoAcquisitionPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Group Signature Ammo Acquisition'
		category: #passive
		comment: 'Destroying hostile skill proxies, drones and robotics adds 1 to the ammo bar of your group.')
		addGameplayRule: #technicianGroupSignatureAmmoAcquisitionPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianGroupSignatureAmmoAcquisitionPerkRule [
	<gameplayRuleDefinition>
	^ CGTGSignatureAmmoRule new
		condition: #hostileDevice
			points: 1
			for: #party
			excludesSignatureWeapon: false
			minimumDefeats: 1;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianLinkedLaserPointerPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Linked Laser Pointer'
		category: #weaponMod
		comment: 'Unlocks the Linked Laser Pointer modification for Technician.')
		requires: #universalThisIsMyRiflePerk;
		reward: #linkedLaserPointer;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianLiquidCoolingPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Liquid Cooling'
		category: #gadgetMod
		comment: 'Unlocks Liquid Cooling. Its effect is +10.0% Duration.')
		requires: #technicianUpgradedSensorPackagePerk;
		reward: #liquidCooling;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianMaxim9Perk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Maxim 9'
		category: #sidearm
		comment: 'Integrally suppressed 9mm pistol for when you don''t want to compromise between performance and suppression. A lergae magazine and added barrel weight from the suppressor minimizes recoil for a very precise weapon. (Perfect Spike)')
		reward: #maxim9;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianMicroMissileAmmoAcquisitionPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Micro-Missile Ammo Acquisition'
		category: #passive
		comment: 'Destroying hostile skill proxies, drones and robotics adds 3 to the ammo bar.')
		addGameplayRule: #technicianMicroMissileAmmoAcquisitionPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianMicroMissileAmmoAcquisitionPerkRule [
	<gameplayRuleDefinition>
	^ CGTGSignatureAmmoRule new
		condition: #hostileDevice
			points: 3
			for: #personal
			excludesSignatureWeapon: false
			minimumDefeats: 1;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianOverclockedCpuPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Overclocked CPU'
		category: #passive
		comment: '+10% Skill Damage (Cannot be used if Enhanced Diagnostics is activated)')
		excludes: #technicianEnhancedDiagnosticsPerk;
		addGameplayRule: #technicianOverclockedCpuPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianOverclockedCpuPerkRule [
	<gameplayRuleSpec>
	^ self
		groupBonus: 0.10
		to: #gadgetDamage
		group: #gadgetBonusGroup
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianP017LauncherPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'P-017 Launcher'
		category: #signatureWeapon
		comment: 'Unlocks P-017 Launcher for Technician.')
		reward: #p017Launcher;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianTechnomancyPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Technomancy'
		category: #talent
		comment: 'Gain 15% bonus armor while aiming a skill.')
		addGameplayRule: #technicianTechnomancyPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianTechnomancyPerkRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(situationalBonusArmor)
		build: [ :attribute | 
			CGTGTechnomancyRule new
				bonusArmor: attribute;
				yourself ]
]

{ #category : 'catalog definitions' }
CGTGTechnicianPerks >> technicianUpgradedSensorPackagePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Upgraded Sensor Package'
		category: #gadgetMod
		comment: 'Unlocks Upgraded Sensor Package. Its effect is +10.0% Range.')
		requires: #technicianArtificerPerk;
		reward: #upgradedSensorPackage;
		yourself
]
