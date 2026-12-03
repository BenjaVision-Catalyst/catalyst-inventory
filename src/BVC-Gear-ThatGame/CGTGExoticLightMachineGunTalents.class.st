"
Authors the fixed talents of Exotic Light Machine Guns.
"
Class {
	#name : 'CGTGExoticLightMachineGunTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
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
