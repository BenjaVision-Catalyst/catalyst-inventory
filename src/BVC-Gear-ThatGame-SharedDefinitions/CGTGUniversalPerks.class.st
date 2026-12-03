Class {
	#name : 'CGTGUniversalPerks',
	#superclass : 'CGTGSpecializationPerks',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> signatureWeaponDamagePerkRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #()
		build: [ CGTGPassiveStatRule new
				bonuses: #();
				yourself ])
		linking: #(weaponDamage signatureWeapon)
			configure: [ :rule :damage :type | 
				rule
					addBonuses: {CGStatContribution
								amplifier: 1.40
								to: damage
								scope: (CGStatScope sourceType: type combatMode: #pve)} ];
		yourself
]

{ #category : 'catalog building' }
CGTGUniversalPerks >> specialization [
	^ nil
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalDepletedRoundsPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Depleted Rounds'
		category: #weaponDamage
		comment: '15% Marksman Rifle Damage')
		addGameplayRule: #universalDepletedRoundsPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalDepletedRoundsPerkRule [
	<gameplayRuleSpec>
	^ self weaponDamageBonus: 0.15 for: #marksmanRifle
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalEmiPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'E.M.I.'
		category: #weaponDamage
		comment: '15% Increase Assault Rifle Damage')
		addGameplayRule: #universalEmiPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalEmiPerkRule [
	<gameplayRuleSpec>
	^ self weaponDamageBonus: 0.15 for: #assaultRifle
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalGunslingerPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Gunslinger'
		category: #weaponDamage
		comment: '15% Pistol Damage')
		addGameplayRule: #universalGunslingerPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalGunslingerPerkRule [
	<gameplayRuleSpec>
	^ self weaponDamageBonus: 0.15 for: #pistol
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalOnslaughtPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Onslaught'
		category: #weaponDamage
		comment: '15% LMG Damage')
		addGameplayRule: #universalOnslaughtPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalOnslaughtPerkRule [
	<gameplayRuleSpec>
	^ self weaponDamageBonus: 0.15 for: #lightMachineGun
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalRunningTheGunPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Running the Gun'
		category: #weaponDamage
		comment: '15% Shotgun Damage')
		addGameplayRule: #universalRunningTheGunPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalRunningTheGunPerkRule [
	<gameplayRuleSpec>
	^ self weaponDamageBonus: 0.15 for: #shotgun
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalSignatureWeaponDamagePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Signature Weapon Damage'
		category: #passive
		comment: '40% Increased Signature Weapon damage. Signature weapons scale with each tier, this increase is in addition to that scaling.')
		addGameplayRule: #signatureWeaponDamagePerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalSprayAndPrayPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Spray and Pray'
		category: #weaponDamage
		comment: '15% SMG Damage')
		addGameplayRule: #universalSprayAndPrayPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalSprayAndPrayPerkRule [
	<gameplayRuleSpec>
	^ self weaponDamageBonus: 0.15 for: #submachineGun
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalThisIsMyRiflePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'This is my Rifle'
		category: #weaponDamage
		comment: '15% Increased Rifle Damage')
		addGameplayRule: #universalThisIsMyRiflePerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalThisIsMyRiflePerkRule [
	<gameplayRuleSpec>
	^ self weaponDamageBonus: 0.15 for: #rifle
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalVitalProtectionPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Vital Protection'
		category: #passive
		comment: '50% Pulse Resistance')
		addGameplayRule: #universalVitalProtectionPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGUniversalPerks >> universalVitalProtectionPerkRule [
	<gameplayRuleSpec>
	^ self
		flatBonus: 0.50
		to: #pulseResistance
		scope: CGStatScope unrestricted
]
