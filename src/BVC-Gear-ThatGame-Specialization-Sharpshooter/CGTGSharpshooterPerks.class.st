Class {
	#name : 'CGTGSharpshooterPerks',
	#superclass : 'CGTGSpecializationPerks',
	#category : 'BVC-Gear-ThatGame-Specialization-Sharpshooter',
	#package : 'BVC-Gear-ThatGame-Specialization-Sharpshooter'
}

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterBreathControlPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Breath Control'
		category: #passive
		comment: '15% increased weapon stability, reduced recoil, and faster reacquisition of targets.')
		addGameplayRule: #sharpshooterBreathControlPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterBreathControlPerkRule [
	<gameplayRuleSpec>
	^ self
		flatBonus: 0.15
		to: #stability
		scope: CGStatScope unrestricted
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterCarbonFiberFramePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Carbon Fiber Frame'
		category: #gadgetMod
		comment: 'Unlocks Carbon Fiber Frame. Its effect is +20.0% Scan Range.')
		requires: #sharpshooterGrapheneBatteryPerk;
		reward: #carbonFiberFrame;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterDigitalScopePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Digital Scope'
		category: #weaponMod
		comment: 'Unlocks the Digital Scope modification for Sharpshooter.')
		requires: #universalThisIsMyRiflePerk;
		reward: #digitalScope;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterEmergencyCleansePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Emergency Cleanse'
		category: #armorKit
		comment: 'Armor kits repair 100%, remove status effects and increases resistance / to bleed, posion, and burn for 20s.')
		addGameplayRule: #sharpshooterEmergencyCleansePerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterEmergencyCleansePerkRule [
	<gameplayRuleDefinition>
	^ CGTGEmergencyCleanseRule new
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterFiftyCaliberAmmoPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: '.50 Caliber Ammo Acquisition'
		category: #passive
		comment: 'Killing enemies with headshots adds 2 to the ammo bar. Except from signature weapons.')
		addGameplayRule: #sharpshooterFiftyCaliberAmmoPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterFiftyCaliberAmmoPerkRule [
	<gameplayRuleDefinition>
	^ CGTGSignatureAmmoRule new
		condition: #headshot
			points: 2
			for: #personal
			excludesSignatureWeapon: true
			minimumDefeats: 1;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterFlashbangGrenadePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Flashbang Grenade'
		category: #grenade
		comment: 'The flashbang grenade applies blind to all targets within a large area of effect')
		reward: #flashbangGrenade;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterGrapheneBatteryPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Graphene Battery'
		category: #gadgetMod
		comment: 'Unlocks Graphene Battery. Its effect is +15.0% Duration.')
		requires: #sharpshooterTacticianPerk;
		reward: #grapheneBattery;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterGroupSignatureAmmoSupplyPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Group Signature Ammo Supply'
		category: #passive
		comment: 'Killing enemies with headshots adds 1 to your groups ammo bar. Except from signature weapons.')
		addGameplayRule: #sharpshooterGroupSignatureAmmoSupplyPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterGroupSignatureAmmoSupplyPerkRule [
	<gameplayRuleDefinition>
	^ CGTGSignatureAmmoRule new
		condition: #headshot
			points: 1
			for: #party
			excludesSignatureWeapon: true
			minimumDefeats: 1;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterMyHomeIsMyCastlePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'My Home is My Castle'
		category: #talent
		comment: 'Grants 5% bonus armor while in cover.')
		addGameplayRule: #sharpshooterMyHomeIsMyCastlePerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterMyHomeIsMyCastlePerkRule [
	<gameplayRuleSpec>
	^ self coverArmor: 0.05 in: #inCover
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterOneInTheHeadPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'One in the Head'
		category: #passive
		comment: '15% increased headshot damage with Rifles and Marksman Rifles, allows for precision kills.')
		addGameplayRule: #sharpshooterOneInTheHeadPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterOneInTheHeadPerkRule [
	<gameplayRuleSpec>
	^ self rifleHeadshotBonus: 0.15
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterRoundAfterRoundPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Round After Round'
		category: #talent
		comment: 'After 20 seconds in cover, you start generating 5 marksman and 5 rifle ammo, every 10 seconds.')
		addGameplayRule: #sharpshooterRoundAfterRoundPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterRoundAfterRoundPerkRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec references: #() build: [ CGTGRoundAfterRoundRule new ])
		linking: #(rifle marksmanRifle)
			configure: [ :rule :rifle :marksman | 
				rule
					weaponTypes: {rifle.
							marksman} ];
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterSharpshooters93rPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Sharpshooter''s 93R'
		category: #sidearm
		comment: 'a 3-round burst fire weapon for hectic close encounters. The ideal companion for when the situation calls for rapid fire and high mobility (Perfect Unwavering talent)')
		reward: #sharpshooters93r;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterTac50CRiflePerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'TAC-50 C Rifle'
		category: #signatureWeapon
		comment: 'Unlocks TAC-50 C Rifle for Sharpshooter.')
		reward: #tac50Rifle;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterTacticalLinkPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Sharpshooter Tactical Link'
		category: #talent
		comment: 'All group members that are closer to enemies than you get +10% headshot damage.')
		addGameplayRule: #sharpshooterTacticalLinkPerkRule;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterTacticalLinkPerkRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(headshotDamage)
		build: [ :attribute | 
			CGTGTacticalLinkRule new
				condition: #attackerCloser
					contributions: {CGStatContribution
								flat: 0.10
								to: attribute
								scope: CGStatScope unrestricted};
				yourself ]
]

{ #category : 'catalog definitions' }
CGTGSharpshooterPerks >> sharpshooterTacticianPerk [
	<specializationPerkDefinition>
	^ (self
		perkNamed: 'Tactician'
		category: #gadget
		comment: 'The Tactician scouts and marks hostile targets, feeding them to the agent and other allies'' HUD.')
		reward: #droneTactician;
		yourself
]

{ #category : 'catalog building' }
CGTGSharpshooterPerks >> specialization [
	^ #sharpshooter
]
