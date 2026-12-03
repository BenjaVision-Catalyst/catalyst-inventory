Class {
	#name : 'CGTGSurvivalistPerks',
	#superclass : 'CGTGSpecializationPerks',
	#category : 'BVC-Gear-ThatGame-Specialization-Survivalist',
	#package : 'BVC-Gear-ThatGame-Specialization-Survivalist'
}

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> outgoingHealing [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Outgoing Healing';
		unit: #fraction;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> outgoingHealingStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #outgoingHealing
		groups: #()
		caps: #()
]

{ #category : 'catalog building' }
CGTGSurvivalistPerks >> specialization [
	^ #survivalist
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistCrossbowPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Crossbow'
		category: #signatureWeapon
		comment: 'Unlocks Crossbow for Survivalist.')
		reward: #crossbow;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistCrunchTimePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Crunch Time'
		category: #talent
		comment: 'While in cover, gain 10% skill haste.')
		addGameplayRule: #survivalistCrunchTimePerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistCrunchTimePerkRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(gadgetHaste)
		build: [ :attribute | 
			CGTGCrunchTimeRule new
				gadgetHaste: attribute;
				yourself ]
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistDistributedRepairPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Distributed Repair'
		category: #armorKit
		comment: 'Armor kits now repair over 5 seconds instead of instantly, but also applies to group members within 20 meters.')
		addGameplayRule: #survivalistDistributedRepairPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistDistributedRepairPerkRule [
	<gameplayRuleDefinition>
	^ CGTGDistributedRepairRule new
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistEliteDefensePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Elite Defense'
		category: #passive
		comment: '10% Increased Protection from Elites.')
		addGameplayRule: #survivalistEliteDefensePerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistEliteDefensePerkRule [
	<gameplayRuleSpec>
	^ self
		flatBonus: 0.10
		to: #protectionFromElites
		scope: CGStatScope unrestricted
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistExplosiveBoltAcquisitionPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Explosive Bolt Acquisition'
		category: #passive
		comment: 'Killing enemies with status effects adds 3 to the ammo bar. Except from signature weapons.')
		addGameplayRule: #survivalistExplosiveBoltAcquisitionPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistExplosiveBoltAcquisitionPerkRule [
	<gameplayRuleDefinition>
	^ CGTGSignatureAmmoRule new
		condition: #statusAffected
			points: 3
			for: #personal
			excludesSignatureWeapon: true
			minimumDefeats: 1;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistGroupSignatureAmmoSupplyPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Group Signature Ammo Supply'
		category: #passive
		comment: 'Killing enemies with status effects adds 3 to your groups ammo bar. Except from signature weapons.')
		addGameplayRule: #survivalistGroupSignatureAmmoSupplyPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistGroupSignatureAmmoSupplyPerkRule [
	<gameplayRuleDefinition>
	^ CGTGSignatureAmmoRule new
		condition: #statusAffected
			points: 3
			for: #party
			excludesSignatureWeapon: true
			minimumDefeats: 1;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistIncendiaryGrenadePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Incendiary Grenade'
		category: #grenade
		comment: 'The Incendiary grenade applies burn to targets within the radius')
		reward: #incendiaryGrenade;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistInfantry556MagPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Infantry 5.56 Mag'
		category: #weaponMod
		comment: 'Unlocks the Infantry 5.56 Mag modification for Survivalist.')
		requires: #universalEmiPerk;
		reward: #infantry556Mag;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistLarreaTridentataInfusionPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Larrea tridentata Infusion'
		category: #gadgetMod
		comment: 'Unlocks Larrea tridentata Infusion. Its effect is +15.0% Healing.')
		requires: #survivalistMagneticDiscPerk;
		reward: #larreaTridentataInfusion;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistMagneticDiscPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Magnetic Disc'
		category: #gadgetMod
		comment: 'Unlocks Magnetic Disc. Its effect is +15.0% Health.')
		requires: #survivalistMenderPerk;
		reward: #magneticDisc;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistMenderPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Mender'
		category: #gadget
		comment: 'The mender seeker mine follows allies, repairing their armor.')
		reward: #seekerMender;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistScrapingByPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Scraping By'
		category: #talent
		comment: 'Gain 5 ammo per second for your current weapon, while performing a cover-to-cover in combat.')
		addGameplayRule: #survivalistScrapingByPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistScrapingByPerkRule [
	<gameplayRuleDefinition>
	^ CGTGScrapingByRule new
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistSurvivalistD50Perk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Survivalist D50'
		category: #sidearm
		comment: 'A hard-hitting but precise pistol. the D50 features .44 Magnum rounds and an optic slot for added customization (Perfect Sadist talent)')
		reward: #survivalistD50;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistTacticalLinkPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Survivalist Tactical Link'
		category: #talent
		comment: 'Group members get 10% bonus damage to targets with status effects.')
		addGameplayRule: #survivalistTacticalLinkPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistTacticalLinkPerkRule [
	<gameplayRuleSpec>
	^ self tacticalDamageBonus: 0.10 when: #statusAffected
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistTriageSpecialistPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Triage Specialist'
		category: #passive
		comment: '15% Increased Outgoing Healing.')
		addGameplayRule: #survivalistTriageSpecialistPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSurvivalistPerks >> survivalistTriageSpecialistPerkRule [
	<gameplayRuleSpec>
	^ self
		flatBonus: 0.15
		to: #outgoingHealing
		scope: CGStatScope unrestricted
]
