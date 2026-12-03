Class {
	#name : 'CGTGFirewallPerks',
	#superclass : 'CGTGSpecializationPerks',
	#category : 'BVC-Gear-ThatGame-Specialization-Firewall',
	#package : 'BVC-Gear-ThatGame-Specialization-Firewall'
}

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallBullRushPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Bull Rush'
		category: #passive
		comment: '+30% Bonus Armor during cover to cover moves')
		addGameplayRule: #firewallBullRushPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallBullRushPerkRule [
	<gameplayRuleSpec>
	^ self coverArmor: 0.30 in: #coverToCover
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallClusterGrenadePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Cluster Grenade'
		category: #grenade
		comment: 'The cluster grenade launches mini grenades which detonate in a large area of effect. Use is expressly prohibited by the CCM, though the United States is not a signatory party.')
		reward: #clusterGrenade;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallEnrichedMagnesiumFormulaPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Enriched Magnesium Formula'
		category: #passive
		comment: '+20% Burn Duration')
		addGameplayRule: #firewallEnrichedMagnesiumFormulaPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallEnrichedMagnesiumFormulaPerkRule [
	<gameplayRuleSpec>
	^ self
		flatBonus: 0.20
		to: #burnDuration
		scope: CGStatScope unrestricted
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallExtracellularMatrixMeshPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Extracellular Matrix Mesh'
		category: #armorKit
		comment: 'Your armor kit recovers 200% armor and 200% health over 10 seconds.')
		addGameplayRule: #firewallExtracellularMatrixMeshPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallExtracellularMatrixMeshPerkRule [
	<gameplayRuleDefinition>
	^ CGTGExtracellularMatrixMeshRule new
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallFieryResponsePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Fiery Response'
		category: #talent
		comment: 'On armor break, apply burn to enemies within 5m. / / (Disabled in PvP)')
		addGameplayRule: #firewallFieryResponsePerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallFieryResponsePerkRule [
	<gameplayRuleDefinition>
	^ CGTGFieryResponseRule new
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallFirestarterSawedOffShotgunPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Firestarter Sawed-Off Shotgun'
		category: #sidearm
		comment: 'Chambered Shots contain a fine powder that increase flammability of targets hit by the shotgun. (Firestarter)')
		reward: #firestarter;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallFirewallAmmoAcquisitionPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Firewall Ammo Acquisition'
		category: #passive
		comment: 'Killing enemies within 10 meters, adds 3 to the ammo bar, excluding the specialization weapon.')
		addGameplayRule: #firewallFirewallAmmoAcquisitionPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallFirewallAmmoAcquisitionPerkRule [
	<gameplayRuleDefinition>
	^ CGTGSignatureAmmoRule new
		condition: #nearby
			points: 3
			for: #personal
			excludesSignatureWeapon: true
			minimumDefeats: 1;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallFrontlineRecoveryPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Frontline Recovery'
		category: #passive
		comment: '+30% Health on Kill')
		addGameplayRule: #firewallFrontlineRecoveryPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallFrontlineRecoveryPerkRule [
	<gameplayRuleSpec>
	^ self
		flatBonus: 0.30
		to: #healthOnKill
		scope: CGStatScope unrestricted
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallGroupSignatureAmmoAcquisitionPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Group Signature Ammo Acquisition'
		category: #passive
		comment: 'Killing enemies within 10 meters, adds 1 to your groups ammo bar, excluding the specialization weapon.')
		addGameplayRule: #firewallGroupSignatureAmmoAcquisitionPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallGroupSignatureAmmoAcquisitionPerkRule [
	<gameplayRuleDefinition>
	^ CGTGSignatureAmmoRule new
		condition: #nearby
			points: 1
			for: #party
			excludesSignatureWeapon: true
			minimumDefeats: 1;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallK8JetstreamFlamethrowerPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'K8-JetStream Flamethrower'
		category: #signatureWeapon
		comment: 'Unlocks K8-JetStream Flamethrower for Firewall.')
		reward: #k8JetStreamFlamethrower;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallMacromolecularCoveringsPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Macromolecular Coverings'
		category: #gadgetMod
		comment: 'Unlocks Macromolecular Coverings. Its effect is +8.0% Active Regeneration.')
		requires: #firewallShockHardenedFramePerk;
		reward: #macromolecularCoverings;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallShockHardenedFramePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Shock Hardened Frame'
		category: #gadgetMod
		comment: 'Unlocks Shock Hardened Frame. Its effect is +8.0% Shield Health.')
		requires: #firewallStrikerShieldPerk;
		reward: #shockHardenedFrame;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallStrikerShieldPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Striker Shield'
		category: #gadget
		comment: 'The striker shield is a modified version of the crusader shield, allowing the K8-JetStream Flamethrower signature weapon to be used while equipped. / In addition, the striker shield boosts the damage of the user and all allies behind them based on the number of enemies in front of the shield.')
		reward: #shieldStriker;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallTacticalLinkPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Firewall Tactical Link'
		category: #talent
		comment: 'Allies deal +10% more damage to enemies within 10 meters of you.')
		addGameplayRule: #firewallTacticalLinkPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallTacticalLinkPerkRule [
	<gameplayRuleSpec>
	^ self tacticalDamageBonus: 0.10 when: #nearWearer
]

{ #category : 'catalog definitions' }
CGTGFirewallPerks >> firewallTacticalShortGripPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Tactical Short Grip'
		category: #weaponMod
		comment: 'Unlocks the Tactical Short Grip modification for Firewall.')
		requires: #universalRunningTheGunPerk;
		reward: #tacticalShortGrip;
		yourself
]

{ #category : 'catalog building' }
CGTGFirewallPerks >> specialization [
	^ #firewall
]
