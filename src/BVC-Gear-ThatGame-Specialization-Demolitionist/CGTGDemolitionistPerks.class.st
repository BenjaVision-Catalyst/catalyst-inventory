Class {
	#name : 'CGTGDemolitionistPerks',
	#superclass : 'CGTGSpecializationPerks',
	#category : 'BVC-Gear-ThatGame-Specialization-Demolitionist',
	#package : 'BVC-Gear-ThatGame-Specialization-Demolitionist'
}

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistArtilleryTurretPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Artillery Turret'
		category: #gadget
		comment: 'The artillery turret launches ordinance at nearby targeted locations.')
		reward: #turretArtillery;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistBracedForImpactPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Braced for Impact'
		category: #talent
		comment: 'Ignore explosions. Can only trigger once every 60s.')
		addGameplayRule: #demolitionistBracedForImpactPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistBracedForImpactPerkRule [
	<gameplayRuleDefinition>
	^ CGTGBracedForImpactRule new
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistCrisisResponsePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Crisis Response'
		category: #talent
		comment: 'When armor is reduced to zero, refills all main weapon clip ammo.')
		addGameplayRule: #demolitionistCrisisResponsePerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistCrisisResponsePerkRule [
	<gameplayRuleDefinition>
	^ CGTGCrisisResponseRule new
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistCycloneMagazinePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Cyclone Magazine'
		category: #gadgetMod
		comment: 'Unlocks Cyclone Magazine. Its effect is +1 Extra Mortar Ammo.')
		requires: #demolitionistArtilleryTurretPerk;
		reward: #cycloneMagazine;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistDicerosSpecialPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Diceros Special'
		category: #sidearm
		comment: 'A hard hitting .357 Magnum revolver. The unusual low barrel design firing from the bottom of the cylinder makes for a balance rarely seen in this category of weapon. (Perfect Optimist)')
		reward: #dicerosSpecial;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistExplosiveOrdnancePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Explosive Ordnance'
		category: #passive
		comment: '10% increased explosives damage. Affects explosive grenades, skills, and effects.')
		addGameplayRule: #demolitionistExplosiveOrdnancePerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistExplosiveOrdnancePerkRule [
	<gameplayRuleSpec>
	^ self
		groupBonus: 0.10
		to: #explosiveDamage
		group: #explosiveDamageGroup
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistFortyMillimetreAmmoPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: '40mm Ammo Acquisition'
		category: #passive
		comment: 'Killing enemies with explosives adds 3 to the ammo bar. Except from signature weapons.')
		addGameplayRule: #demolitionistFortyMillimetreAmmoPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistFortyMillimetreAmmoPerkRule [
	<gameplayRuleDefinition>
	^ CGTGSignatureAmmoRule new
		condition: #explosive
			points: 3
			for: #personal
			excludesSignatureWeapon: true
			minimumDefeats: 1;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistFragmentationGrenadePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Fragmentation Grenade'
		category: #grenade
		comment: 'The fragmentation grenade deals damage and causes targets to bleed.')
		reward: #fragmentationGrenade;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistGroupSignatureAmmoSupplyPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Group Signature Ammo Supply'
		category: #passive
		comment: 'Killing multiple enemies with explosions adds 2 to your group ammo bar. Except from signature weapons.')
		addGameplayRule: #demolitionistGroupSignatureAmmoSupplyPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistGroupSignatureAmmoSupplyPerkRule [
	<gameplayRuleDefinition>
	^ CGTGSignatureAmmoRule new
		condition: #explosive
			points: 2
			for: #party
			excludesSignatureWeapon: true
			minimumDefeats: 2;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistIncombustiblePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Incombustible'
		category: #passive
		comment: 'Increase burn resistance by 20%.')
		addGameplayRule: #demolitionistIncombustiblePerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistIncombustiblePerkRule [
	<gameplayRuleSpec>
	^ self
		flatBonus: 0.20
		to: #burnResistance
		scope: CGStatScope unrestricted
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistM32a1MultiShotGrenadeLauncherPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'M32A1 Multi-shot Grenade Launcher'
		category: #signatureWeapon
		comment: 'Unlocks M32A1 Multi-shot Grenade Launcher for Demolitionist.')
		reward: #m32a1GrenadeLauncher;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistShdCpuV2Perk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'SHD CPU V.2'
		category: #gadgetMod
		comment: 'Unlocks SHD CPU V.2. Its effect is +10.0% Damage.')
		requires: #demolitionistCycloneMagazinePerk;
		reward: #shdCpuV2;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistSmallLaserPointerPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Small Laser Pointer'
		category: #weaponMod
		comment: 'Unlocks the Small Laser Pointer modification for Demolitionist.')
		requires: #universalSprayAndPrayPerk;
		reward: #smallLaserPointer;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistStimulantPatchPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Stimulant Patch'
		category: #armorKit
		comment: 'Armor kits repair 100% damage and boost weapon handling by 30% for 15s.')
		addGameplayRule: #demolitionistStimulantPatchPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistStimulantPatchPerkRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponHandling)
		build: [ :handling | 
			CGTGStimulantPatchRule new
				weaponHandling: handling;
				yourself ]
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistTacticalLinkPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Demolitionist Tactical Link'
		category: #talent
		comment: '[Sub-]Group members gain 5% damage to targets out of cover.')
		addGameplayRule: #demolitionistTacticalLinkPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGDemolitionistPerks >> demolitionistTacticalLinkPerkRule [
	<gameplayRuleSpec>
	^ self tacticalDamageBonus: 0.05 when: #outOfCover
]

{ #category : 'catalog building' }
CGTGDemolitionistPerks >> specialization [
	^ #demolitionist
]
