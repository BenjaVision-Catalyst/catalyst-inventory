"
Authors the fixed talents of Exotic Light Machine Guns.
"
Class {
	#name : 'CGTGExoticLightMachineGunTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-LightMachineGuns',
	#package : 'BVC-Gear-ThatGame-LightMachineGuns'
}

{ #category : 'talents' }
CGTGExoticLightMachineGunTalents >> ardent [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Ardent';
		comment: 'Shots build heat up to half the standard magazine size. Enemy hits while already at full heat apply Burn. Idle cooling reduces heat, and reloading or holstering clears it.';
		scope: 'Equipped weapon';
		addGameplayRule: #ardentRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGExoticLightMachineGunTalents >> ardentRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(magazineCapacity)
		build: [ :capacity | 
			CGTGArdentRule new
				magazineCapacity: capacity;
				yourself ]
]

{ #category : 'talents' }
CGTGExoticLightMachineGunTalents >> bulletHell [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Bullet Hell';
		comment: 'This weapon fires from reserves without reloading. Every 100 enemy hits replenish reserve ammunition for you and your allies.';
		scope: 'Equipped weapon';
		addGameplayRule: #bulletHellRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGExoticLightMachineGunTalents >> bulletHellRule [
	<gameplayRuleDefinition>
	^ CGTGBulletHellRule new
]

{ #category : 'talents' }
CGTGExoticLightMachineGunTalents >> coverShooter [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Cover Shooter';
		comment: 'Each shot fired in cover adds 1% Weapon Damage to subsequent shots, up to 100%, for 15 seconds. A defeat in cover refreshes the active window. Reloading, holstering or leaving combat clears the bonus.';
		scope: 'Equipped weapon';
		addGameplayRule: #coverShooterRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGExoticLightMachineGunTalents >> coverShooterRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			CGTGCoverShooterRule
				contributions: {CGStatContribution
							groupBonus: 0.01
							to: damage
							group: group
							scope: CGStatScope equippedItem} ]
]

{ #category : 'definitions' }
CGTGExoticLightMachineGunTalents >> disruptorRounds [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Disruptor Rounds';
		comment: 'Enemy hits mark the target and add a stack, up to 50. Deploying a non-shield gadget or a marked enemy dying discharges the stacks. Pulse at 1–10 stacks, add Disrupt at 11–25, and add Disorient at 26–50, each for 5 seconds. At 50 stacks the effects also reach hostiles within 10 metres of marked enemies.';
		scope: 'Equipped weapon';
		addGameplayRule: #disruptorRoundsRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticLightMachineGunTalents >> disruptorRoundsRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGDisruptorRoundsRule new ]
]

{ #category : 'gameplay rules' }
CGTGExoticLightMachineGunTalents >> pakhanRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(magazineCapacityStat)
		build: [ :rule | 
			CGTGPakhanRule new
				magazineCapacityStat: rule;
				yourself ]
]

{ #category : 'talents' }
CGTGExoticLightMachineGunTalents >> pakhanTalent [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Pakhan';
		comment: 'Each enemy defeat adds 75% of the base Magazine Capacity to the next magazine load, up to 4 stacks.';
		scope: 'Equipped weapon';
		addGameplayRule: #pakhanRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticLightMachineGunTalents >> plagueOfTheOutcasts [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Plague of the Outcasts';
		comment: 'Enemy hits apply a debuff that deals 100% Weapon Damage over 10 seconds, up to 50 stacks per target. On the target’s death, active stacks transfer to an eligible enemy within 25 metres.';
		scope: 'Equipped weapon';
		addGameplayRule: #plagueOfTheOutcastsRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticLightMachineGunTalents >> plagueOfTheOutcastsRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGPlagueOfTheOutcastsRule new ]
]
